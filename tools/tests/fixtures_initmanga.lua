-- Responses shaped like a real InitManga site, for tools/tests/test_offline.py.
local B = "https://init.test"
local JPEG = "\255\216\255\224fakejpeg"

local function b64(data)
	local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	return ((data:gsub(".", function(x)
		local r, b = "", x:byte()
		for i = 8, 1, -1 do
			r = r .. (b % 2 ^ i - b % 2 ^ (i - 1) > 0 and "1" or "0")
		end
		return r
	end) .. "0000"):gsub("%d%d%d?%d?%d?%d?", function(x)
		if #x < 6 then
			return ""
		end
		local c = 0
		for i = 1, 6 do
			c = c + (x:sub(i, i) == "1" and 2 ^ (6 - i) or 0)
		end
		return chars:sub(c + 1, c + 1)
	end) .. ({"", "==", "="})[#data % 3 + 1])
end

local list = [[
<div class="manga-item-grid uk-grid">
	<div class="manga-card">
		<a href="https://init.test/manga/iron-crown/"><img data-src="https://init.test/wp-content/uploads/crown.jpg" src="data:image/gif;base64,R0lG"></a>
		<h3 class="uk-h5"><a href="https://init.test/manga/iron-crown/">Iron &amp; Crown</a></h3>
	</div>
	<div class="manga-card">
		<a href="https://init.test/manga/small-sea/"><img data-original-src="https://init.test/wp-content/uploads/sea.png"></a>
		<h2><a href="https://init.test/manga/small-sea/">Small Sea</a></h2>
	</div>
</div>
<ul class="uk-pagination">
	<li class="uk-disabled"><a href="#"><span uk-pagination-previous></span></a></li>
	<li><a href="https://init.test/manga-ranking/page/2/"><span uk-pagination-next></span></a></li>
</ul>
]]

local search = [=[
[{"title":"Iron &amp; Crown","url":"https:\/\/init.test\/manga\/iron-crown\/","thumb":"https:\/\/init.test\/wp-content\/uploads\/crown.jpg","post_type":"manga"},
 {"title":"Crown sticker","url":"https:\/\/init.test\/sticker\/crown\/","thumb":null,"post_type":"sticker"}]
]=]

local series = [[
<html><body class="manga-template-default single single-manga postid-4521 logged-out">
<h1>Iron &amp; Crown</h1></body></html>
]]

local chapters1 = [[
{"items":[
 {"title":"","number":3,"slug":"bolum-3","created_at":"2026-10-03 10:00:00","lock_type":"coin","is_purchased":false},
 {"title":"The Duel","number":2,"slug":"bolum-2","created_at":"2026-10-02 10:00:00","lock_type":"none","is_purchased":false}
],"total_pages":2}
]]
local chapters2 = [[
{"items":[
 {"title":"Chapter 1 - Start","number":1.0,"slug":"/bolum-1/","created_at":"2026-10-01 10:00:00","lock_type":"none","is_purchased":false}
],"total_pages":2}
]]

local chapter = [[
<div id="chapter-content" class="uk-container">
<img src="https://cdn.init.test/crown/1/01.jpg">
<canvas data-enc="]] .. b64(("https://cdn.init.test/crown/1/02.jpg"):reverse()) .. [[" width="800"></canvas>
<img data-src="https://cdn.init.test/crown/1/03.jpg" src="data:image/svg+xml,x">
</div>
<div class="chapter-nav"><img src="https://init.test/arrow.png"></div>
]]

return {
	[B .. "/manga-ranking/"] = list,
	[B .. "/recently-updated/"] = list,
	[B .. "/wp-json/initlise/v1/search?term=iron+crown&page=1"] = search,
	[B .. "/manga/iron-crown/"] = series,
	[B .. "/wp-json/initmanga/v1/chapters?manga_id=4521&per_page=50&paged=1"] = chapters1,
	[B .. "/wp-json/initmanga/v1/chapters?manga_id=4521&per_page=50&paged=2"] = chapters2,
	[B .. "/manga/iron-crown/bolum-1/"] = chapter,
	["https://cdn.init.test/crown/1/01.jpg"] = JPEG,
	[B .. "/wp-content/uploads/crown.jpg"] = JPEG
}
