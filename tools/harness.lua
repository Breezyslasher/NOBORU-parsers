-- Runs a NOBORU parser outside the PS Vita and checks it end to end.
-- It imitates the parts of NOBORU's runtime that parsers use (Parser:new, CreateManga,
-- Threads.insertTask, u8c, ...) and does the HTTP requests with curl.
--
-- Usage: lua harness.lua <parser.lua> [search text]
-- Prints one JSON line: {"ok":..., "popular":N, "chapters":N, "pages":N, "image":"jpeg", "error":...}
--
-- Set HARNESS_FIXTURES=<file.lua> to answer requests from a table {[url] = html} instead
-- of the network (used by the offline tests).

local USERAGENT = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/58.0.3029.110 Safari/537.36"
GET_METHOD, POST_METHOD = 0, 1
XWWW, JSON = 0, 1
HTML_entities = {amp = 38, lt = 60, gt = 62, quot = 34, apos = 39, nbsp = 160, hellip = 8230, ndash = 8211, mdash = 8212, rsquo = 8217, lsquo = 8216, rdquo = 8221, ldquo = 8220}
LAUNCHED = true

function u8c(code)
	code = math.floor(code)
	if code < 0x80 then
		return string.char(code)
	elseif code < 0x800 then
		return string.char(0xC0 + math.floor(code / 0x40), 0x80 + code % 0x40)
	elseif code < 0x10000 then
		return string.char(0xE0 + math.floor(code / 0x1000), 0x80 + math.floor(code / 0x40) % 0x40, 0x80 + code % 0x40)
	end
	return string.char(0xF0 + math.floor(code / 0x40000), 0x80 + math.floor(code / 0x1000) % 0x40, 0x80 + math.floor(code / 0x40) % 0x40, 0x80 + code % 0x40)
end

Console = {write = function(msg) io.stderr:write("[console] " .. tostring(msg) .. "\n") end}

Parser = {}
local created
function Parser:new(Name, Link, Lang, ID, Version)
	local p = {Name = Name, Link = Link, Lang = Lang, ID = ID, Version = Version or 0, Disabled = false}
	setmetatable(p, self)
	self.__index = self
	created = p
	return p
end

function CreateManga(Name, Link, ImageLink, ParserID, RawLink, BrowserLink)
	if Name and Link and ImageLink and ParserID then
		return {Name = Name, Link = Link, ImageLink = ImageLink, ParserID = ParserID, RawLink = RawLink or "", BrowserLink = BrowserLink, Data = {}}
	end
	return nil
end

local function shellQuote(s)
	return "'" .. tostring(s):gsub("'", "'\\''") .. "'"
end

local fixtures = os.getenv("HARNESS_FIXTURES") and dofile(os.getenv("HARNESS_FIXTURES"))
local requestLog = {}
local lastStatus = {}

-- NOBORU doubles lone % signs before handing the link to its C networking code (which
-- treats it as a format string); undo that the same way the Vita does.
local function noboruLink(link)
	link = link:match("^(.-)%s*$") or ""
	link = link:gsub("([^%%])%%([^%%])", "%1%%%%%2"):gsub(" ", "%%%%20"):gsub("([^%%])%%$", "%1%%%%"):gsub("^%%([^%%])", "%%%%%1")
	return (link:gsub("%%%%", "%%"))
end

