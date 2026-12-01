-- Generated from keiyoushi/extensions-source/src/pt/noindexscan
-- by tools/generate.py. Don't edit by hand: changes are overwritten on the next sync.
-- To fix a site, change the template in tools/templates/ or exclude the site in tools/overrides.json.
-- Upstream customizes addTo, archiveSelector, archiveUrlBuilder, chapterFromElement, getHomeUrl, getLatestUpdates, getPopularManga, getSearchMangaList, nextPageSelector, parseDetails, postId; this generic port may not handle that.

local Source = Parser:new("Hanami Heaven", "https://hanamiheaven.org", "BRA", "KEINOINDEXSCANPTBR", 2006)
Source.NSFW = true

local CFG = {
	ChapterAjaxPaginatedParam = "t",
	ChapterMode = "MangaPage",
	ConvertWebP = false,
	FilterNonMangaItems = true,
	MangaSubString = "todas-as-obras",
	UseAjaxListing = false,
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

-- Madara (WordPress "WP Manga") theme, ported from keiyoushi lib-multisrc/madara.

local ARCHIVE_CLASSES = {"page-item-detail", "manga__item", "c-tabs-item__content"}
local CHAPTER_CLASSES = {"wp-manga-chapter"}
local PAGE_SIZE = 25

local function mangaFromBlock(self, block)
	local link, title
	local titleArea = block:match("post%-title.-(<a[^>]-href%s*=%s*[\"'][^\"']+[\"'][^>]*>.-</a>)")
	if titleArea then
		link = titleArea:match("href%s*=%s*[\"']([^\"']+)[\"']")
		title = titleArea:match(">(.-)</a>$")
	end
	if not link then
		-- Sites that changed the title markup: take the first link into the manga directory.
		for tag, inner in block:gmatch("(<a[^>]-href%s*=%s*[\"'][^\"']+[\"'][^>]*>)(.-)</a>") do
			local href = tag:match("href%s*=%s*[\"']([^\"']+)[\"']")
			if href:find("/" .. CFG.MangaSubString .. "/[^/]+", 1) then
				link = href
				title = tag:match('title%s*=%s*"([^"]+)"') or inner
				if stripTags(title) ~= "" then
					break
				end
			end
		end
	end
	if not link then
		return nil
	end
	title = stripTags(title)
	if title == "" then
		title = stripTags(block:match('<img[^>]-alt%s*=%s*"([^"]+)"') or "")
	end
	local image = coverLink(absolute(self.Link, imageFromTag(block:match("<img[^>]+>")) or ""))
	return CreateManga(title, absolute(self.Link, link), image, self.ID, absolute(self.Link, link))
end

local function parseArchive(self, html, dt)
	local seen, count = {}, 0
	for _, block in ipairs(splitByClass(html, ARCHIVE_CLASSES)) do
		local manga = mangaFromBlock(self, block)
		if manga and not seen[manga.Link] then
			seen[manga.Link] = true
			dt[#dt + 1] = manga
			count = count + 1
			coroutine.yield(false)
		end
	end
	return count
end

local function hasNextPage(html)
	return html:find('class="[^"]-nav%-previous') or html:find('class="[^"]-nextpostslink') or html:find('id="navigation%-ajax"') or html:find('class="[^"]-next page%-numbers')
end

local function archivePage(self, page, order, dt)
	local link = self.Link .. "/" .. CFG.MangaSubString .. "/"
	if page > 1 then
		link = link .. "page/" .. page .. "/"
	end
	local html = request(link .. "?m_orderby=" .. order)
	local count = parseArchive(self, html, dt)
	dt.NoPages = count == 0 or not hasNextPage(html)
end

local function ajaxPage(self, page, metaKey, dt)
	local post = {
		"action=madara_load_more",
		"page=" .. (page - 1),
		"template=madara-core/content/content-archive",
		"vars[paged]=1",
		"vars[orderby]=meta_value_num",
		"vars[template]=archive",
		"vars[sidebar]=full",
		"vars[post_type]=wp-manga",
		"vars[post_status]=publish",
		"vars[meta_key]=" .. metaKey,
		"vars[order]=desc",
		"vars[manga_archives_item_layout]=big_thumbnail",
		"vars[posts_per_page]=" .. PAGE_SIZE
	}
	if CFG.FilterNonMangaItems then
		post[#post + 1] = "vars[meta_query][0][key]=_wp_manga_chapter_type"
		post[#post + 1] = "vars[meta_query][0][value]=manga"
	end
	local html = request(self.Link .. "/wp-admin/admin-ajax.php", {Method = "POST", PostData = table.concat(post, "&"), Ajax = true, Referer = self.Link .. "/"})
	local count = parseArchive(self, html, dt)
	dt.NoPages = count < PAGE_SIZE
	return count
end

function Source:getPopularManga(page, dt)
	if CFG.UseAjaxListing and ajaxPage(self, page, "_wp_manga_views", dt) > 0 then
		return
	end
	archivePage(self, page, "views", dt)
end

function Source:getLatestManga(page, dt)
	if CFG.UseAjaxListing and ajaxPage(self, page, "_latest_update", dt) > 0 then
		return
	end
	archivePage(self, page, "latest", dt)
end

function Source:searchManga(search, page, dt)
	local link = self.Link .. "/"
	if page > 1 then
		link = link .. "page/" .. page .. "/"
	end
	local html = request(link .. "?s=" .. search .. "&post_type=wp-manga")
	local count = parseArchive(self, html, dt)
	dt.NoPages = count == 0 or not hasNextPage(html)
end

local function parseChapters(html, mangaLink)
	local list, seen = {}, {}
	for _, block in ipairs(splitByClass(html, CHAPTER_CLASSES)) do
		local tag, inner = block:match("(<a[^>]-href%s*=%s*[\"'][^\"']+[\"'][^>]*>)(.-)</a>")
		if tag then
			local link = absolute(mangaLink, tag:match("href%s*=%s*[\"']([^\"']+)[\"']"))
			-- Drop the release date and "new" badges some sites put inside the link.
			inner = inner:gsub("<span[^>]-chapter%-release%-date.-</span>", ""):gsub("<i[^>]*>.-</i>", "")
			local name = stripTags(inner)
			if link ~= "" and link ~= "#" and not seen[link] then
				seen[link] = true
				list[#list + 1] = {Name = name ~= "" and name or link:match("([^/]+)/?$"), Link = link}
			end
		end
	end
	return list
end

local function mangaAjax(mangaLink, suffix)
	local base = mangaLink:gsub("/+$", "")
	return request(base .. "/ajax/chapters/" .. (suffix or ""), {Method = "POST", Ajax = true, Referer = mangaLink})
end

local function mangaId(html)
	return html:match('id="manga%-chapters%-holder"[^>]-data%-id="(%d+)"') or html:match('data%-id="(%d+)"[^>]-id="manga%-chapters%-holder"') or html:match('class="rating%-post%-id"[^>]-value="(%d+)"') or html:match('value="(%d+)"[^>]-class="rating%-post%-id"') or html:match('data%-post="(%d+)"') or html:match('rel=[\'"]shortlink[\'"][^>]-%?p=(%d+)') or html:match("%?p=(%d+)[\"'][^>]-rel=[\"']shortlink")
end

local CHAPTER_MODES = {
	MangaPage = function(self, mangaLink, page)
		return parseChapters(page, mangaLink)
	end,
	MangaAjax = function(self, mangaLink)
		return parseChapters(mangaAjax(mangaLink), mangaLink)
	end,
	MangaAjaxPaginated = function(self, mangaLink)
		local all, lastLink = {}, nil
		for p = 1, 200 do
			local chapters = parseChapters(mangaAjax(mangaLink, "?" .. CFG.ChapterAjaxPaginatedParam .. "=" .. p), mangaLink)
			if #chapters == 0 or chapters[#chapters].Link == lastLink then
				break
			end
			for _, c in ipairs(chapters) do
				all[#all + 1] = c
			end
			lastLink = chapters[#chapters].Link
		end
		return all
	end,
	AdminAjax = function(self, mangaLink, page)
		local id = mangaId(page)
		if not id then
			return {}
		end
		local html = request(self.Link .. "/wp-admin/admin-ajax.php", {Method = "POST", PostData = "action=manga_get_chapters&manga=" .. id, Ajax = true, Referer = mangaLink})
		return parseChapters(html, mangaLink)
	end,
	MangaAjaxQuery = function(self, mangaLink)
		local slug = mangaLink:gsub("/+$", ""):match("([^/]+)$") or ""
		local html = request(self.Link .. "/index.php", {Method = "POST", PostData = "manga-core=" .. slug .. "&manga_ajax=1&maction=get_chapters", Ajax = true, Referer = mangaLink})
		return parseChapters(html, mangaLink)
	end
}
local FALLBACK_ORDER = {"MangaPage", "MangaAjax", "AdminAjax"}

function Source:getChapters(manga, dt)
	local page = request(manga.Link)
	local chapters = CHAPTER_MODES[CFG.ChapterMode](self, manga.Link, page)
	-- Sites switch chapter loading modes over time; try the other common ones before giving up.
	for _, mode in ipairs(FALLBACK_ORDER) do
		if #chapters > 0 then
			break
		end
		if mode ~= CFG.ChapterMode then
			chapters = CHAPTER_MODES[mode](self, manga.Link, page)
		end
	end
	for _, c in ipairs(oldestFirst(chapters)) do
		dt[#dt + 1] = {Name = c.Name, Link = c.Link, Pages = {}, Manga = manga}
	end
end

local function parsePages(self, html, dt)
	local reading = html:match("reading%-content(.*)") or html
	for _, block in ipairs(splitByClass(reading, {"page-break", "blocks-gallery-item"})) do
		local link = imageFromTag(block:match("<img[^>]+>"))
		if isPageImage(link) then
			dt[#dt + 1] = absolute(self.Link, link)
		end
	end
	if #dt == 0 then
		for tag in reading:gmatch("<img[^>]+>") do
			if tag:find("wp%-manga%-chapter%-img") then
				local link = imageFromTag(tag)
				if isPageImage(link) then
					dt[#dt + 1] = absolute(self.Link, link)
				end
			end
		end
	end
end

function Source:prepareChapter(chapter, dt)
	local link = chapter.Link
	local html = request(link)
	if html:find('id="single%-pager"') then
		html = request(link .. (link:find("%?") and "&" or "?") .. "style=list")
	end
	parsePages(self, html, dt)
	if #dt == 0 and html:find("chapter%-protector%-data") then
		Console.write(self.Name .. ": this chapter uses encrypted pages, which these parsers can't read")
	end
end

function Source:loadChapterPage(link, dt)
	if CFG.ConvertWebP then
		dt.Link = viewable(link)
	else
		dt.Link = {Link = link, Header1 = "Referer: " .. self.Link .. "/"}
	end
end
