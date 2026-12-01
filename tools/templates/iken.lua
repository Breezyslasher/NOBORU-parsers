-- Iken, ported from keiyoushi lib-multisrc/iken. Everything comes from the site's JSON API,
-- served from the api. subdomain. Locked (paid or timed) chapters are left out.

local function api(self, path)
	local apiBase = CFG.ApiUrl ~= "" and CFG.ApiUrl or self.Link:gsub("^https://", "https://api.", 1)
	return apiBase .. path
end

local function isNovel(post)
	return post.isNovel == true or (type(post.seriesType) == "string" and post.seriesType:upper() == "NOVEL")
end

local function query(self, page, order, search, dt)
	local link = api(self, "/api/query?perPage=" .. CFG.PerPage .. "&searchTerm=" .. (search or ""))
	if order then
		link = link .. "&orderBy=" .. order
	end
	local data = jsonDecode(request(link .. "&page=" .. page))
	local posts = data and data.posts or {}
	for _, post in ipairs(posts) do
		if post.slug and post.id and not isNovel(post) then
			-- The id is needed for chapter requests; keep it after # in the series URL.
			local link = self.Link .. "/series/" .. post.slug .. "#" .. post.id
			dt[#dt + 1] = CreateManga(stringify(post.postTitle or ""), link, coverLink(post.featuredImage or ""), self.ID, self.Link .. "/series/" .. post.slug)
			coroutine.yield(false)
		end
	end
	dt.NoPages = #posts == 0 or (tonumber(data and data.totalCount) or 0) <= page * CFG.PerPage
end

function Source:getPopularManga(page, dt)
	query(self, page, "totalViews", nil, dt)
end

function Source:getLatestManga(page, dt)
	query(self, page, "lastChapterAddedAt", nil, dt)
end

function Source:searchManga(search, page, dt)
	query(self, page, nil, search, dt)
end

local function isLocked(ch)
	return ch.isLocked == true or ch.isTimeLocked == true or (ch.chapterPurchased == false and (tonumber(ch.price) or 0) ~= 0)
end

local function numberText(n)
	if type(n) == "number" and n == math.floor(n) then
		return string.format("%d", n)
	end
	return tostring(n or "")
end

function Source:getChapters(manga, dt)
	local slug, id = manga.Link:match("/series/([^/#]+)#(%d+)")
	if not slug then
		return
	end
	local data = jsonDecode(request(api(self, "/api/post?postSlug=" .. slug))) or {}
	local chapters = data.post and data.post.chapters or {}
	-- Long series only list some chapters with the post; the chapters endpoint has all of them.
	if (tonumber(data.totalChapterCount) or 0) > #chapters then
		local all = jsonDecode(request(api(self, "/api/chapters?postId=" .. id)))
		if all and all.post and all.post.chapters and #all.post.chapters > #chapters then
			chapters = all.post.chapters
		end
	end
	local list = {}
	for i, ch in ipairs(chapters) do
		if ch.id and ch.slug and not isLocked(ch) then
			local title = (type(ch.title) == "string" and ch.title:find("%S")) and (" - " .. ch.title) or ""
			list[#list + 1] = {
				Name = stringify("Chapter " .. numberText(ch.number) .. title),
				Link = self.Link .. "/series/" .. slug .. "/" .. ch.slug .. "#" .. ch.id,
				Pages = {},
				Manga = manga,
				n = tonumber(ch.number) or -1,
				i = i
			}
		end
	end
	table.sort(list, function(a, b)
		if a.n ~= b.n then
			return a.n < b.n
		end
		return a.i > b.i
	end)
	for _, c in ipairs(list) do
		dt[#dt + 1] = {Name = c.Name, Link = c.Link, Pages = c.Pages, Manga = c.Manga}
	end
end

function Source:prepareChapter(chapter, dt)
	local id = chapter.Link:match("#(%d+)$")
	if not id then
		return
	end
	local data = jsonDecode(request(api(self, "/api/chapter?chapterId=" .. id)))
	local ch = data and data.chapter
	if not ch then
		return
	end
	if ch.isPermanentlyLocked or ch.isLockedByCoins or ch.isShortLinkLocked then
		Console.write(self.Name .. ": this chapter is locked")
		return
	end
	local images = {}
	for i, img in ipairs(ch.images or {}) do
		if type(img) == "table" and isPageImage(img.url) then
			local key
			if CFG.SortPagesByFilename then
				key = tonumber((img.url:match("([^/]+)$") or ""):match("(%d+)")) or math.huge
			else
				key = tonumber(img.order) or math.huge
			end
			images[#images + 1] = {url = img.url, key = key, i = i}
		end
	end
	table.sort(images, function(a, b)
		if a.key ~= b.key then
			return a.key < b.key
		end
		return a.i < b.i
	end)
	for _, img in ipairs(images) do
		dt[#dt + 1] = (img.url:gsub(" ", "%%20"))
	end
end

function Source:loadChapterPage(link, dt)
	if CFG.ConvertWebP then
		dt.Link = viewable(link)
	else
		dt.Link = {Link = link, Header1 = "Referer: " .. self.Link .. "/"}
	end
end