local function fetch(task, binary)
	local t = type(task.Link) == "table" and task.Link or task
	local link = noboruLink(t.Link or task.Link)
	local method = (t.HttpMethod or task.HttpMethod) == POST_METHOD and "POST" or "GET"
	local post = t.PostData or task.PostData
	requestLog[#requestLog + 1] = method .. " " .. link .. (post and post ~= "" and (" [" .. post .. "]") or "")
	if fixtures then
		local key = method == "POST" and (link .. " POST " .. (post or "")) or link
		return fixtures[key] or fixtures[link] or ""
	end
	local args = {"curl", "-sL", "--compressed", "-m", "40", "-A", shellQuote(USERAGENT)}
	for i = 1, 4 do
		local h = t["Header" .. i] or task["Header" .. i]
		if h and h ~= "" then
			args[#args + 1] = "-H " .. shellQuote(h)
		end
	end
	if t.Cookie and t.Cookie ~= "" then
		args[#args + 1] = "-b " .. shellQuote(t.Cookie)
	end
	if method == "POST" then
		local ct = (t.ContentType or task.ContentType) == JSON and "application/json" or "application/x-www-form-urlencoded"
		args[#args + 1] = "-X POST -H " .. shellQuote("Content-Type: " .. ct) .. " --data-binary " .. shellQuote(post or "")
	end
	if binary then
		args[#args + 1] = "-r 0-63"
	end
	local headerFile = os.tmpname()
	args[#args + 1] = "-D " .. shellQuote(headerFile)
	args[#args + 1] = shellQuote(link)
	local h = io.popen(table.concat(args, " ") .. " 2>/dev/null", "r")
	local body = h:read("*a") or ""
	h:close()
	-- Keep the final response's status and type (after redirects) for the diagnostics.
	local hf = io.open(headerFile, "r")
	local headers = hf and hf:read("*a") or ""
	if hf then
		hf:close()
	end
	os.remove(headerFile)
	local code, ctype
	for line in headers:gmatch("[^\r\n]+") do
		code = line:match("^HTTP/%S+%s+(%d+)") or code
		ctype = line:lower():match("^content%-type:%s*([^;%s]+)") or ctype
	end
	lastStatus = {link = link, code = code or "none", ctype = ctype or "none"}
	if body:find("Just a moment...", 1, true) or body:find("cf_chl_opt", 1, true) then
		lastStatus.cloudflare = true
	end
	requestLog[#requestLog] = requestLog[#requestLog] .. " -> " .. lastStatus.code .. " " .. lastStatus.ctype
	local saveDir = os.getenv("HARNESS_SAVE_DIR")
	if saveDir then
		local name = string.format("%s/%02d.txt", saveDir, #requestLog)
		local out = io.open(name, "wb")
		if out then
			out:write(requestLog[#requestLog], "\n\n", binary and ("<" .. #body .. " bytes>") or body)
			out:close()
		end
	end
	return body
end

Threads = {
	insertTask = function(key, task)
		task.Table[task.Index] = fetch(task)
		return true
	end,
	check = function()
		return false
	end
}
Threads.addTask = Threads.insertTask

-- Runs a parser method like NOBORU does: inside a coroutine, resumed until it ends.
local function run(fn, ...)
	local co = coroutine.create(fn)
	local ok, err = coroutine.resume(co, ...)
	while ok and coroutine.status(co) ~= "dead" do
		ok, err = coroutine.resume(co)
	end
	if not ok then
		error(err, 0)
	end
end

local function jsonString(s)
	return '"' .. tostring(s):gsub('[%c"\\]', function(c)
		return string.format("\\u%04x", c:byte())
	end) .. '"'
end

local function imageFormat(data)
	if data:sub(1, 3) == "\255\216\255" then
		return "jpeg"
	elseif data:sub(1, 8) == "\137PNG\r\n\26\n" then
		return "png"
	elseif data:sub(1, 4) == "GIF8" then
		return "gif"
	elseif data:sub(1, 4) == "RIFF" and data:sub(9, 12) == "WEBP" then
		return "webp"
	elseif data:sub(1, 2) == "BM" then
		return "bmp"
	elseif data:find("^%s*<") then
		return "html"
	end
	return data == "" and "empty" or "unknown"
end

local result = {popular = 0, chapters = 0, pages = 0}
local function finish(err)
	result.ok = err == nil and result.pages > 0 and (result.image == "jpeg" or result.image == "png" or result.image == "gif" or result.image == "bmp")
	if not result.ok and lastStatus.code then
		-- What the last request (the one that failed) got back.
		result.http = lastStatus.code .. " " .. lastStatus.ctype .. " " .. (lastStatus.link or "")
		result.cloudflare = lastStatus.cloudflare
	end
	if err then
		result.error = err
	elseif result.image == "webp" then
		result.error = "pages are WebP, which NOBORU can't show"
	end
	local parts = {}
	for _, k in ipairs({"ok", "popular", "latest", "search", "chapters", "pages", "image", "cover", "title", "manga", "newestChapter", "chapter", "page", "http", "cloudflare", "error"}) do
		local v = result[k]
		if v ~= nil then
			parts[#parts + 1] = jsonString(k) .. ":" .. ((type(v) == "string") and jsonString(v) or tostring(v))
		end
	end
	print("{" .. table.concat(parts, ",") .. "}")
	if os.getenv("HARNESS_VERBOSE") or os.getenv("HARNESS_SAVE_DIR") then
		io.stderr:write(table.concat(requestLog, "\n") .. "\n")
	end
	os.exit(0)
end

local ok, err = pcall(function()
	dofile(arg[1])
	local parser = assert(created, "file didn't call Parser:new")

	local list = {}
	run(function() parser:getPopularManga(1, list) end)
	result.popular = #list
	if #list == 0 then
		local latest = {}
		run(function() parser:getLatestManga(1, latest) end)
		result.latest = #latest
		list = latest
	end
	if #list == 0 then
		return finish("no manga in popular or latest lists")
	end

	if arg[2] then
		local found = {}
		run(function() parser:searchManga(arg[2], 1, found) end)
		result.search = #found
	end

	-- Try a few titles: some entries are novels or empty.
	for i = 1, math.min(#list, 3) do
		local manga = list[i]
		result.manga = manga.Link
		result.title = manga.Name
		if manga.ImageLink ~= "" then
			result.cover = imageFormat(fetch({Link = {Link = manga.ImageLink, Header1 = "Referer: " .. parser.Link .. "/"}}, true))
		end
		local chapters = {}
		run(function() parser:getChapters(manga, chapters) end)
		result.chapters = #chapters
		if #chapters > 0 then
			-- The oldest chapter: newest ones are often paywalled on scanlation sites.
			local chapter = chapters[1]
			result.newestChapter = chapters[#chapters].Name
			result.chapter = chapter.Name .. " " .. chapter.Link
			local pages = {}
			run(function() parser:prepareChapter(chapter, pages) end)
			result.pages = #pages
			if #pages > 0 then
				-- A site's first image is sometimes just missing, so try the next two as well.
				for p = 1, math.min(#pages, 3) do
					local dest = {}
					run(function() parser:loadChapterPage(pages[p], dest) end)
					result.page = type(dest.Link) == "table" and dest.Link.Link or dest.Link
					result.image = imageFormat(fetch({Link = dest.Link}, true))
					if result.image ~= "html" and result.image ~= "empty" and result.image ~= "unknown" then
						break
					end
				end
				return
			end
		end
	end
end)
finish(not ok and tostring(err) or (result.chapters == 0 and "no chapters found") or (result.pages == 0 and "no pages found") or nil)
