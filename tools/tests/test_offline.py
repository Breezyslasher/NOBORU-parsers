#!/usr/bin/env python3
"""Offline tests: generate parsers for fake sites and run them against saved pages.

Run: python3 tools/tests/test_offline.py   (needs lua5.1 or lua on PATH; NOBORU runs Lua 5.1)
"""

import json
import os
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import generate  # noqa: E402

LUA = shutil.which("lua5.1") or shutil.which("lua")

CASES = [
    {
        "name": "Madara, admin-ajax listing falls back to archive, MangaAjax chapters",
        "theme": "madara",
        "fixtures": "fixtures_madara.lua",
        "url": "https://madara.test",
        "config": {"MangaSubString": "manga", "ChapterMode": "MangaAjax", "ChapterAjaxPaginatedParam": "t", "FilterNonMangaItems": True, "UseAjaxListing": True},
        "search": "solo+hero",
    },
    {
        "name": "Madara NoAjax, chapters on the manga page",
        "theme": "madara",
        "fixtures": "fixtures_madara.lua",
        "url": "https://madara.test",
        "config": {"MangaSubString": "manga", "ChapterMode": "MangaPage", "ChapterAjaxPaginatedParam": "t", "FilterNonMangaItems": True, "UseAjaxListing": False},
        "search": "solo+hero",
    },
    {
        "name": "Madara, admin-ajax chapters by manga id",
        "theme": "madara",
        "fixtures": "fixtures_madara.lua",
        "url": "https://madara.test",
        "config": {"MangaSubString": "manga", "ChapterMode": "AdminAjax", "ChapterAjaxPaginatedParam": "t", "FilterNonMangaItems": True, "UseAjaxListing": False},
        "search": "solo+hero",
    },
    {
        "name": "MangaThemesia, pages from base64 ts_reader script",
        "theme": "mangathemesia",
        "fixtures": "fixtures_mangathemesia.lua",
        "url": "https://themesia.test",
        "config": {"MangaUrlDirectory": "/manga"},
        "search": "tower+climber",
    },
    {
        "name": "ZeistManga, Blogger JSON feeds",
        "theme": "zeistmanga",
        "fixtures": "fixtures_zeistmanga.lua",
        "url": "https://zeist.test",
        "config": {"ChapterCategory": "Chapter"},
        "search": "moon+sun",
    },
    {
        "name": "ZeistManga with WebP conversion through wsrv.nl",
        "theme": "zeistmanga",
        "fixtures": "fixtures_zeistmanga.lua",
        "url": "https://zeist.test",
        "config": {"ChapterCategory": "Chapter", "ConvertWebP": True},
        "search": "moon+sun",
        "extra": {"page": "https://wsrv.nl/?url=https%3A%2F%2Fblogger.googleusercontent.com%2Fimg%2Fb%2FR29v%2FAVvX%2Fs1600%2F01.jpg&output=jpg"},
    },
    {"name": "KeyoApp v1, HTML pages and CDN uid images", "theme": "keyoapp", "fixtures": "fixtures_keyoapp.lua",
     "url": "https://keyo1.test", "config": {"Version": 1}, "search": "iron+blade"},
    {"name": "KeyoApp v2, _ajax JSON endpoints", "theme": "keyoapp", "fixtures": "fixtures_keyoapp.lua",
     "url": "https://keyo2.test", "config": {"Version": 2}, "search": "night+road",
     "expect": {"popular": 2, "search": 2, "chapters": 2, "pages": 2, "image": "jpeg", "cover": "jpeg", "title": "Night Road", "newestChapter": "Chapter 2"}},
    {"name": "MangaCatalog, fixed series list", "theme": "mangacatalog", "fixtures": "fixtures_mangacatalog.lua",
     "url": "https://catalog.test", "config": {"SourceList": "Wanted!@@/manga/wanted-one-piece/|One Piece@@/manga/one-piece/"}, "search": "one+piece"},
    {"name": "MangaCatalog single-series site, Blogger pages", "theme": "mangacatalog", "fixtures": "fixtures_mangacatalog.lua",
     "url": "https://tog.test", "config": {"SourceList": "Tower of God@@/"}, "search": "tower",
     "expect": {"popular": 1, "search": 1, "chapters": 2, "pages": 1, "image": "jpeg", "title": "Tower of God", "newestChapter": "Chapter 2", "chapter": "Chapter 1 https://tog.test/manga/tower-of-god-chapter-1/"}},
    {"name": "YiiManga, popular from catalog path", "theme": "yiimanga", "fixtures": "fixtures_yiimanga.lua", "url": "https://yii.test",
     "config": {"SearchParam": "q", "PopularPath": "manga-lists"}, "search": "night+garden"},
    {"name": "YiiManga without popular path (falls back to latest)", "theme": "yiimanga", "fixtures": "fixtures_yiimanga.lua", "url": "https://yii.test",
     "config": {"SearchParam": "q", "PopularPath": ""}, "search": "night+garden"},
    {"name": "InitManga, JSON search and chapters, canvas pages", "theme": "initmanga", "fixtures": "fixtures_initmanga.lua", "url": "https://init.test",
     "config": {"PopularUrlSlug": "manga-ranking", "LatestUrlSlug": "recently-updated", "ChapterPrefix": "Bölüm"}, "search": "iron+crown"},
    {"name": "WPComics, chapter list API", "theme": "wpcomics", "fixtures": "fixtures_wpcomics.lua", "url": "https://wpc.test",
     "config": {"PopularPath": "hot", "SearchPath": "tim-truyen", "QueryParam": "keyword", "UseChapterListApi": True}, "search": "vo+thuong"},
    {"name": "WPComics, chapters from the manga page", "theme": "wpcomics", "fixtures": "fixtures_wpcomics.lua", "url": "https://wpc.test",
     "config": {"PopularPath": "hot", "SearchPath": "tim-truyen", "QueryParam": "keyword", "UseChapterListApi": False}, "search": "vo+thuong",
     "extra": {"chapter": "Chương 1 https://wpc.test/truyen-tranh/vo-thuong/chuong-1/1001"}},
    {"name": "FoolSlide, adult POST and var pages JSON", "theme": "foolslide", "fixtures": "fixtures_foolslide.lua",
     "url": "https://fool.test", "config": {"UrlModifier": "/slide"}, "search": "night+watch"},
    {"name": "PizzaReader JSON API", "theme": "pizzareader", "fixtures": "fixtures_pizzareader.lua",
     "url": "https://pizza.test", "config": {"ApiPath": "/api"}, "search": "blue+flame"},
    {"name": "Iken JSON API, chapters endpoint, locked chapters skipped", "theme": "iken", "fixtures": "fixtures_iken.lua",
     "url": "https://iken.test", "config": {"ApiUrl": "", "PerPage": 18, "SortPagesByFilename": False}, "search": "sword+saint"},
]

