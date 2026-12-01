-- MangaCatalog (single-franchise sites such as readonepiece.com), ported from keiyoushi
-- lib-multisrc/mangacatalog. Each site has a fixed list of series, given by the generator in
-- CFG.SourceList as "Name@@/path|Name@@/path|...".

local function seriesList(self)
	local list = {}
	for entry in (CFG.SourceList or ""):gmatch("[^|]+") do
		local name, path = entry:match("^(.-)@@(.+)$")
		if name then
			list[#list + 1] = {Name = name, Link = absolute(self.Link, path)}
		end
	end
	table.sort(
		list,
		function(a, b)
			return a.Name < b.Name
		end
	)
	return list
end

local function addSeries(self, dt, filter)
	local seen = {}
	for _, s in ipairs(seriesList(self)) do
		if not seen[s.Link] and (not filter or filter(s)) then
			seen[s.Link] = true
			dt[#dt + 1] = CreateManga(s.Name, s.Link, "", self.ID, s.Link)
			coroutine.yield(false)
		end
	end
	dt.NoPages = true
end

function Source:getPopularManga(page, dt)
	addSeries(self, dt)
end

-- The sites have no "latest" listing; show the same list.
function Source:getLatestManga(page, dt)
	addSeries(self, dt)
end

function Source:searchManga(search, page, dt)
	-- `search` arrives URL-encoded ("one+piece"); decode it for matching.
	local query = (search or ""):gsub("%+", " "):gsub(
		"%%%%?(%x%x)",
		function(h)
			return string.char(tonumber(h, 16))
		end
	):lower()
	query = query:gsub("^%s+", ""):gsub("%s+$", "")
	local slugQuery = query:gsub(" ", "-")
	addSeries(
		self,
		dt,
		function(s)
			-- Romaji titles are only in the slugs.
			local slug = (s.Link:match("/manga/([^/]+)") or ""):lower()
			return s.Name:lower():find(query, 1, true) or slug:find(slugQuery, 1, true)
		end
	)
end

function Source:getChapters(manga, dt)
	local html = request(manga.Link)
	local list, seen = {}, {}
	local function add(link, name)
		link = absolute(self.Link, link)
		if link ~= "" and not seen[link] then
			seen[link] = true
			list[#list + 1] = {Name = name ~= "" and name or link:match("([^/]+)/?$"), Link = link, Pages = {}, Manga = manga}
		end
	end
	-- Usual layout: one grid row per chapter, the link in .col-span-4 and a subtitle in .text-xs.
	for _, block in ipairs(splitByClass(html, {"col-span-4"})) do
		local href, inner = block:match("<a[^>]-href%s*=%s*[\"']([^\"']+)[\"'][^>]*>(.-)</a>")
		if href then
			local name = stripTags(inner)
			for tag, text in block:gmatch("<(%w+)[^>]-class=\"[^\"]-%f[%w%-]text%-xs%f[^%w%-][^\"]-\"[^>]*>(.-)</%1>") do
				if tag ~= "a" and stripTags(text) ~= "" then
					name = name .. " - " .. stripTags(text)
					break
				end
			end
			add(href, name)
		end
	end
	-- Older layout: a table with one <tr> per chapter.
	if #list == 0 then
		local body = html:match("<tbody(.-)</tbody>") or ""
		for row in body:gmatch("<tr.-</tr>") do
			local href = row:match("<a[^>]-href%s*=%s*[\"']([^\"']+)[\"']")
			if href then
				add(href, stripTags(row:match("<td[^>]*>(.-)</td>") or ""))
			end
		end
	end
	-- Last resort (e.g. towerofgod): any link to a chapter page, named after its number.
	if #list == 0 then
		for href, inner in html:gmatch("<a[^>]-href%s*=%s*[\"']([^\"']-chapter%-[^\"']+)[\"'][^>]*>(.-)</a>") do
			local number = href:match("chapter%-(%d+[%.%-]?%d*)")
			add(href, number and ("Chapter " .. number:gsub("%-", ".")) or stripTags(inner))
		end
	end
	for _, c in ipairs(oldestFirst(list)) do
		dt[#dt + 1] = c
	end
end

function Source:prepareChapter(chapter, dt)
	local html = request(chapter.Link):gsub("<noscript>.-</noscript>", "")
	local seen = {}
	for tag in html:gmatch("<img[^>]+>") do
		local class = tag:match('class%s*=%s*"([^"]*)"') or ""
		if class:find("%f[%w%-_]js%-page%f[^%w%-_]") or class:find("pages__img") then
			-- First page in src, the lazy-loaded rest in data-src.
			local link = imageFromTag(tag)
			if isPageImage(link) and not seen[link] then
				seen[link] = true
				dt[#dt + 1] = absolute(self.Link, link)
			end
		end
	end
	-- Some sites (e.g. towerofgod) host pages on Blogger instead.
	if #dt == 0 then
		for tag in html:gmatch("<img[^>]+>") do
			local link = imageFromTag(tag)
			if link and (link:find("blogger%.googleusercontent%.com") or link:find("bp%.blogspot%.com")) and not seen[link] then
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
