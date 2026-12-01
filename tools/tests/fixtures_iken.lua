-- API responses shaped like a real Iken site, for tools/tests/test_offline.py.
local A = "https://api.iken.test"
local JPEG = "\255\216\255\224fakejpeg"

local query = [[
{"posts":[
 {"id":41,"slug":"sword-saint","postTitle":"Sword Saint","featuredImage":"https://storage.iken.test/covers/sword.jpg","seriesType":"MANHWA","isNovel":false},
 {"id":42,"slug":"a-novel","postTitle":"A Novel","featuredImage":"https://storage.iken.test/covers/novel.jpg","seriesType":"NOVEL","isNovel":false},
 {"id":43,"slug":"other","postTitle":"Other &amp; Co","featuredImage":"https://storage.iken.test/covers/other.webp","seriesType":"MANGA"}
],"totalCount":40}
]]

local post = [[
{"totalChapterCount":4,"post":{"id":41,"slug":"sword-saint","postTitle":"Sword Saint","chapters":[
 {"id":903,"slug":"chapter-3","number":3,"title":"","createdAt":"2026-06-03T00:00:00.000Z","isLocked":false,"price":0},
 {"id":902,"slug":"chapter-2","number":2,"title":null,"createdAt":"2026-06-02T00:00:00.000Z","isLocked":false}
]}}
]]

local chapters = [[
{"post":{"chapters":[
 {"id":904,"slug":"chapter-4","number":4,"title":"Paid","createdAt":"2026-06-04T00:00:00.000Z","isLocked":false,"price":30,"chapterPurchased":false},
 {"id":903,"slug":"chapter-3","number":3,"createdAt":"2026-06-03T00:00:00.000Z"},
 {"id":902,"slug":"chapter-2","number":2,"createdAt":"2026-06-02T00:00:00.000Z"},
 {"id":901,"slug":"chapter-1","number":"1","title":"The Start","createdAt":"2026-06-01T00:00:00.000Z","isLocked":false,"isTimeLocked":false}
]}}
]]

local chapter = [[
{"chapter":{"id":901,"isPermanentlyLocked":false,"isLockedByCoins":false,"isShortLinkLocked":false,"images":[
 {"url":"https://storage.iken.test/upload/series/sword/1/02 b.jpg","order":2},
 {"url":"https://storage.iken.test/upload/series/sword/1/01 a.jpg","order":1}
]}}
]]

return {
	[A .. "/api/query?perPage=18&searchTerm=&orderBy=totalViews&page=1"] = query,
	[A .. "/api/query?perPage=18&searchTerm=&orderBy=lastChapterAddedAt&page=1"] = query,
	[A .. "/api/query?perPage=18&searchTerm=sword+saint&page=1"] = query,
	[A .. "/api/post?postSlug=sword-saint"] = post,
	[A .. "/api/chapters?postId=41"] = chapters,
	[A .. "/api/chapter?chapterId=901"] = chapter,
	["https://storage.iken.test/upload/series/sword/1/01%20a.jpg"] = JPEG,
	["https://storage.iken.test/covers/sword.jpg"] = JPEG
}
