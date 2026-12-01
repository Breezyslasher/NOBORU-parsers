#!/usr/bin/env python3
"""Offline tests: generate parsers for fake sites and run them against saved pages.

Run: python3 tools/tests/test_offline.py   (needs lua5.3 or lua on PATH)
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

LUA = shutil.which("lua5.3") or shutil.which("lua5.4") or shutil.which("lua")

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
]

EXPECT = {
    "madara": {"popular": 2, "search": 1, "chapters": 2, "pages": 2, "image": "jpeg", "cover": "jpeg", "title": "Solo Hero & Friends", "newestChapter": "Chapter 2", "chapter": "Chapter 1 – Start https://madara.test/manga/solo-hero/chapter-1/"},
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
            problems = {k: (v, result.get(k)) for k, v in EXPECT[case["theme"]].items() if result.get(k) != v}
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
