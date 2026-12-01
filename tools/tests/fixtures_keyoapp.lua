-- Pages shaped like real Keyoapp sites (v1 at keyo1.test, v2 at keyo2.test), for tools/tests/test_offline.py.
local JPEG = "\255\216\255\224fakejpeg"
local A = "https://keyo1.test"
local B = "https://keyo2.test"

-- Version 1 ------------------------------------------------------------------

local card = [[
<div class="group relative overflow-hidden grid grid-rows-[1fr_auto] rounded-lg" data-type="%s" data-status="ongoing" tags='["Action"]'>
	<a href="https://keyo1.test/series/%s/" title="%s" class="absolute inset-0 z-10"></a>
	<div class="w-full h-full bg-cover group-hover:scale-105" style="background-image:url('https://cdn.keyo1.test/uploads/%s.jpg')"></div>
	<div class="p-2"><span class="text-sm">%s</span></div>
</div>
]]

local home = [[
<main><div class="flex"><h2 class="text-xl font-bold">Featured</h2></div>
<div class="grid">]] .. card:format("manhwa", "featured-one", "Featured One", "featured", "Featured One") .. [[</div>
<div class="flex items-center"><h2 class="font-bold">Popular</h2></div>
<div class="grid grid-cols-2">]]
	.. card:format("manhwa", "iron-blade", "Iron Blade", "iron", "Iron Blade")
	.. card:format("novel", "word-river", "Word River", "word", "Word River")
	.. card:format("manga", "cold-star", "Cold Star", "cold", "Cold Star") .. [[
</div></main>
]]

local search = [[
<div id="searched_series_page" class="grid">
<button class="group relative overflow-hidden grid" title="Iron Blade" data-type="manhwa" tags='["Action"]'>
	<a href="https://keyo1.test/series/iron-blade/" title="Iron Blade"></a>
	<div style="background-image:url(https://cdn.keyo1.test/uploads/iron.jpg)"></div>
</button>
<button class="group relative overflow-hidden grid" title="Cold Star" data-type="manga">
	<a href="https://keyo1.test/series/cold-star/" title="Cold Star"></a>
</button>
</div>
]]

local series1 = [[
<div class="grid"><h1>Iron Blade</h1></div>
<div id="chapters" class="flex flex-col gap-2">
	<a href="https://keyo1.test/chapter/ib-4/" class="flex"><div><span class="text-sm truncate">Chapter 4</span><span class="text-sm"><span>Upcoming</span></span></div></a>
	<a href="https://keyo1.test/chapter/ib-3/" class="flex"><div><span class="text-sm truncate">Chapter 3</span><img alt="Coin icon" src="/coin.svg"></div></a>
	<a href="https://keyo1.test/chapter/ib-2/" class="flex"><div><span class="text-sm truncate">Chapter 2</span><span class="text-xs">2 days ago</span></div></a>
	<div class="flex"><a href="https://keyo1.test/chapter/ib-1/"><span class="text-sm truncate">Chapter 1</span></a><span class="text-xs">Jan 3, 2026</span></div>
</div>
<footer><a href="https://keyo1.test/discord">Discord</a></footer>
]]

local chapter1 = [[
<script>let realUrl = `https://cdn${num}.keyo1.test/uploads/${uid}`;</script>
<div id="pages" class="flex flex-col">
	<img uid="ab/01.jpg" class="w-full" loading="lazy" src="">
	<img uid="ab/02.jpg" class="w-full" loading="lazy" src="">
</div>
]]

-- Version 2 ------------------------------------------------------------------

local v2Search = [[{"html":"<a href=\"https:\/\/keyo2.test\/night-road\" class=\"group block\"><img data-src=\"https:\/\/keyo2.test\/covers\/night.jpg\" src=\"data:image\/gif;base64,R0\"><h2 class=\"text-sm\">Night Road<\/h2><\/a><a href=\"\/paper-moon\" class=\"group block\" data-type=\"novel\"><h2>Paper Moon<\/h2><\/a><a href=\"\/sky-hook\" class=\"group block\"><img data-src=\"\/covers\/sky.jpg\"><h2>Sky Hook<\/h2><\/a>","has_more":false}]]

local v2Recent = [[
<div class="grid">
<article class="ru-card"><img class="ru-cover-img" data-src="https://keyo2.test/covers/night.jpg"><h2 class="ru-title"><a href="https://keyo2.test/night-road">Night Road</a></h2></article>
</div>
<button aria-label="Next recently updated page" disabled>Next</button>
]]

local v2Chapters = [[{"rows_html":"<a class=\"chapter-row flex\" href=\"https:\/\/keyo2.test\/night-road\/chapter-3\" data-ch-label=\"Chapter 3\" data-ch-locked=\"1\"><\/a><a class=\"chapter-row flex\" href=\"https:\/\/keyo2.test\/night-road\/chapter-2\" data-ch-label=\"Chapter 2\" data-ch-locked=\"0\"><span class=\"ch-date-row\"><span>2 days ago<\/span><\/span><\/a><a class=\"chapter-row flex\" href=\"\/night-road\/chapter-1\" data-ch-label=\"Chapter 1 &amp; Prologue\" data-ch-locked=\"0\"><\/a>"}]]

local v2Chapter = [[
<div id="strip-reader" class="mx-auto">
	<img class="reader-page w-full" src="https://cdn.keyo2.test/night/1/01.jpg" alt="Page 1">
	<img class="reader-page w-full" src="https://cdn.keyo2.test/night/1/02.jpg" alt="Page 2">
</div>
]]

return {
	[A] = home,
	[A .. "/latest/"] = home,
	[A .. "/series/?q=iron+blade"] = search,
	[A .. "/series/iron-blade/"] = series1,
	[A .. "/chapter/ib-1/"] = chapter1,
	["https://cdn.keyo1.test/uploads/ab/01.jpg"] = JPEG,
	["https://cdn.keyo1.test/uploads/iron.jpg?w=480"] = JPEG,

	[B .. "/?_ajax=search&sort=popular&offset=0"] = v2Search,
	[B .. "/?_ajax=search&q=night+road&offset=0"] = v2Search,
	[B .. "/?_ajax=recent-chapters&page=1"] = v2Recent,
	[B .. "/?_chapters_html=1&series_slug=night-road"] = v2Chapters,
	[B .. "/night-road/chapter-1"] = v2Chapter,
	["https://cdn.keyo2.test/night/1/01.jpg"] = JPEG,
	[B .. "/covers/night.jpg"] = JPEG
}
