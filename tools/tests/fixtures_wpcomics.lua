-- Responses shaped like a real WPComics (NetTruyen-style) site, for tools/tests/test_offline.py.
local B = "https://wpc.test"
local JPEG = "\255\216\255\224fakejpeg"

local list = [[
<div class="items"><div class="row">
	<div class="item"><figure class="clearfix">
		<div class="image"><a href="https://wpc.test/truyen-tranh/vo-thuong"><img src="//wpc.test/cover/vo-thuong.jpg" data-original="https://wpc.test/cover/vo-thuong.jpg" alt="Vô Thượng"></a></div>
		<figcaption><h3><a class="jtip" href="https://wpc.test/truyen-tranh/vo-thuong">Vô Thượng &amp; Thần</a></h3>
		<ul><li class="chapter clearfix"><a href="https://wpc.test/truyen-tranh/vo-thuong/chuong-2">Chương 2</a></li></ul></figcaption>
	</figure></div>
	<div class="item"><figure class="clearfix">
		<div class="image"><a href="https://wpc.test/truyen-tranh/hoa-son"><img data-src="https://wpc.test/cover/hoa-son.png" src=""></a></div>
		<figcaption><h3><a href="https://wpc.test/truyen-tranh/hoa-son">Hoa Sơn</a></h3></figcaption>
	</figure></div>
</div></div>
<ul class="pagination"><li class="active"><a>1</a></li><li><a class="next-page" href="https://wpc.test/hot?page=2">&gt;</a></li></ul>
]]

local series = [[
<h1 class="title-detail">Vô Thượng &amp; Thần</h1>
<div id="nt_listchapter"><div class="list-chapter"><nav><ul>
	<li class="row heading"><div class="col-xs-5 no-wrap">Số chương</div></li>
	<li class="row "><div class="col-xs-5 chapter"><a href="https://wpc.test/truyen-tranh/vo-thuong/chuong-2/1002">Chương 2</a></div><div class="col-xs-4 text-center no-wrap small">2 ngày trước</div></li>
	<li class="row "><div class="col-xs-5 chapter"><a href="https://wpc.test/truyen-tranh/vo-thuong/chuong-1/1001">Chương 1</a></div><div class="col-xs-4 text-center no-wrap small">12:20 - 01/10/2026</div></li>
</ul></nav></div></div>
]]

local api = [[
{"success":true,"data":[
 {"chapter_id":1002,"chapter_name":"Chương 2","chapter_slug":"chuong-2","updated_at":"2026-10-03 10:00:00","chapter_num":2},
 {"chapter_id":1001,"chapter_name":"Chương 1","chapter_slug":"chuong-1","updated_at":"2026-10-01 10:00:00","chapter_num":1}
]}
]]

local chapter = [[
<div class="reading-detail box_doc">
	<div id="page_1" class="page-chapter"><img alt="Page 1" data-index="1" src="https://cdn.wpc.test/vo-thuong/1/01.jpg" data-original="https://cdn.wpc.test/vo-thuong/1/01.jpg"></div>
	<div id="page_2" class="page-chapter"><img alt="Page 2" data-index="2" src="//cdn.wpc.test/vo-thuong/1/02.jpg"></div>
</div>
]]

return {
	[B .. "/hot"] = list,
	[B .. "/"] = list,
	[B .. "/tim-truyen?keyword=vo+thuong&page=1"] = list,
	[B .. "/truyen-tranh/vo-thuong"] = series,
	[B .. "/Comic/Services/ComicService.asmx/ChapterList?slug=vo-thuong"] = api,
	[B .. "/truyen-tranh/vo-thuong/chuong-1/1001"] = chapter,
	[B .. "/truyen-tranh/vo-thuong/chuong-1"] = chapter,
	["https://cdn.wpc.test/vo-thuong/1/01.jpg"] = JPEG,
	[B .. "/cover/vo-thuong.jpg"] = JPEG
}
