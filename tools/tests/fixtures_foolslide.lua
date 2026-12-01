-- Pages shaped like a real FoolSlide reader, for tools/tests/test_offline.py.
local B = "https://fool.test"
local JPEG = "\255\216\255\224fakejpeg"

local directory = [[
<div class="list series">
	<div class="group">
		<div class="preview"><a href="https://fool.test/slide/series/night_watch/"><img src="https://fool.test/slide/content/comics/night_watch/thumb_cover.jpg" /></a></div>
		<div class="title"><a href="https://fool.test/slide/series/night_watch/" title="Night Watch">Night Watch</a></div>
		<div class="element"><div class="title"><a href="https://fool.test/slide/read/night_watch/en/0/2/" title="Chapter 2">Chapter 2</a></div></div>
	</div>
	<div class="group">
		<div class="title"><a href="https://fool.test/slide/series/day_off/" title="Day Off &amp; More">Day Off &amp; More</a></div>
	</div>
</div>
<div class="prevnext"><div class="next"><a class="gbutton fright" href="https://fool.test/slide/directory/2/">Next »</a></div></div>
]]

local series = [[
<div class="info"><b>Author</b>: Someone</div>
<div class="list">
	<div class="group">
		<div class="title" title="Volume 1">Volume 1</div>
		<div class="element">
			<div class="title"><a href="https://fool.test/slide/read/night_watch/en/0/2/" title="Chapter 2: Dusk">Chapter 2: Dusk</a></div>
			<div class="meta_r">by <a href="https://fool.test/slide/team/t/" title="Team">Team</a>, 2026.06.02</div>
		</div>
		<div class="element">
			<div class="title"><a href="https://fool.test/slide/read/night_watch/en/0/1/" title="Chapter 1: Dawn">Chapter 1: Dawn</a></div>
			<div class="meta_r">by <a href="https://fool.test/slide/team/t/" title="Team">Team</a>, 2026.06.01</div>
		</div>
	</div>
</div>
]]

local chapter = [[
<script type="text/javascript">
	var title = 'Night Watch';
	var pages = [{"id":"1","chapter_id":"1","filename":"01.jpg","url":"https:\/\/fool.test\/slide\/content\/comics\/night_watch\/1\/01.jpg","width":"800","height":"1200"},{"id":"2","filename":"02.jpg","url":"https:\/\/fool.test\/slide\/content\/comics\/night_watch\/1\/02.jpg"}];
	var next_chapter = "https://fool.test/slide/read/night_watch/en/0/2/";
</script>
]]

return {
	[B .. "/slide/directory/1/"] = directory,
	[B .. "/slide/latest/1/"] = directory,
	[B .. "/slide/search/ POST search=night+watch"] = directory,
	[B .. "/slide/series/night_watch/ POST adult=true"] = series,
	[B .. "/slide/read/night_watch/en/0/1/ POST adult=true"] = chapter,
	[B .. "/slide/content/comics/night_watch/cover.jpg"] = JPEG,
	[B .. "/slide/content/comics/night_watch/1/01.jpg"] = JPEG
}
