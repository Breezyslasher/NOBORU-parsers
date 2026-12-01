-- MangaThemesia (WordPress "MangaReader" theme), ported from keiyoushi lib-multisrc/mangathemesia.

local LIST_CLASSES = {"bsx", "imgu"}

local function parseList(self, html, dt)
	local seen, count = {}, 0
	for _, block in ipairs(splitByClass(html, LIST_CLASSES)) do
		local tag = block:match("<a[^>]-href%s*=%s*[\"'][^\"']+[\"'][^>]*>")
		if tag then
			local link = absolute(self.Link, tag:match("href%s*=%s*[\"']([^\"']+)[\"']"))
			local title = tag:match('title%s*=%s*"([^"]*)"') or block:match('class="tt"[^>]*>(.-)</div>') or block:match('<img[^>]-alt%s*=%s*"([^"]+)"') or ""
			title = stripTags(title)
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
	return html:find('class="[^"]-%f[%w]next%f[^%w][^"]-"') or html:find('class="hpage".-class="r"')
end

local function listPage(self, page, query, order, dt)
	local link = self.Link .. CFG.MangaUrlDirectory .. "/?page=" .. page
	if query and query ~= "" then
		link = link .. "&title=" .. query
	end
	if order then
		link = link .. "&order=" .. order
	end
	local html = request(link)
	local count = parseList(self, html, dt)
	dt.NoPages = count == 0 or not hasNextPage(html)
end

function Source:getPopularManga(page, dt)
	listPage(self, page, nil, "popular", dt)
end

function Source:getLatestManga(page, dt)
	listPage(self, page, nil, "update", dt)
end

function Source:searchManga(search, page, dt)
	listPage(self, page, search, nil, dt)
end

function Source:getChapters(manga, dt)
	local html = request(manga.Link)
	local area = html:match('id="chapterlist"(.*)') or html:match('class="[^"]-%f[%w]bxcl%f[^%w].-(.*)') or html:match('class="[^"]-%f[%w]cl%f[^%w].-(.*)') or ""
	-- Stop at the end of the chapter list so links from other sections aren't picked up.
	area = area:match("^(.-</ul>)") or area
	local list, seen = {}, {}
	for li in area:gmatch("<li.-</li>") do
		local tag, inner = li:match("(<a[^>]-href%s*=%s*[\"'][^\"']+[\"'][^>]*>)(.-)</a>")
		if tag then
			local link = absolute(self.Link, tag:match("href%s*=%s*[\"']([^\"']+)[\"']"))
			local name = li:match('class="chapternum"[^>]*>(.-)</span>') or li:match('class="lch"[^>]*>.-<a[^>]*>(.-)</a>') or inner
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

local function imagesFromScript(text)
	local list = text:match("[\"']?images[\"']?%s*[:=]%s*(%b[])") or text:match("[\"']?imageUrls[\"']?%s*[:=]%s*(%b[])")
	local result = {}
	if list then
		for link in list:gmatch('"(.-)"') do
			result[#result + 1] = link:gsub("\\/", "/")
		end
	end
	return result
end

function Source:prepareChapter(chapter, dt)
	local html = request(chapter.Link)
	local reader = html:match('id="readerarea"(.*)') or ""
	-- Stop before the chapter navigation and comments that follow the reader.
	local stop = reader:find('class="[^"]-chnav') or reader:find('id="comments"') or reader:find('class="[^"]-bixbox')
	if stop then
		reader = reader:sub(1, stop)
	end
	-- Pages sometimes appear twice (inside and outside <noscript>).
	reader = reader:gsub("<noscript>.-</noscript>", "")
	local seen = {}
	for tag in reader:gmatch("<img[^>]+>") do
		local link = imageFromTag(tag)
		if isPageImage(link) and not seen[link] then
			seen[link] = true
			dt[#dt + 1] = absolute(self.Link, link)
		end
	end
	if #dt > 0 then
		return
	end
	-- Pages loaded by ts_reader.run({...}), either inline or in a base64 data: script.
	local script = html
	local encoded = html:match('src="data:text/javascript;base64,(dHNfcmVhZGVyLnJ1bih7[^"]*)"')
	if encoded then
		script = base64decode(encoded)
	end
	for _, link in ipairs(imagesFromScript(script)) do
		dt[#dt + 1] = absolute(self.Link, link)
	end
end

function Source:loadChapterPage(link, dt)
	if CFG.ConvertWebP then
		dt.Link = viewable(link)
	else
		dt.Link = {Link = link, Header1 = "Referer: " .. self.Link .. "/"}
	end
end
