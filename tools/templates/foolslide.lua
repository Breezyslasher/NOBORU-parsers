-- FoolSlide reader, ported from keiyoushi lib-multisrc/foolslide.
-- Lists and chapters are HTML; each chapter page carries its images as `var pages = [...]` JSON.

local ADULT = "adult=true"

local function base(self)
	return self.Link .. CFG.UrlModifier
end

-- FoolSlide hides adult series behind a confirmation form; posting adult=true skips it.
local function adultRequest(link)
	return request(link, {Method = "POST", PostData = ADULT, Referer = link})
end

local function titleLink(block)
	for tag, inner in block:gmatch("(<a[^>]-href%s*=%s*[\"'][^\"']+[\"'][^>]*>)(.-)</a>") do
		local title = tag:match('%stitle%s*=%s*"([^"]*)"') or tag:match("%stitle%s*=%s*'([^']*)'")
		if title then
			local name = stripTags(inner)
			return tag:match("href%s*=%s*[\"']([^\"']+)[\"']"), name ~= "" and name or stripTags(title)
		end
	end
end

local function parseGroups(self, html, dt)
	local seen, count = {}, 0
	for _, block in ipairs(splitByClass(html, {"group"})) do
		local href, title = titleLink(block)
		if href then
			local link = absolute(self.Link, href)
			if not seen[link] then
				seen[link] = true
				local image = imageFromTag(block:match("<img[^>]+>"))
				image = image and coverLink(absolute(self.Link, (image:gsub("/thumb_", "/")))) or ""
				dt[#dt + 1] = CreateManga(title, link, image, self.ID, link)
				count = count + 1
				coroutine.yield(false)
			end
		end
	end
	return count
end

local function hasNext(html)
	return html:find('class="[^"]-%f[%w]next%f[^%w]')
end

local function listPage(self, path, page, dt)
	local html = request(base(self) .. path .. page .. "/")
	local count = parseGroups(self, html, dt)
	dt.NoPages = count == 0 or not hasNext(html)
end

function Source:getPopularManga(page, dt)
	listPage(self, "/directory/", page, dt)
end

function Source:getLatestManga(page, dt)
	listPage(self, "/latest/", page, dt)
end

function Source:searchManga(search, page, dt)
	-- The search form only returns one page.
	dt.NoPages = true
	if page > 1 then
		return
	end
	local html = request(base(self) .. "/search/", {Method = "POST", PostData = "search=" .. search, Referer = base(self) .. "/"})
	parseGroups(self, html, dt)
	dt.NoPages = true
end

function Source:getChapters(manga, dt)
	local html = adultRequest(manga.Link)
	local list, seen = {}, {}
	for _, block in ipairs(splitByClass(html, {"element"})) do
		local href, name = titleLink(block)
		if href then
			local link = absolute(self.Link, href)
			if not seen[link] then
				seen[link] = true
				list[#list + 1] = {Name = name, Link = link, Pages = {}, Manga = manga}
			end
		end
	end
	for _, c in ipairs(oldestFirst(list)) do
		dt[#dt + 1] = c
	end
end

function Source:prepareChapter(chapter, dt)
	local html = adultRequest(chapter.Link)
	local pages = jsonDecode(html:match("var%s+pages%s*=%s*(%b[])") or "") or {}
	for _, page in ipairs(pages) do
		local link = type(page) == "table" and page.url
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
