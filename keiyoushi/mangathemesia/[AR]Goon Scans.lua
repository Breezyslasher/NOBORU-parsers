-- Generated from keiyoushi/extensions-source/src/ar/goonscans
-- by tools/generate.py. Don't edit by hand: changes are overwritten on the next sync.
-- To fix a site, change the template in tools/templates/ or exclude the site in tools/overrides.json.
-- Upstream customizes chapterFromElement, chapterListSelector, getSearchMangaList, mangaDetailsParse, searchMangaFromElement, searchMangaNextPageSelector, searchMangaSelector, searchMangaUrl; this generic port may not handle that.

local Source = Parser:new("Goon Scans", "https://goonscans.org", "ARA", "KEIGOONSCANSAR", 2002)
Source.NSFW = true

local CFG = {
	ConvertWebP = false,
	MangaUrlDirectory = "/manga",
}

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

-- MangaThemesia (WordPress "MangaReader" theme), ported from keiyoushi lib-multisrc/mangathemesia.

local LIST_CLASSES = {"bsx", "imgu"}

local function parseList(self, html, dt)
	local seen, count = {}, 0
	for _, block in ipairs(splitByClass(html, LIST_CLASSES)) do
		local tag = block:match("<a[^>]-href%s*=%s*[\"'][^\"']+[\"'][^>]*>")
		if tag then
			local link = absolute(self.Link, tag:match("href%s*=%s*[\"']([^\"']+)[\"']"))
			local title = tag:match('title%s*=%s*"([^"]*)"') or block:match('class="tt"[^>]*>(.-)</div>') or block:match('<img[^>]-alt%s*=%s*"([^"]+)"') or ""
			title = stripTags(title)
			if link ~= "" and not seen[link] then
				seen[link] = true
				local image = coverLink(absolute(self.Link, imageFromTag(block:match("<img[^>]+>")) or ""))
				dt[#dt + 1] = CreateManga(title, link, image, self.ID, link)
				count = count + 1
				coroutine.yield(false)
			end
		end
	end
	return count
end

local function hasNextPage(html)
	return html:find('class="[^"]-%f[%w]next%f[^%w][^"]-"') or html:find('class="hpage".-class="r"')
end

local function listPage(self, page, query, order, dt)
	local link = self.Link .. CFG.MangaUrlDirectory .. "/?page=" .. page
	if query and query ~= "" then
		link = link .. "&title=" .. query
	end
	if order then
		link = link .. "&order=" .. order
	end
	local html = request(link)
	local count = parseList(self, html, dt)
	dt.NoPages = count == 0 or not hasNextPage(html)
end

function Source:getPopularManga(page, dt)
	listPage(self, page, nil, "popular", dt)
end

function Source:getLatestManga(page, dt)
	listPage(self, page, nil, "update", dt)
end

function Source:searchManga(search, page, dt)
	listPage(self, page, search, nil, dt)
end

function Source:getChapters(manga, dt)
	local html = request(manga.Link)
	local area = html:match('id="chapterlist"(.*)') or html:match('class="[^"]-%f[%w]bxcl%f[^%w].-(.*)') or html:match('class="[^"]-%f[%w]cl%f[^%w].-(.*)') or ""
	-- Stop at the end of the chapter list so links from other sections aren't picked up.
	area = area:match("^(.-</ul>)") or area
	local list, seen = {}, {}
	for li in area:gmatch("<li.-</li>") do
		local tag, inner = li:match("(<a[^>]-href%s*=%s*[\"'][^\"']+[\"'][^>]*>)(.-)</a>")
		if tag then
			local link = absolute(self.Link, tag:match("href%s*=%s*[\"']([^\"']+)[\"']"))
			local name = li:match('class="chapternum"[^>]*>(.-)</span>') or li:match('class="lch"[^>]*>.-<a[^>]*>(.-)</a>') or inner
			name = stripTags(name)
			if link ~= "" and not seen[link] then
				seen[link] = true
				list[#list + 1] = {Name = name ~= "" and name or link:match("([^/]+)/?$"), Link = link, Pages = {}, Manga = manga}
			end
		end
	end
	for _, c in ipairs(oldestFirst(list)) do
		dt[#dt + 1] = c
	end
end

local function imagesFromScript(text)
	local list = text:match("[\"']?images[\"']?%s*[:=]%s*(%b[])") or text:match("[\"']?imageUrls[\"']?%s*[:=]%s*(%b[])")
	local result = {}
	if list then
		for link in list:gmatch('"(.-)"') do
			result[#result + 1] = link:gsub("\\/", "/")
		end
	end
	return result
end

function Source:prepareChapter(chapter, dt)
	local html = request(chapter.Link)
	local reader = html:match('id="readerarea"(.*)') or ""
	-- Stop before the chapter navigation and comments that follow the reader.
	local stop = reader:find('class="[^"]-chnav') or reader:find('id="comments"') or reader:find('class="[^"]-bixbox')
	if stop then
		reader = reader:sub(1, stop)
	end
	-- Pages sometimes appear twice (inside and outside <noscript>).
	reader = reader:gsub("<noscript>.-</noscript>", "")
	local seen = {}
	for tag in reader:gmatch("<img[^>]+>") do
		local link = imageFromTag(tag)
		if isPageImage(link) and not seen[link] then
			seen[link] = true
			dt[#dt + 1] = absolute(self.Link, link)
		end
	end
	if #dt > 0 then
		return
	end
	-- Pages loaded by ts_reader.run({...}), either inline or in a base64 data: script.
	local script = html
	local encoded = html:match('src="data:text/javascript;base64,(dHNfcmVhZGVyLnJ1bih7[^"]*)"')
	if encoded then
		script = base64decode(encoded)
	end
	for _, link in ipairs(imagesFromScript(script)) do
		dt[#dt + 1] = absolute(self.Link, link)
	end
end

function Source:loadChapterPage(link, dt)
	if CFG.ConvertWebP then
		dt.Link = viewable(link)
	else
		dt.Link = {Link = link, Header1 = "Referer: " .. self.Link .. "/"}
	end
end
