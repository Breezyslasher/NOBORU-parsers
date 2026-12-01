-- Pages shaped like a real MangaCatalog site (readonepiece.com style), for tools/tests/test_offline.py.
local B = "https://catalog.test"
local JPEG = "\255\216\255\224fakejpeg"

local series = [[
<div class="container"><h1>One Piece</h1></div>
<div class="flex"><img src="https://catalog.test/cover.jpg"></div>
<div class="w-full">
	<div class="bg-bg-secondary p-3 rounded">
		<div class="grid grid-cols-5 gap-2 items-center">
			<div class="col-span-4"><a href="https://catalog.test/chapter/one-piece-chapter-1101/" class="text-lg">One Piece, Chapter 1101</a><div class="text-xs text-text-muted">Bonney&#039;s Wish</div></div>
			<a href="https://catalog.test/chapter/one-piece-chapter-1101/" class="text-xs">Read</a>
		</div>
	</div>
	<div class="bg-bg-secondary p-3 rounded">
		<div class="grid grid-cols-5 gap-2 items-center">
			<div class="col-span-4"><a href="https://catalog.test/chapter/one-piece-chapter-1100/">One Piece, Chapter 1100</a></div>
		</div>
	</div>
</div>
]]

local chapter = [[
<div class="flex flex-col items-center">
	<img class="js-page w-full" src="https://cdn.catalog.test/op/1100/01.jpg" alt="page 1">
	<img class="js-page w-full lazy" data-src="https://cdn.catalog.test/op/1100/02.jpg" src="data:image/gif;base64,R0">
	<noscript><img class="js-page" src="https://cdn.catalog.test/op/1100/02.jpg"></noscript>
</div>
]]

-- Single-series site (towerofgod style): bare chapter links, Blogger-hosted pages.
local tog = [[
<div class="chapters"><a href="https://tog.test/manga/tower-of-god-chapter-2/">Read now</a><a href="https://tog.test/manga/tower-of-god-chapter-1/">Read now</a></div>
]]
local togChapter = [[
<div class="entry"><img src="https://tog.test/logo.png"><img src="https://blogger.googleusercontent.com/img/b/x/s1600/tog1-01.jpg"></div>
]]

return {
	["https://tog.test/"] = tog,
	["https://tog.test/manga/tower-of-god-chapter-1/"] = togChapter,
	["https://blogger.googleusercontent.com/img/b/x/s1600/tog1-01.jpg"] = JPEG,
	[B .. "/manga/one-piece/"] = series,
	[B .. "/chapter/one-piece-chapter-1100/"] = chapter,
	["https://cdn.catalog.test/op/1100/01.jpg"] = JPEG
}
