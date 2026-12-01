-- InitManga theme, ported from keiyoushi lib-multisrc/initmanga.
-- Chapters whose page list is AES-encrypted or behind the image vault can't be read here.

local SEARCH_PAGE_SIZE = 10

local function cardImage(block)
	local tag = block:match("<img[^>]+>")
	if not tag then
		return nil
	end
	for _, attr in ipairs({"data%-original%-src", "data%-src", "src"}) do
		local v = tag:match("%s" .. attr .. '%s*=%s*"([^"]+)"')
		if v and trim(v) ~= "" and not v:find("^data:") then
			return trim(v)
		end
	end
	return nil
end

local function mangaList(self, path, page, dt)
	local link = self.Link .. "/" .. path .. "/"
	if page > 1 then
		link = link .. "page/" .. page .. "/"
	end
	local html = request(link)
	local blocks = splitByClass(html, {"manga-card"})
	if #blocks == 0 then
		local grid = html:match('class="[^"]-manga%-item%-grid(.*)') or ""
		blocks = splitByClass(grid, {"uk-panel"})
	end
	local seen, count = {}, 0
	for _, block in ipairs(blocks) do
		local tag, inner = block:match("<h[23][^>]*>%s*(<a[^>]-href%s*=%s*[\"'][^\"']+[\"'][^>]*>)(.-)</a>")
		if tag then
			local href = absolute(self.Link, tag:match("href%s*=%s*[\"']([^\"']+)[\"']"))
			if not seen[href] then
				seen[href] = true
				dt[#dt + 1] = CreateManga(stripTags(inner), href, coverLink(absolute(self.Link, cardImage(block) or "")), self.ID, href)
				count = count + 1
				coroutine.yield(false)
			end
		end
	end
	local nextLink = false
	local pagination = html:match('class="[^"]-uk%-pagination(.-)</ul>') or ""
	for li in pagination:gmatch("<li.-</li>") do
		if li:find("uk%-pagination%-next") and not li:match('^<li[^>]-class="[^"]-uk%-disabled') then
			nextLink = true
		end
	end
	dt.NoPages = count == 0 or not nextLink
end

function Source:getPopularManga(page, dt)
	mangaList(self, CFG.PopularUrlSlug, page, dt)
end

function Source:getLatestManga(page, dt)
	mangaList(self, CFG.LatestUrlSlug, page, dt)
end

function Source:searchManga(search, page, dt)
	local results = jsonDecode(request(self.Link .. "/wp-json/initlise/v1/search?term=" .. search .. "&page=" .. page)) or {}
	for _, r in ipairs(results) do
		-- Search also returns other post types (stickers).
		if r.post_type == "manga" and r.url then
			dt[#dt + 1] = CreateManga(stripTags(r.title or ""), r.url, coverLink(r.thumb or ""), self.ID, r.url)
			coroutine.yield(false)
		end
	end
	dt.NoPages = #results < SEARCH_PAGE_SIZE
end

local function chapterName(c)
	local title = trim(stringify(c.title or ""))
	local lower = title:lower()
	if lower:find("^bölüm") or lower:find("^chapter") then
		return title
	end
	local number = tostring(c.number or ""):gsub("%.0$", "")
	return CFG.ChapterPrefix .. " " .. number .. (title ~= "" and (" - " .. title) or "")
end

function Source:getChapters(manga, dt)
	local html = request(manga.Link)
	local id = html:match('<body[^>]-class="[^"]-postid%-(%d+)')
	if not id then
		return
	end
	local mangaPath = manga.Link:gsub("/+$", "")
	local list = {}
	local page, total = 1, 1
	repeat
		local data = jsonDecode(request(self.Link .. "/wp-json/initmanga/v1/chapters?manga_id=" .. id .. "&per_page=50&paged=" .. page)) or {}
		total = tonumber(data.total_pages) or 1
		for _, c in ipairs(data.items or {}) do
			-- Chapters that need coins or a login can't be read.
			local locked = c.lock_type and c.lock_type ~= "none" and not c.is_purchased
			if c.slug and not locked then
				list[#list + 1] = {Name = chapterName(c), Link = mangaPath .. "/" .. c.slug:gsub("^/+", ""):gsub("/+$", "") .. "/", Pages = {}, Manga = manga}
			end
		end
		page = page + 1
	until page > total or page > 100
	for _, c in ipairs(oldestFirst(list)) do
		dt[#dt + 1] = c
	end
end

function Source:prepareChapter(chapter, dt)
	local html = request(chapter.Link)
	if html:find('class="[^"]-lock%-card') then
		return
	end
	local content = html:match('id="chapter%-content"(.*)') or ""
	local stop = content:find('class="[^"]-chapter%-nav') or content:find('id="comments"') or content:find("<footer")
	if stop then
		content = content:sub(1, stop)
	end
	for name, attrs in content:gmatch("<(%a+)(%s[^>]*)>") do
		local link
		if name == "canvas" then
			-- The site's initMangaResolveImgSrc: base64, then reversed.
			local enc = attrs:match('data%-enc%s*=%s*"([^"]+)"')
			link = enc and base64decode(enc):reverse()
		elseif name == "img" then
			link = cardImage("<img" .. attrs .. ">")
		end
		if isPageImage(link) then
			dt[#dt + 1] = absolute(self.Link, link)
		end
	end
	if #dt == 0 and (html:find("imip%-protected%-gallery") or html:find("ciphertext")) then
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
