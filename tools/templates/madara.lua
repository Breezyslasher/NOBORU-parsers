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
