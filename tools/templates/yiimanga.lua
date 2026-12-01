-- Yiimanga theme, ported from keiyoushi lib-multisrc/yiimanga.

local LIST_CLASSES = {"latest-item", "list-item"}

local function parseList(self, html, dt)
	local seen, count = {}, 0
	for _, block in ipairs(splitByClass(html, LIST_CLASSES)) do
		-- Title link: inside .item-title, or the link wrapping an <h3>/<h4> in .latest-right.
		local tag, inner = block:match("item%-title.-(<a[^>]-href%s*=%s*[\"'][^\"']+[\"'][^>]*>)(.-)</a>")
		if not tag then
			for t, i in block:gmatch("(<a[^>]-href%s*=%s*[\"'][^\"']+[\"'][^>]*>)(.-)</a>") do
				if i:find("<h[34]") then
					tag, inner = t, i
					break
				end
			end
		end
		if tag then
			local link = absolute(self.Link, tag:match("href%s*=%s*[\"']([^\"']+)[\"']"))
			local title = stripTags(inner)
			if title == "" then
				title = stripTags(tag:match('title%s*=%s*"([^"]*)"') or "")
			end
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
	local pagination = html:match('id="pagination"(.*)')
	return pagination and pagination:find('<li[^>]-class="[^"]-%f[%w]next%f[^%w][^"]-"[^>]*>%s*<a')
end

local function listPage(self, link, dt)
	local html = request(link)
	local count = parseList(self, html, dt)
	dt.NoPages = count == 0 or not hasNextPage(html)
end

function Source:getLatestManga(page, dt)
	listPage(self, self.Link .. "/page/" .. page .. "/", dt)
end

function Source:getPopularManga(page, dt)
	if CFG.PopularPath == "" then
		return self:getLatestManga(page, dt)
	end
	listPage(self, self.Link .. "/" .. CFG.PopularPath .. "/page/" .. page .. "/?order=views", dt)
end

function Source:searchManga(search, page, dt)
	listPage(self, self.Link .. "/search/?" .. CFG.SearchParam .. "=" .. search .. "&page=" .. page, dt)
end

function Source:getChapters(manga, dt)
	local html = request(manga.Link)
	local area = html:match('<ul[^>]-class="[^"]-%f[%w]chapter%-list%f[^%w%-].-</ul>') or html:match('<ul[^>]-class="[^"]-row%-content%-chapter.-</ul>') or html:match('class="[^"]-%f[%w]list%-items%f[^%w%-].-</ul>') or ""
	local list, seen = {}, {}
	for li in area:gmatch("<li.-</li>") do
		local tag, inner = li:match("(<a[^>]-href%s*=%s*[\"'][^\"']+[\"'][^>]*>)(.-)</a>")
		if tag then
			local link = absolute(self.Link, tag:match("href%s*=%s*[\"']([^\"']+)[\"']"))
			local name = li:match('class="[^"]-chapter%-name[^"]-"[^>]*>(.-)</') or inner:match("<span[^>]*>(.-)</span>") or inner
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

function Source:prepareChapter(chapter, dt)
	local html = request(chapter.Link)
	local reader = html:match('class="[^"]-%f[%w]reading%-content%f[^%w%-](.*)') or html:match('class="[^"]-%f[%w]read%-content%f[^%w%-](.*)') or ""
	local stop = reader:find('<footer') or reader:find('class="[^"]-chapter%-nav') or reader:find('id="comments"')
	if stop then
		reader = reader:sub(1, stop)
	end
	local seen = {}
	for tag in reader:gmatch("<img[^>]+>") do
		local link = tag:match('%ssrc%s*=%s*"([^"]+)"') or imageFromTag(tag)
		link = link and trim(link)
		if isPageImage(link) and not seen[link] then
			seen[link] = true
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
