-- WPComics theme (NetTruyen-style sites), ported from keiyoushi lib-multisrc/wpcomics.

-- The theme's imageOrNull: data-original, then data-src, then src, each only if it's an http(s) link.
local function wpImage(tag)
	if not tag then
		return nil
	end
	for _, attr in ipairs({"data%-original", "data%-src", "src"}) do
		local v = tag:match("%s" .. attr .. '%s*=%s*"([^"]+)"') or tag:match("%s" .. attr .. "%s*=%s*'([^']+)'")
		v = v and trim(v)
		if v and (v:find("^https?://") or v:find("^//")) then
			return v
		end
	end
	return nil
end

local function parseList(self, html, dt)
	local seen, count = {}, 0
	for _, block in ipairs(splitByClass(html, {"item"})) do
		local tag, inner = block:match("<h3[^>]*>%s*(<a[^>]-href%s*=%s*[\"'][^\"']+[\"'][^>]*>)(.-)</a>")
		if tag then
			local link = absolute(self.Link, tag:match("href%s*=%s*[\"']([^\"']+)[\"']"))
			if not seen[link] then
				seen[link] = true
				local image = block:match('class="[^"]-%f[%w]image%f[^%w%-].-(<img[^>]+>)') or block:match("<img[^>]+>")
				dt[#dt + 1] = CreateManga(stripTags(inner), link, coverLink(absolute(self.Link, wpImage(image) or "")), self.ID, link)
				count = count + 1
				coroutine.yield(false)
			end
		end
	end
	return count
end

local function hasNextPage(html)
	return html:find('<a[^>]-class="[^"]-next%-page') or html:find('<a[^>]-rel="next"') or html:find('<li[^>]-class="[^"]-active[^"]-"[^>]*>.-</li>%s*<li[^>]*>%s*<a')
end

local function listPage(self, link, dt)
	local html = request(link)
	local count = parseList(self, html, dt)
	dt.NoPages = count == 0 or not hasNextPage(html)
end

function Source:getPopularManga(page, dt)
	listPage(self, self.Link .. "/" .. CFG.PopularPath .. (page > 1 and ("?page=" .. page) or ""), dt)
end

function Source:getLatestManga(page, dt)
	listPage(self, self.Link .. (page > 1 and ("/?page=" .. page) or "/"), dt)
end

function Source:searchManga(search, page, dt)
	listPage(self, self.Link .. "/" .. CFG.SearchPath .. "?" .. CFG.QueryParam .. "=" .. search .. "&page=" .. page, dt)
end

local function chaptersFromApi(self, manga)
	local slug = manga.Link:gsub("/+$", ""):match("([^/]+)$") or ""
	local data = jsonDecode(request(self.Link .. "/Comic/Services/ComicService.asmx/ChapterList?slug=" .. slug, {Ajax = true, Referer = manga.Link})) or {}
	local list = {}
	for _, c in ipairs(data.data or {}) do
		if c.chapter_slug then
			local link = self.Link .. "/truyen-tranh/" .. slug .. "/" .. c.chapter_slug
			list[#list + 1] = {Name = stringify(c.chapter_name or c.chapter_slug), Link = link, Pages = {}, Manga = manga}
		end
	end
	return list
end

local function chaptersFromPage(self, manga, html)
	local area = html:match('class="[^"]-%f[%w]list%-chapter%f[^%w%-](.*)') or ""
	local list, seen = {}, {}
	for attrs, li in area:gmatch("<li([^>]*)>(.-)</li>") do
		if not attrs:find("heading") then
			local tag, inner = li:match("(<a[^>]-href%s*=%s*[\"'][^\"']+[\"'][^>]*>)(.-)</a>")
			if tag then
				local link = absolute(self.Link, tag:match("href%s*=%s*[\"']([^\"']+)[\"']"))
				if not seen[link] then
					seen[link] = true
					local name = stripTags(inner)
					list[#list + 1] = {Name = name ~= "" and name or link:match("([^/]+)/?$"), Link = link, Pages = {}, Manga = manga}
				end
			end
		end
	end
	return list
end

function Source:getChapters(manga, dt)
	local list = {}
	if CFG.UseChapterListApi then
		list = chaptersFromApi(self, manga)
	end
	if #list == 0 then
		list = chaptersFromPage(self, manga, request(manga.Link))
	end
	for _, c in ipairs(oldestFirst(list)) do
		dt[#dt + 1] = c
	end
end

function Source:prepareChapter(chapter, dt)
	local html = request(chapter.Link)
	local seen = {}
	-- div.page-chapter > img and li.blocks-gallery-item img
	for _, block in ipairs(splitByClass(html, {"page-chapter", "blocks-gallery-item"})) do
		local link = wpImage(block:match("<img[^>]+>"))
		if isPageImage(link) then
			link = absolute(self.Link, link)
			if not seen[link] then
				seen[link] = true
				dt[#dt + 1] = link
			end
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
