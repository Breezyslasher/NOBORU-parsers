-- Responses shaped like a real ZeistManga (Blogger) site, for tools/tests/test_offline.py.
local B = "https://zeist.test"
local JPEG = "\255\216\255\224fakejpeg"

local function encode(s)
	return (s:gsub("[^%w%-%._~]", function(c)
		return string.format("%%%02X", c:byte())
	end))
end

local q = '{label:"Series" label:"Manga" label:"Manhwa" label:"Manhua" label:"Doujinshi" label:"Web Novel (JP)" label:"Web Novel (KR)" label:"Web Novel (CN)"} -label:"Anime" -label:"Novel" -label:"Novela" -label:"Chapter"'
local listUrl = B .. "/feeds/posts/default?alt=json&orderby=published&max-results=21&start-index=1&q="

local list = [[
{"version":"1.0","encoding":"UTF-8","feed":{"openSearch$totalResults":{"$t":"2"},"entry":[
 {"title":{"type":"text","$t":"Moon & Sun"},"category":[{"term":"Series"}],
  "link":[{"rel":"replies","href":"x"},{"rel":"alternate","type":"text/html","href":"https://zeist.test/2024/01/moon-sun.html"}],
  "media$thumbnail":{"url":"https://blogger.googleusercontent.com/img/b/R29v/AVvX/s72-c/cover.jpg","height":"72","width":"72"}},
 {"title":{"type":"text","$t":"Café Days"},"category":[{"term":"Manga"}],
  "link":[{"rel":"alternate","href":"https://zeist.test/2024/02/cafe.html"}],
  "content":{"$t":"<img src=\"https://zeist.test/cafe.webp\">"}}
]}}
]]

local series = [[
<html><body><div class="grid gtc-235fr"><h1>Moon &amp; Sun</h1></div>
<div id="clwd"><script>clwd.run('Moon Sun');</script></div></body></html>
]]

local chapters = [[
{"feed":{"openSearch$totalResults":{"$t":"3"},"entry":[
 {"title":{"$t":"Chapter 2"},"category":[{"term":"Chapter"},{"term":"Moon Sun"}],"link":[{"rel":"alternate","href":"https://zeist.test/2024/03/moon-sun-2.html"}]},
 {"title":{"$t":"Moon Sun info post"},"category":[{"term":"Moon Sun"}],"link":[{"rel":"alternate","href":"https://zeist.test/2024/03/info.html"}]},
 {"title":{"$t":"Chapter 1"},"category":[{"term":"Chapter"},{"term":"Moon Sun"}],"link":[{"rel":"alternate","href":"https://zeist.test/2024/03/moon-sun-1.html"}]}
]}}
]]

local chapter = [[
<div class="post-body entry-content"><div class="check-box">
<div class="separator" style="clear: both;"><a href="https://blogger.googleusercontent.com/img/b/R29v/AVvX/s1600/01.jpg"><img border="0" data-original-height="1600" src="https://blogger.googleusercontent.com/img/b/R29v/AVvX/s1600/01.jpg" /></a></div>
<div class="separator" style="clear: both;"><img src="https://blogger.googleusercontent.com/img/b/R29v/AVvX/s1600/02.jpg" /></div>
</div></div>
<div class="post-footer"><img src="https://zeist.test/ad.jpg" /></div>
]]

local function wsrv(link)
	return "https://wsrv.nl/?url=" .. encode(link) .. "&output=jpg"
end

return {
	[listUrl .. encode(q)] = list,
	[listUrl .. encode(q .. " ") .. "moon+sun"] = list,
	["https://zeist.test/2024/01/moon-sun.html"] = series,
	[B .. "/feeds/posts/default/-/Chapter/Moon%20Sun?alt=json&start-index=1&max-results=150"] = chapters,
	["https://zeist.test/2024/03/moon-sun-1.html"] = chapter,
	["https://blogger.googleusercontent.com/img/b/R29v/AVvX/s1600/01.jpg"] = JPEG,
	["https://blogger.googleusercontent.com/img/b/R29v/AVvX/w600/cover.jpg"] = JPEG,
	[wsrv("https://blogger.googleusercontent.com/img/b/R29v/AVvX/s1600/01.jpg")] = JPEG
}
