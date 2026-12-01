-- PizzaReader, ported from keiyoushi lib-multisrc/pizzareader. Everything comes from its JSON API.

local function api(self, path)
	return self.Link .. CFG.ApiPath .. path
end

-- Manga and chapter links are the site's web URLs; the API serves the same paths under ApiPath.
local function apiFor(self, link)
	return api(self, link:sub(#self.Link + 1))
end

local function addComics(self, comics, dt)
	for _, comic in ipairs(comics) do
		if comic.url and comic.url ~= "" then
			local link = absolute(self.Link, comic.url)
			dt[#dt + 1] = CreateManga(stringify(comic.title or ""), link, coverLink(absolute(self.Link, comic.thumbnail or "")), self.ID, link)
			coroutine.yield(false)
		end
	end
end

local function comics(self, path)
	local data = jsonDecode(request(api(self, path)))
	return data and data.comics or {}
end

function Source:getPopularManga(page, dt)
	dt.NoPages = true
	if page == 1 then
		addComics(self, comics(self, "/comics"), dt)
	end
end

function Source:getLatestManga(page, dt)
	dt.NoPages = true
	if page > 1 then
		return
	end
	local list = {}
	for _, comic in ipairs(comics(self, "/comics")) do
		if comic.last_chapter and comic.last_chapter.published_on then
			list[#list + 1] = comic
		end
	end
	-- ISO timestamps sort correctly as strings.
	table.sort(list, function(a, b)
		return a.last_chapter.published_on > b.last_chapter.published_on
	end)
	for i = #list, 11, -1 do
		list[i] = nil
	end
	addComics(self, list, dt)
end

function Source:searchManga(search, page, dt)
	dt.NoPages = true
	if page == 1 then
		-- The query is a path segment here, where "+" isn't a space.
		addComics(self, comics(self, "/search/" .. search:gsub("%+", "%%20")), dt)
	end
end

function Source:getChapters(manga, dt)
	local data = jsonDecode(request(apiFor(self, manga.Link)))
	local chapters = data and data.comic and data.comic.chapters or {}
	local list = {}
	for i, ch in ipairs(chapters) do
		if ch.url and ch.url ~= "" then
			list[#list + 1] = {Name = stringify(ch.full_title or ""), Link = absolute(self.Link, ch.url), Pages = {}, Manga = manga, n = tonumber(ch.chapter) or -1, s = tonumber(ch.subchapter) or 0, i = i}
		end
	end
	-- The API lists newest first; order by chapter and subchapter number, oldest first.
	table.sort(list, function(a, b)
		if a.n ~= b.n then
			return a.n < b.n
		elseif a.s ~= b.s then
			return a.s < b.s
		end
		return a.i > b.i
	end)
	for _, c in ipairs(list) do
		dt[#dt + 1] = {Name = c.Name, Link = c.Link, Pages = c.Pages, Manga = c.Manga}
	end
end

function Source:prepareChapter(chapter, dt)
	local data = jsonDecode(request(apiFor(self, chapter.Link)))
	local pages = data and data.chapter and data.chapter.pages or {}
	for _, link in ipairs(pages) do
		if isPageImage(link) then
			dt[#dt + 1] = absolute(self.Link, link)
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