EXPECT = {
    "madara": {"popular": 2, "search": 1, "chapters": 2, "pages": 2, "image": "jpeg", "cover": "jpeg", "title": "Solo Hero & Friends", "newestChapter": "Chapter 2", "chapter": "Chapter 1 – Start https://madara.test/manga/solo-hero/chapter-1/"},
    "zeistmanga": {"popular": 2, "search": 2, "chapters": 2, "pages": 2, "image": "jpeg", "cover": "jpeg", "title": "Moon & Sun", "newestChapter": "Chapter 2", "chapter": "Chapter 1 https://zeist.test/2024/03/moon-sun-1.html"},
    "keyoapp": {"popular": 2, "search": 1, "chapters": 2, "pages": 2, "image": "jpeg", "cover": "jpeg", "title": "Iron Blade", "newestChapter": "Chapter 2", "chapter": "Chapter 1 https://keyo1.test/chapter/ib-1/"},
    "mangacatalog": {"popular": 2, "search": 2, "chapters": 2, "pages": 2, "image": "jpeg", "title": "One Piece", "newestChapter": "One Piece, Chapter 1101 - Bonney's Wish", "chapter": "One Piece, Chapter 1100 https://catalog.test/chapter/one-piece-chapter-1100/"},
    "yiimanga": {"popular": 2, "search": 2, "chapters": 2, "pages": 2, "image": "jpeg", "cover": "jpeg", "title": "Night Garden & Co", "newestChapter": "Chapter 2", "chapter": "Chapter 1 https://yii.test/manhwa/night-garden/chapter-1/"},
    "initmanga": {"popular": 2, "search": 1, "chapters": 2, "pages": 3, "image": "jpeg", "cover": "jpeg", "title": "Iron & Crown", "newestChapter": "Bölüm 2 - The Duel", "chapter": "Chapter 1 - Start https://init.test/manga/iron-crown/bolum-1/"},
    "wpcomics": {"popular": 2, "search": 2, "chapters": 2, "pages": 2, "image": "jpeg", "cover": "jpeg", "title": "Vô Thượng & Thần", "newestChapter": "Chương 2", "chapter": "Chương 1 https://wpc.test/truyen-tranh/vo-thuong/chuong-1"},
    "foolslide": {"popular": 2, "search": 2, "chapters": 2, "pages": 2, "image": "jpeg", "cover": "jpeg", "title": "Night Watch", "newestChapter": "Chapter 2: Dusk", "chapter": "Chapter 1: Dawn https://fool.test/slide/read/night_watch/en/0/1/"},
    "pizzareader": {"popular": 3, "search": 3, "chapters": 3, "pages": 2, "image": "jpeg", "cover": "jpeg", "title": "Blue Flame", "newestChapter": "Vol.1 Ch.2 - Smoke", "chapter": "Vol.1 Ch.1 - Spark https://pizza.test/read/blue-flame/it/vol/1/ch/1"},
    "iken": {"popular": 2, "search": 2, "chapters": 3, "pages": 2, "image": "jpeg", "cover": "jpeg", "title": "Sword Saint", "newestChapter": "Chapter 3", "chapter": "Chapter 1 - The Start https://iken.test/series/sword-saint/chapter-1#901"},
    "mangathemesia": {"popular": 2, "search": 2, "chapters": 3, "pages": 2, "image": "jpeg", "cover": "jpeg", "title": "Tower Climber", "newestChapter": "Chapter 3", "chapter": "Chapter 1 https://themesia.test/tower-climber-chapter-1/"},
}


