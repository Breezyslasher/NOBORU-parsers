-- Pages shaped like a real Madara (WP Manga) site, for tools/tests/test_offline.py.
local B = "https://madara.test"
local JPEG = "\255\216\255\224fakejpeg"

local archive = [[
<div class="page-listing-item">
<div class="row row-eq-height">
<div class="col-6 col-md-3 badge-pos-2">
<div class="page-item-detail manga">
	<div id="manga-item-11" class="item-thumb hover-details c-image-hover" data-post-id="11">
		<a href="https://madara.test/manga/solo-hero/" title="Solo Hero">
			<img width="175" height="238" data-src="https://madara.test/wp-content/uploads/solo-175x238.jpg" class="img-responsive lazyload" src="data:image/gif;base64,R0lGOD" alt="Solo Hero">
		</a>
	</div>
	<div class="item-summary">
		<div class="post-title font-title">
			<h3 class="h5"><span class="manga-title-badges hot">HOT</span><a href="https://madara.test/manga/solo-hero/">Solo Hero &amp; Friends</a></h3>
		</div>
		<div class="list-chapter"><div class="chapter-item"><span class="chapter font-meta"><a href="https://madara.test/manga/solo-hero/chapter-2/" class="btn-link">Chapter 2</a></span></div></div>
	</div>
</div>
</div>
<div class="col-6 col-md-3 badge-pos-2">
<div class="page-item-detail manga">
	<div id="manga-item-12" class="item-thumb" data-post-id="12">
		<a href="https://madara.test/manga/second-one/" title="Second One"><img src="https://madara.test/wp-content/uploads/second.png" alt="Second One"></a>
	</div>
	<div class="item-summary"><div class="post-title font-title"><h3 class="h5"><a href="https://madara.test/manga/second-one/">Second &#8211; One</a></h3></div></div>
</div>
</div>
</div>
</div>
<div class="nav-links"><div class="nav-previous float-left"><a href="https://madara.test/manga/page/2/">Older Posts</a></div></div>
]]

local search = [[
<div class="c-tabs-item">
<div class="row c-tabs-item__content">
	<div class="col-4 col-12 col-md-2"><div class="tab-thumb c-image-hover"><a href="https://madara.test/manga/solo-hero/" title="Solo Hero"><img data-lazy-src="https://madara.test/wp-content/uploads/solo.jpg" alt="Solo Hero"></a></div></div>
	<div class="col-8 col-12 col-md-10"><div class="tab-summary"><div class="post-title"><h3 class="h4"><a href="https://madara.test/manga/solo-hero/">Solo Hero</a></h3></div></div></div>
</div>
</div>
]]

local mangaPage = [[
<div class="post-title"><h1>Solo Hero</h1></div>
<div id="manga-chapters-holder" data-id="11"></div>
<input type="hidden" class="rating-post-id" value="11" />
<div class="page-content-listing single-page"><div class="listing-chapters_wrap">
<ul class="main version-chap no-volumn">
	<li class="wp-manga-chapter  has-thumb ">
		<a href="https://madara.test/manga/solo-hero/chapter-2/">
			Chapter 2 <i class="icon ion-md-star"></i></a>
		<span class="chapter-release-date"><i>June 2, 2026</i></span>
	</li>
	<li class="wp-manga-chapter    ">
		<a href="https://madara.test/manga/solo-hero/chapter-1/">Chapter 1 &#8211; Start</a>
		<span class="chapter-release-date"><i>June 1, 2026</i></span>
	</li>
</ul>
</div></div>
]]

local chapterPage = [[
<div class="reading-content">
	<input type="hidden" id="wp-manga-current-chap" data-id="99" />
	<div class="page-break no-gaps">
		<img id="image-0" src="
			https://madara.test/wp-content/uploads/WP-manga/data/solo/ch1/01.jpg" class="wp-manga-chapter-img">
	</div>
	<div class="page-break no-gaps">
		<img id="image-1" data-src="	https://madara.test/wp-content/uploads/WP-manga/data/solo/ch1/02.jpg " class="wp-manga-chapter-img lazyload">
	</div>
</div>
]]

return {
	-- MadaraNoAjax-style archive pages
	[B .. "/manga/?m_orderby=views"] = archive,
	[B .. "/manga/?m_orderby=latest"] = archive,
	-- Madara admin-ajax listing (any POST to admin-ajax that isn't the chapter call)
	[B .. "/wp-admin/admin-ajax.php POST action=manga_get_chapters&manga=11"] = mangaPage,
	[B .. "/?s=solo+hero&post_type=wp-manga"] = search,
	[B .. "/manga/solo-hero/"] = mangaPage,
	[B .. "/manga/solo-hero/ajax/chapters/ POST "] = mangaPage,
	[B .. "/manga/solo-hero/chapter-1/"] = chapterPage,
	[B .. "/wp-content/uploads/WP-manga/data/solo/ch1/01.jpg"] = JPEG,
	[B .. "/wp-content/uploads/solo-175x238.jpg"] = JPEG
}
