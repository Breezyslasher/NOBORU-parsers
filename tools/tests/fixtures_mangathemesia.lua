-- Pages shaped like a real MangaThemesia site, for tools/tests/test_offline.py.
local B = "https://themesia.test"
local JPEG = "\255\216\255\224fakejpeg"

local list = [[
<div class="listupd">
	<div class="bs"><div class="bsx">
		<a href="https://themesia.test/manga/tower-climber/" title="Tower Climber">
			<div class="limit"><div class="ply"></div><img src="https://themesia.test/wp-content/uploads/tower.jpg" class="ts-post-image wp-post-image" title="Tower Climber" alt="Tower Climber" /></div>
			<div class="bigor"><div class="tt">Tower Climber</div><div class="adds"><div class="epxs">Chapter 3</div></div></div>
		</a>
	</div></div>
	<div class="bs"><div class="bsx">
		<a href="https://themesia.test/manga/night-shift/" title="Night &#8217;Shift">
			<div class="limit"><img data-lazy-src="https://themesia.test/wp-content/uploads/night.png" src="data:image/svg+xml,x" /></div>
		</a>
	</div></div>
</div>
<div class="hpage"><a class="r" href="?page=2&order=popular">Next <i class="fas fa-angle-right"></i></a></div>
]]

local series = [[
<div class="bigcontent"><h1 class="entry-title">Tower Climber</h1></div>
<div class="bixbox bxcl epcheck">
<div class="eplister" id="chapterlist"><ul class="clstyle">
	<li data-num="3"><div class="chbox"><div class="eph-num">
		<a href="https://themesia.test/tower-climber-chapter-3/"><span class="chapternum">Chapter 3</span><span class="chapterdate">June 3, 2026</span></a>
	</div></div></li>
	<li data-num="2"><div class="chbox"><div class="eph-num">
		<a href="https://themesia.test/tower-climber-chapter-2/"><span class="chapternum">Chapter 2</span><span class="chapterdate">June 2, 2026</span></a>
	</div></div></li>
	<li data-num="1"><div class="chbox"><div class="eph-num">
		<a href="https://themesia.test/tower-climber-chapter-1/"><span class="chapternum">Chapter 1</span><span class="chapterdate">June 1, 2026</span></a>
	</div></div></li>
</ul></div></div>
<div class="bixbox"><ul><li><a href="https://themesia.test/manga/other/">Related</a></li></ul></div>
]]

-- Images only in the base64 ts_reader script, like many sites do now.
local tsReader = 'ts_reader.run({"prevUrl":"","nextUrl":"https:\\/\\/themesia.test\\/tower-climber-chapter-2\\/","sources":[{"source":"Server 1","images":["https:\\/\\/cdn.themesia.test\\/tower\\/1\\/01.jpg","https:\\/\\/cdn.themesia.test\\/tower\\/1\\/02.jpg"]}]});'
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

local chapter = [[
<div class="chdenom"></div>
<div id="readerarea"><img src="https://themesia.test/wp-content/themes/mangareader/assets/img/readerarea.svg" /><noscript><p><img src="https://themesia.test/ignored.jpg" /></p></noscript></div>
<div class="chnav ctop nomirror"></div>
<script src="data:text/javascript;base64,]] .. b64(tsReader) .. [["></script>
]]

return {
	[B .. "/manga/?page=1&order=popular"] = list,
	[B .. "/manga/?page=1&order=update"] = list,
	[B .. "/manga/?page=1&title=tower+climber"] = list,
	[B .. "/manga/tower-climber/"] = series,
	[B .. "/tower-climber-chapter-1/"] = chapter,
	["https://cdn.themesia.test/tower/1/01.jpg"] = JPEG,
	[B .. "/wp-content/uploads/tower.jpg"] = JPEG
}
