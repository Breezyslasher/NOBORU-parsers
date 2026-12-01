-- Keyoapp, ported from keiyoushi lib-multisrc/keyoapp. Two generations of the theme exist:
-- CFG.Version 1 (Keyoapp: plain HTML pages) and 2 (KeyoappV2: ?_ajax= endpoints).

local function attr(tag, name)
	name = name:gsub("%-", "%%-")
	return tag and (tag:match("%s" .. name .. '%s*=%s*"([^"]*)"') or tag:match("%s" .. name .. "%s*=%s*'([^']*)'"))
end

local function hasClass(tag, cls)
	local class = attr(tag, "class") or ""
	return class:find("%f[%w%-_]" .. cls:gsub("%-", "%%-") .. "%f[^%w%-_]") ~= nil
end

local function isNovel(block)
	return block:find('data%-type="[Nn][Oo][Vv][Ee][Ll]"') or block:find(">%s*[Nn]ovel%s*</span>")
end

-- Covers are CSS backgrounds: style="background-image:url('...')".
local function backgroundImage(block)
	local link = block:match("background%-image:%s*url%(['\"]?([^'\")]+)")
	if link then
		link = stringify(link)
		-- Keyoapp resizes on request; ask for a small cover.
		link = link:find("%?") and link or (link .. "?w=480")
	end
	return link
end

local function decodeQuery(search)
	return ((search or ""):gsub("%+", " "):gsub(
		"%%%%?(%x%x)",
		function(h)
			return string.char(tonumber(h, 16))
		end
	))
end

---------------------------------------------------------------------------
-- Version 1
---------------------------------------------------------------------------

