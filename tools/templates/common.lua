-- Shared helpers for generated parsers. Every generated file contains its own copy,
-- because NOBORU loads each parser file on its own.

local function trim(s)
	return ((s or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function stringify(s)
	s = (s or ""):gsub(
		"&#[xX](%x+);",
		function(h)
			return u8c(tonumber(h, 16))
		end
	):gsub(
		"&#(%d+);",
		function(d)
			return u8c(tonumber(d))
		end
	):gsub(
		"&(%a+);",
		function(a)
			return HTML_entities and HTML_entities[a] and u8c(HTML_entities[a]) or "&" .. a .. ";"
		end
	)
	return s
end

local function stripTags(s)
	return trim(stringify((s or ""):gsub("<[^>]->", " "):gsub("%s+", " ")))
end

local function encode(s)
	return (s:gsub(
		"[^%w%-%._~]",
		function(c)
			return string.format("%%%02X", c:byte())
		end
	))
end

-- NOBORU can't decode WebP. For sites the live test found serving WebP, images go through
-- the wsrv.nl image service, which returns them as JPEG.
local function viewable(link)
	if CFG.ConvertWebP and link and link:find("^https?://") then
		return "https://wsrv.nl/?url=" .. encode(link) .. "&output=jpg"
	end
	return link
end

local function coverLink(link)
	if link and link:lower():find("%.webp") then
		return viewable(link)
	end
	return link
end

local function absolute(base, link)
	link = trim(stringify(link or "")):gsub("\\/", "/")
	if link == "" then
		return ""
	elseif link:find("^//") then
		return "https:" .. link
	elseif link:find("^/") then
		return base:match("^(https?://[^/]+)") .. link
	elseif not link:find("^https?://") then
		return base .. "/" .. link
	end
	return link
end

-- Picks the real image address from an <img ...> tag, the same attributes keiyoushi checks.
local function imageFromTag(tag)
	if not tag then
		return nil
	end
	for _, attr in ipairs({"data%-src", "data%-lazy%-src", "data%-lzl%-src", "data%-cfsrc", "data%-manga%-src", "data%-original"}) do
		local v = tag:match("%s" .. attr .. '%s*=%s*"([^"]+)"') or tag:match("%s" .. attr .. "%s*=%s*'([^']+)'")
		if v and trim(v) ~= "" then
			return trim(v)
		end
	end
	local srcset = tag:match('%ssrcset%s*=%s*"([^"]+)"') or tag:match('%sdata%-srcset%s*=%s*"([^"]+)"')
	if srcset then
		-- Largest candidate is usually listed last.
		local last
		for candidate in srcset:gmatch("([^,%s]+)%s+%d+[wx]") do
			last = candidate
		end
		if last then
			return last
		end
	end
	local src = tag:match('%ssrc%s*=%s*"([^"]+)"') or tag:match("%ssrc%s*=%s*'([^']+)'")
	if src and not src:find("^data:") then
		return trim(src)
	end
	return nil
end

-- Splits html into pieces that start at every element whose class list contains one of `classes`.
-- Lua patterns can't match nested tags, so each piece runs until the next item starts.
local function splitByClass(html, classes)
	local seen, starts = {}, {}
	for _, cls in ipairs(classes) do
		local escaped = cls:gsub("%-", "%%-")
		for pos in html:gmatch("()<%w+[^>]-class%s*=%s*[\"'][^\"']-%f[%w%-_]" .. escaped .. "%f[^%w%-_][^\"']-[\"']") do
			if not seen[pos] then
				seen[pos] = true
				starts[#starts + 1] = pos
			end
		end
	end
	table.sort(starts)
	local blocks = {}
	for i = 1, #starts do
		blocks[i] = html:sub(starts[i], (starts[i + 1] or #html + 1) - 1)
	end
	return blocks
end

-- Placeholder graphics (loading spinners, the theme's readerarea.svg) aren't pages.
local function isPageImage(link)
	return link and link ~= "" and not link:find("^data:") and not link:lower():find("%.svg[%?#]?") and not link:lower():find("%.svg$")
end

local function reverse(t)
	local n = #t
	for i = 1, math.floor(n / 2) do
		t[i], t[n - i + 1] = t[n - i + 1], t[i]
	end
	return t
end

-- Sites list chapters newest first, except some that list oldest first. NOBORU wants oldest
-- first, so compare the chapter numbers at both ends of the list before flipping it.
local function oldestFirst(list)
	if #list > 1 then
		local first = tonumber((list[1].Name or ""):match("(%d+%.?%d*)"))
		local last = tonumber((list[#list].Name or ""):match("(%d+%.?%d*)"))
		if first and last and first < last then
			return list
		end
	end
	return reverse(list)
end

local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local function base64decode(data)
	data = data:gsub("[^" .. B64 .. "=]", "")
	return (data:gsub(
		".",
		function(x)
			if x == "=" then
				return ""
			end
			local r, f = "", (B64:find(x, 1, true) - 1)
			for i = 6, 1, -1 do
				r = r .. (f % 2 ^ i - f % 2 ^ (i - 1) > 0 and "1" or "0")
			end
			return r
		end
	):gsub(
		"%d%d%d?%d?%d?%d?%d?%d?",
		function(x)
			if #x ~= 8 then
				return ""
			end
			local c = 0
			for i = 1, 8 do
				c = c + (x:sub(i, i) == "1" and 2 ^ (8 - i) or 0)
			end
			return string.char(c)
		end
	))
end

-- request(link [, opts]) -> response body ("" on failure)
-- opts: Method ("POST"), PostData, Referer, Ajax (adds X-Requested-With)
local function request(link, opts)
	opts = opts or {}
	local f = {}
	local task = {Link = link}
	local headers = {}
	if opts.Referer then
		headers[#headers + 1] = "Referer: " .. opts.Referer
	end
	if opts.Ajax then
		headers[#headers + 1] = "X-Requested-With: XMLHttpRequest"
	end
	for i, h in ipairs(headers) do
		task["Header" .. i] = h
	end
	if opts.Method == "POST" then
		task.HttpMethod = POST_METHOD
		task.PostData = opts.PostData or ""
		task.ContentType = XWWW
	end
	Threads.insertTask(
		f,
		{
			Type = "StringRequest",
			Link = task,
			Table = f,
			Index = "text"
		}
	)
	while Threads.check(f) do
		coroutine.yield(false)
	end
	return f.text or ""
end
