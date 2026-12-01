-- Pages shaped like a real Yiimanga site, for tools/tests/test_offline.py.
local B = "https://yii.test"
local JPEG = "\255\216\255\224fakejpeg"

local latest = [[
<div class="latest-list">
	<div class="latest-item">
		<div class="latest-left"><a href="https://yii.test/manhwa/night-garden/"><img src="https://yii.test/uploads/night.jpg" alt="Night Garden"></a></div>
		<div class="latest-right">
			<a href="https://yii.test/manhwa/night-garden/"><h3>Night Garden &amp; Co</h3></a>
			<a href="https://yii.test/manhwa/night-garden/chapter-2/" class="chapter">Chapter 2</a>
		</div>
	</div>
	<div class="latest-item">
		<div class="latest-left"><a href="https://yii.test/manhwa/blue-hour/"><img src="https://yii.test/uploads/blue.png"></a></div>
		<div class="latest-right"><a href="https://yii.test/manhwa/blue-hour/"><h4>Blue Hour</h4></a></div>
	</div>
</div>
<ul id="pagination"><li class="active"><a>1</a></li><li class="next"><a href="https://yii.test/page/2/">Next</a></li></ul>
]]

local popular = [[
<div class="list">
	<div class="list-item">
		<div class="item-img"><a href="https://yii.test/manhwa/night-garden/"><img src="https://yii.test/uploads/night.jpg"></a></div>
		<div class="item-title"><a href="https://yii.test/manhwa/night-garden/">Night Garden &amp; Co</a></div>
	</div>
	<div class="list-item">
		<div class="item-img"><img src="https://yii.test/uploads/blue.png"></div>
		<div class="item-title"><a href="https://yii.test/manhwa/blue-hour/">Blue Hour</a></div>
	</div>
</div>
<ul id="pagination"><li class="next disabled"></li></ul>
]]

local series = [[
<h1 class="main-info-title">Night Garden &amp; Co</h1>
<ul class="chapter-list">
	<li><a href="https://yii.test/manhwa/night-garden/chapter-2/"><span class="chapter-name">Chapter 2</span><span class="chapter-time">06 Oct 2026</span></a></li>
	<li><a href="https://yii.test/manhwa/night-garden/chapter-1/"><span class="chapter-name">Chapter 1</span><span class="chapter-time">01 Oct 2026</span></a></li>
</ul>
<ul class="related"><li><a href="https://yii.test/manhwa/other/">Other</a></li></ul>
]]

local chapter = [[
<div class="reading-content">
	<img src="https://cdn.yii.test/night/1/01.jpg" alt="page 1">
	<img src=" https://cdn.yii.test/night/1/02.jpg " alt="page 2">
</div>
<footer><img src="https://yii.test/logo.png"></footer>
]]

return {
	[B .. "/page/1/"] = latest,
	[B .. "/manga-lists/page/1/?order=views"] = popular,
	[B .. "/search/?q=night+garden&page=1"] = latest,
	[B .. "/manhwa/night-garden/"] = series,
	[B .. "/manhwa/night-garden/chapter-1/"] = chapter,
	["https://cdn.yii.test/night/1/01.jpg"] = JPEG,
	[B .. "/uploads/night.jpg"] = JPEG
}
