-- Generated from keiyoushi/extensions-source/src/es/jentranslation
-- by tools/generate.py. Don't edit by hand: changes are overwritten on the next sync.
-- To fix a site, change the template in tools/templates/ or exclude the site in tools/overrides.json.
-- Upstream customizes getChapterFeedUrl, getGenreList, getMangasByUrl, getPageList, getStatusList, mangaDetailsParse, parseSearchManga; this generic port may not handle that.

local Source = Parser:new("JenTranslation", "https://jentranslation11.blogspot.com", "ESP", "KEIJENTRANSLATIONES", 2000)
Source.NSFW = true

local CFG = {
	ChapterCategory = "Chapter",
	ConvertWebP = false,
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

-- Minimal JSON decoder (NOBORU has none). Objects become tables, arrays become lists, null is nil.
local jsonDecode
do
	local escapes = {['"'] = '"', ["\\"] = "\\", ["/"] = "/", b = "\b", f = "\f", n = "\n", r = "\r", t = "\t"}
	local parseValue

	local function skip(s, i)
		return s:find("[^ \t\r\n]", i) or #s + 1
	end

	local function parseString(s, i)
		-- s:sub(i, i) is the opening quote
		local parts, j = {}, i + 1
		while true do
			local k = s:find('["\\]', j)
			if not k then
				error("unterminated string")
			end
			parts[#parts + 1] = s:sub(j, k - 1)
			if s:sub(k, k) == '"' then
				return table.concat(parts), k + 1
			end
			local c = s:sub(k + 1, k + 1)
			if c == "u" then
				local code = tonumber(s:sub(k + 2, k + 5), 16) or 63
				j = k + 6
				if code >= 0xD800 and code <= 0xDBFF and s:sub(j, j + 1) == "\\u" then
					local low = tonumber(s:sub(j + 2, j + 5), 16) or 0
					code = 0x10000 + (code - 0xD800) * 0x400 + (low - 0xDC00)
					j = j + 6
				end
				parts[#parts + 1] = u8c(code)
			else
				parts[#parts + 1] = escapes[c] or c
				j = k + 2
			end
		end
	end

	function parseValue(s, i)
		i = skip(s, i)
		local c = s:sub(i, i)
		if c == "{" then
			local obj = {}
			i = skip(s, i + 1)
			if s:sub(i, i) == "}" then
				return obj, i + 1
			end
			while true do
				local key
				key, i = parseString(s, skip(s, i))
				i = skip(s, i)
				if s:sub(i, i) ~= ":" then
					error("expected ':' at " .. i)
				end
				obj[key], i = parseValue(s, i + 1)
				i = skip(s, i)
				c = s:sub(i, i)
				if c == "}" then
					return obj, i + 1
				elseif c ~= "," then
					error("expected ',' or '}' at " .. i)
				end
				i = i + 1
			end
		elseif c == "[" then
			local arr, n = {}, 0
			i = skip(s, i + 1)
			if s:sub(i, i) == "]" then
				return arr, i + 1
			end
			while true do
				n = n + 1
				arr[n], i = parseValue(s, i)
				i = skip(s, i)
				c = s:sub(i, i)
				if c == "]" then
					return arr, i + 1
				elseif c ~= "," then
					error("expected ',' or ']' at " .. i)
				end
				i = i + 1
			end
		elseif c == '"' then
			return parseString(s, i)
		elseif s:sub(i, i + 3) == "true" then
			return true, i + 4
		elseif s:sub(i, i + 4) == "false" then
			return false, i + 5
		elseif s:sub(i, i + 3) == "null" then
			return nil, i + 4
		end
		local num = s:match("^-?%d+%.?%d*[eE]?[-+]?%d*", i)
		if not num or num == "" then
			error("unexpected character at " .. i)
		end
		return tonumber(num), i + #num
	end

	-- Returns the decoded value, or nil if `text` isn't valid JSON.
	jsonDecode = function(text)
		local ok, value = pcall(parseValue, text or "", 1)
		if ok then
			return value
		end
		return nil
	end
end

-- ZeistManga (Blogger theme), ported from keiyoushi lib-multisrc/zeistmanga.
-- Lists and chapters come from Blogger's JSON feed API; pages from the chapter post.

local PAGE_SIZE = 20
local CHAPTER_PAGE_SIZE = 150
local INCLUDED = {"Series", "Manga", "Manhwa", "Manhua", "Doujinshi", "Web Novel (JP)", "Web Novel (KR)", "Web Novel (CN)"}
local EXCLUDED = {"Anime", "Novel", "Novela"}

local function feedUrl(self, label)
	return self.Link .. "/feeds/posts/default" .. (label and ("/-/" .. encode(label)) or "") .. "?alt=json"
end

-- Blogger search query that keeps series posts and drops chapter/anime/novel posts.
local function labelQuery()
	local parts = {}
	for _, l in ipairs(INCLUDED) do
		parts[#parts + 1] = 'label:"' .. l .. '"'
	end
	local q = "{" .. table.concat(parts, " ") .. "}"
	for _, l in ipairs(EXCLUDED) do
		q = q .. ' -label:"' .. l .. '"'
	end
	return q .. ' -label:"' .. CFG.ChapterCategory .. '"'
end

local function entryLink(entry)
	for _, link in ipairs(entry.link or {}) do
		if link.rel == "alternate" then
			return link.href
		end
	end
end

local function entryThumbnail(entry)
	local url = entry["media$thumbnail"] and entry["media$thumbnail"].url
	if url then
		-- Ask Blogger for a 600px wide cover instead of the 72px square thumbnail.
		return (url:gsub("/s%d+%-c/", "/w600/"):gsub("=s%d+%-c$", "=w600"))
	end
	local content = entry.content and entry.content["$t"] or ""
	return imageFromTag(content:match("<img[^>]+>")) or ""
end

local function listFeed(self, page, search, dt)
	local q = labelQuery()
	if search and search ~= "" then
		-- `search` arrives already URL-encoded from NOBORU.
		q = encode(q .. " ") .. search
	else
		q = encode(q)
	end
	local link = feedUrl(self) .. "&orderby=published&max-results=" .. (PAGE_SIZE + 1) .. "&start-index=" .. (PAGE_SIZE * (page - 1) + 1) .. "&q=" .. q
	local data = jsonDecode(request(link))
	local entries = data and data.feed and data.feed.entry or {}
	for i, entry in ipairs(entries) do
		if i > PAGE_SIZE then
			break
		end
		local href = entryLink(entry)
		if href then
			dt[#dt + 1] = CreateManga(stringify(entry.title and entry.title["$t"] or ""), href, coverLink(absolute(self.Link, entryThumbnail(entry))), self.ID, href)
			coroutine.yield(false)
		end
	end
	dt.NoPages = #entries <= PAGE_SIZE
end

function Source:getPopularManga(page, dt)
	listFeed(self, page, nil, dt)
end

function Source:getLatestManga(page, dt)
	listFeed(self, page, nil, dt)
end

function Source:searchManga(search, page, dt)
	listFeed(self, page, search, dt)
end

-- Feed of posts that have both the chapter label and `label` (the series' own label).
local function seriesChapterFeed(self, label)
	local segments = {}
	for part in label:gmatch("[^/]+") do
		segments[#segments + 1] = encode(part)
	end
	return self.Link .. "/feeds/posts/default/-/" .. encode(CFG.ChapterCategory) .. "/" .. table.concat(segments, "/") .. "?alt=json"
end

-- Works out the chapter feed from the series page, the way the theme's own scripts do.
local function chapterFeed(self, html, title)
	local label = html:match("clwd%.run%([\"'](.-)[\"']%)")
	if label then
		return seriesChapterFeed(self, label)
	end
	local old = html:match('id="myUL".-<script[^>]-src="([^"\'?]-/feeds/[^"\'?]+)')
	if old then
		return absolute(self.Link, old) .. "?alt=json"
	end
	label = html:match("label%s*=%s*'([^']+)'")
	if label then
		return feedUrl(self, label)
	end
	return seriesChapterFeed(self, title)
end

local function hasCategory(entry, term)
	for _, c in ipairs(entry.category or {}) do
		if c.term == term then
			return true
		end
	end
	return false
end

function Source:getChapters(manga, dt)
	local html = request(manga.Link)
	local feed = chapterFeed(self, html, manga.Name)
	local list, seen = {}, {}
	local start = 1
	for _ = 1, 50 do
		local data = jsonDecode(request(feed .. "&start-index=" .. start .. "&max-results=" .. CHAPTER_PAGE_SIZE))
		local f = data and data.feed
		local entries = f and f.entry or {}
		for _, entry in ipairs(entries) do
			local href = entryLink(entry)
			if href and not seen[href] and hasCategory(entry, CFG.ChapterCategory) then
				seen[href] = true
				list[#list + 1] = {Name = stringify(entry.title and entry.title["$t"] or ""), Link = href, Pages = {}, Manga = manga}
			end
		end
		start = start + #entries
		local total = tonumber(f and f["openSearch$totalResults"] and f["openSearch$totalResults"]["$t"] or "") or 0
		if #entries == 0 or start > total then
			break
		end
	end
	for _, c in ipairs(oldestFirst(list)) do
		dt[#dt + 1] = c
	end
end

local function addImages(self, html, dt, filter)
	local seen = {}
	for tag in html:gmatch("<img[^>]+>") do
		local link = imageFromTag(tag)
		if isPageImage(link) and (not filter or link:find(filter)) and not seen[link] then
			seen[link] = true
			dt[#dt + 1] = absolute(self.Link, link)
		end
	end
end

function Source:prepareChapter(chapter, dt)
	local html = request(chapter.Link)
	-- The theme's reader: images inside div.check-box (one div.separator per page).
	local reader = html:match('class="[^"]-check%-box[^"]-"(.*)')
	if reader then
		reader = reader:match("^(.-)<div[^>]-class=\"[^\"]-%f[%w]post%-footer") or reader:match("^(.-)<footer") or reader
		addImages(self, reader, dt)
	end
	if #dt == 0 then
		-- Other layouts: every Blogger-hosted image in the post body.
		local body = html:match('class="[^"]-post%-body(.*)') or html:match('id="post%-body(.*)') or html
		addImages(self, body, dt, "blogger%.googleusercontent%.com")
		if #dt == 0 then
			addImages(self, body, dt, "bp%.blogspot%.com")
		end
	end
end

function Source:loadChapterPage(link, dt)
	if CFG.ConvertWebP then
		dt.Link = viewable(link)
	else
		dt.Link = {Link = link, Header1 = "Referer: " .. self.Link .. "/"}
	end
end
