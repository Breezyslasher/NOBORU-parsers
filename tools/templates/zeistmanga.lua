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