def main():
    if not LUA:
        sys.exit("lua not found")
    failures = 0
    with tempfile.TemporaryDirectory() as tmp:
        for case in CASES:
            meta = {"theme": case["theme"], "name": "Test", "versionCode": 1, "nsfw": False}
            source = {"lang": "en", "baseUrl": case["url"], "name": None}
            text, _, _ = generate.build_parser(meta, source, case["config"], [], "src/en/test")
            parser = Path(tmp) / "parser.lua"
            parser.write_text(text, encoding="utf-8")
            env = dict(os.environ, HARNESS_FIXTURES=str(HERE / case["fixtures"]))
            out = subprocess.run([LUA, str(HERE.parent / "harness.lua"), str(parser), case["search"]], capture_output=True, text=True, env=env, timeout=60)
            try:
                result = json.loads(out.stdout.strip().splitlines()[-1])
            except (IndexError, json.JSONDecodeError):
                print("FAIL", case["name"], "\n", out.stdout, out.stderr)
                failures += 1
                continue
            expect = case.get("expect") or dict(EXPECT[case["theme"]], **case.get("extra", {}))
            problems = {k: (v, result.get(k)) for k, v in expect.items() if result.get(k) != v}
            if not result.get("ok"):
                problems["ok"] = (True, result.get("ok"))
            if problems:
                failures += 1
                print("FAIL", case["name"])
                for k, (want, got) in problems.items():
                    print("   %s: expected %r, got %r" % (k, want, got))
                print("   stderr:", out.stderr.strip()[:500])
            else:
                print("ok  ", case["name"])
    sys.exit(1 if failures else 0)


if __name__ == "__main__":
    main()