-- Cards: <div class="group ... overflow-hidden grid ..."> (or <button> on the search page)
-- holding <a href=".." title="Name"> and a background-image cover.
local function v1Cards(self, html, dt, limit, query)
	local seen, count = {}, 0
	local starts = {}
	for pos, tag in html:gmatch("()(<%w+[^>]-class%s*=%s*\"[^\"]*\"[^>]*>)") do
		if hasClass(tag, "group") then
			starts[#starts + 1] = pos
		end
	end
	for i, pos in ipairs(starts) do
		local block = html:sub(pos, (starts[i + 1] or #html + 1) - 1)
		local a = block:match("<a[^>]-href%s*=%s*[\"'][^\"']+[\"'][^>]*>")
		if a and not isNovel(block) then
			local link = absolute(self.Link, attr(a, "href"))
			local title = stripTags(attr(a, "title") or attr(block:match("^<[^>]+>"), "title") or block:match("<h%d[^>]*>(.-)</h%d>") or "")
			if title ~= "" and not seen[link] and (not query or title:lower():find(query, 1, true)) then
				seen[link] = true
				local image = coverLink(absolute(self.Link, backgroundImage(block) or imageFromTag(block:match("<img[^>]+>")) or ""))
				dt[#dt + 1] = CreateManga(title, link, image, self.ID, link)
				count = count + 1
				coroutine.yield(false)
				if limit and count >= limit then
					break
				end
			end
		end
	end
	return count
end

local function v1Popular(self, dt)
	local html = request(self.Link)
	-- The home page has several sections; the popular one follows its heading.
	local section
	for _, word in ipairs({"Popular", "Popularie", "Trending"}) do
		local pos = html:find(">%s*" .. word .. "%s*<")
		if pos then
			section = html:sub(pos)
			break
		end
	end
	dt.NoPages = true
	if section then
		v1Cards(self, section, dt, 24)
	end
end

local function v1Latest(self, dt)
	dt.NoPages = true
	v1Cards(self, request(self.Link .. "/latest/"), dt)
end

local function v1Search(self, search, dt)
	-- The site sends the whole series list and filters it in the browser.
	local html = request(self.Link .. "/series/?q=" .. search)
	local area = html:match('id="searched_series_page"(.*)') or html
	dt.NoPages = true
	local query = decodeQuery(search):lower():gsub("^%s+", ""):gsub("%s+$", "")
	v1Cards(self, area, dt, nil, query ~= "" and query or nil)
end

local function v1Chapters(self, manga)
	local html = request(manga.Link)
	local area = html:match('id="chapters"(.*)') or ""
	area = area:match("^(.-)<footer") or area
	local list, seen = {}, {}
	local starts = {}
	for pos in area:gmatch("()<a[^>]-href%s*=") do
		starts[#starts + 1] = pos
	end
	for i, pos in ipairs(starts) do
		local block = area:sub(pos, (starts[i + 1] or #area + 1) - 1)
		local link = absolute(self.Link, block:match("href%s*=%s*[\"']([^\"']+)[\"']") or "")
		local name = block:match('class="[^"]-%f[%w%-]text%-sm%f[^%w%-][^"]-"[^>]*>(.-)</%w+>')
		-- Skip upcoming chapters and paid ("Coin") chapters, as keiyoushi does by default.
		if name and not block:find("Upcoming") and not block:find('alt="[^"]-Coin') and not seen[link] then
			seen[link] = true
			list[#list + 1] = {Name = stripTags(name), Link = link, Pages = {}, Manga = manga}
		end
	end
	return list
end

local function v1Pages(self, html, dt)
	local area = html:match('id="pages"(.*)') or ""
	-- Pages are <img uid="..."> under a CDN host set in a script: realUrl = `https://HOST/...`.
	local host = html:match("realUrl%s*=%s*`[^`]-//([^/`]+)")
	if host then
		host = host:gsub("%${[^}]*}", "")
	end
	for tag in area:gmatch("<img[^>]+>") do
		local uid = attr(tag, "uid")
		if uid and uid ~= "" and host then
			dt[#dt + 1] = "https://" .. host .. "/uploads/" .. uid
		end
	end
	if #dt == 0 then
		-- Old layout: direct links to cdnN.keyoapp.com.
		for tag in area:gmatch("<img[^>]+>") do
			local link = imageFromTag(tag)
			if link and link:find("cdn%d*%.keyoapp%.com") then
				dt[#dt + 1] = absolute(self.Link, link)
			end
		end
	end
end

---------------------------------------------------------------------------
-- Version 2
---------------------------------------------------------------------------

local function v2List(self, page, query, sort, dt)
	local link = self.Link .. "/?_ajax=search"
	if query and query ~= "" then
		link = link .. "&q=" .. query
	end
	if sort then
		link = link .. "&sort=" .. sort
	end
	local data = jsonDecode(request(link .. "&offset=" .. ((page - 1) * 20), {Ajax = true})) or {}
	local html = data.html or ""
	local starts = {}
	for pos, tag in html:gmatch("()(<a[^>]+>)") do
		if hasClass(tag, "group") and attr(tag, "href") then
			starts[#starts + 1] = pos
		end
	end
	for i, pos in ipairs(starts) do
		local block = html:sub(pos, (starts[i + 1] or #html + 1) - 1)
		if not isNovel(block) then
			local link = absolute(self.Link, attr(block:match("^<a[^>]+>"), "href"))
			local title = stripTags(block:match("<h2[^>]*>(.-)</h2>") or "")
			local image = coverLink(absolute(self.Link, imageFromTag(block:match("<img[^>]+>")) or ""))
			dt[#dt + 1] = CreateManga(title, link, image, self.ID, link)
			coroutine.yield(false)
		end
	end
	dt.NoPages = not data.has_more
end

local function v2Latest(self, page, dt)
	local html = request(self.Link .. "/?_ajax=recent-chapters&page=" .. page)
	for _, block in ipairs(splitByClass(html, {"ru-card"})) do
		local a = block:match('class="[^"]-ru%-title[^"]-"[^>]*>%s*(<a[^>]+>.-</a>)')
		if a then
			local link = absolute(self.Link, attr(a:match("^<a[^>]+>"), "href"))
			local image = coverLink(absolute(self.Link, imageFromTag(block:match("<img[^>]-ru%-cover%-img[^>]*>") or block:match("<img[^>]+>")) or ""))
			dt[#dt + 1] = CreateManga(stripTags(a), link, image, self.ID, link)
			coroutine.yield(false)
		end
	end
	local nextButton = html:match('<button[^>]-aria%-label="Next recently updated page"[^>]*>')
	dt.NoPages = not nextButton or nextButton:find("disabled") ~= nil
end

local function v2Chapters(self, manga)
	local slug = manga.Link:gsub("^https?://[^/]+/", ""):gsub("/.*$", "")
	local data = jsonDecode(request(self.Link .. "/?_chapters_html=1&series_slug=" .. slug, {Ajax = true})) or {}
	local list = {}
	for tag in (data.rows_html or ""):gmatch("<a[^>]+>") do
		if hasClass(tag, "chapter-row") and attr(tag, "href") and attr(tag, "data-ch-locked") ~= "1" then
			local link = absolute(self.Link, stringify(attr(tag, "href")))
			list[#list + 1] = {Name = stringify(attr(tag, "data-ch-label") or ""), Link = link, Pages = {}, Manga = manga}
		end
	end
	return list
end

local function v2Pages(self, html, dt)
	local area = html:match('id="strip%-reader"(.*)') or ""
	for tag in area:gmatch("<img[^>]+>") do
		if hasClass(tag, "reader-page") then
			local link = attr(tag, "src")
			if isPageImage(link) then
				dt[#dt + 1] = absolute(self.Link, link)
			end
		end
	end
end

---------------------------------------------------------------------------

function Source:getPopularManga(page, dt)
	if CFG.Version == 2 then
		v2List(self, page, nil, "popular", dt)
	else
		v1Popular(self, dt)
	end
end

function Source:getLatestManga(page, dt)
	if CFG.Version == 2 then
		v2Latest(self, page, dt)
	else
		v1Latest(self, dt)
	end
end

function Source:searchManga(search, page, dt)
	if CFG.Version == 2 then
		v2List(self, page, search, nil, dt)
	else
		v1Search(self, search, dt)
	end
end

function Source:getChapters(manga, dt)
	local list = CFG.Version == 2 and v2Chapters(self, manga) or v1Chapters(self, manga)
	for _, c in ipairs(oldestFirst(list)) do
		dt[#dt + 1] = c
	end
end

function Source:prepareChapter(chapter, dt)
	local html = request(chapter.Link)
	if CFG.Version == 2 then
		v2Pages(self, html, dt)
	else
		v1Pages(self, html, dt)
	end
end

function Source:loadChapterPage(link, dt)
	if CFG.ConvertWebP then
		dt.Link = viewable(link)
	else
		dt.Link = {Link = link, Header1 = "Referer: " .. self.Link .. "/"}
	end
end
