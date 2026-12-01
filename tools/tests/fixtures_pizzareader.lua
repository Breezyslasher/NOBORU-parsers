-- API responses shaped like a real PizzaReader site, for tools/tests/test_offline.py.
local B = "https://pizza.test"
local JPEG = "\255\216\255\224fakejpeg"

local comics = [[
{"comics":[
 {"title":"Blue Flame","url":"/comics/blue-flame","thumbnail":"https://pizza.test/storage/comics/blue-flame/cover.jpg","last_chapter":{"full_title":"Ch.3","published_on":"2026-05-01T10:00:00.000000Z"}},
 {"title":"Red Éclair","url":"/comics/red-eclair","thumbnail":"https://pizza.test/storage/comics/red/cover.jpg","last_chapter":{"full_title":"Ch.9","published_on":"2026-06-01T10:00:00.000000Z"}},
 {"title":"No Chapters Yet","url":"/comics/empty","thumbnail":"","last_chapter":null}
]}
]]

local comic = [[
{"comic":{"title":"Blue Flame","author":"A","artist":"B","description":"x","genres":[{"name":"Action"}],"status":"In corso",
 "thumbnail":"https://pizza.test/storage/comics/blue-flame/cover.jpg","url":"/comics/blue-flame",
 "chapters":[
  {"chapter":2,"subchapter":null,"full_title":"Vol.1 Ch.2 - Smoke","url":"/read/blue-flame/it/vol/1/ch/2","published_on":"2026-04-02T00:00:00Z","teams":[{"name":"T"},null]},
  {"chapter":1,"subchapter":5,"full_title":"Vol.1 Ch.1.5 - Extra","url":"/read/blue-flame/it/vol/1/ch/1/sub/5","published_on":"2026-04-01T12:00:00Z","teams":[]},
  {"chapter":1,"subchapter":null,"full_title":"Vol.1 Ch.1 - Spark","url":"/read/blue-flame/it/vol/1/ch/1","published_on":"2026-04-01T00:00:00Z","teams":[]}
 ]}}
]]

local chapter = [[
{"chapter":{"full_title":"Vol.1 Ch.1 - Spark","url":"/read/blue-flame/it/vol/1/ch/1",
 "pages":["https://pizza.test/storage/comics/blue-flame/ch1/001.jpg","https://pizza.test/storage/comics/blue-flame/ch1/002.jpg"]}}
]]

return {
	[B .. "/api/comics"] = comics,
	[B .. "/api/search/blue%20flame"] = comics,
	[B .. "/api/comics/blue-flame"] = comic,
	[B .. "/api/read/blue-flame/it/vol/1/ch/1"] = chapter,
	[B .. "/storage/comics/blue-flame/ch1/001.jpg"] = JPEG,
	[B .. "/storage/comics/blue-flame/cover.jpg"] = JPEG
}
