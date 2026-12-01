#!/usr/bin/env python3
"""Test every generated parser against its live site and write a status page.

Usage: smoke_test.py <generated dir> [--upstream-sha SHA]

For each parser in <dir>/sources.json it runs tools/harness.lua (popular list ->
chapters -> pages -> first image). Results go to <dir>/status.json and <dir>/README.md,
and parsers that pass are copied to <dir>/working/ so that folder can be copied
straight to ux0:data/noboru/parsers/.
"""

import argparse
import datetime
import json
import shutil
import subprocess
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

TOOLS = Path(__file__).resolve().parent
LUA = shutil.which("lua5.3") or shutil.which("lua5.4") or shutil.which("lua")
TIMEOUT = 300


def run_one(base, entry):
    result = {}
    for attempt in range(2):  # one retry: sites time out now and then
        try:
            out = subprocess.run([LUA, str(TOOLS / "harness.lua"), str(base / entry["file"])], capture_output=True, text=True, timeout=TIMEOUT)
            lines = out.stdout.strip().splitlines()
            result = json.loads(lines[-1]) if lines else {"ok": False, "error": (out.stderr.strip() or "no output")[-300:]}
        except subprocess.TimeoutExpired:
            result = {"ok": False, "error": "timed out after %ds" % TIMEOUT}
        except json.JSONDecodeError:
            result = {"ok": False, "error": "harness printed invalid output"}
        if result.get("ok"):
            break
    return entry, result


def describe(result):
    if result.get("ok"):
        return "✅ works"
    err = result.get("error") or "failed"
    if result.get("popular", 0) == 0 and not result.get("latest"):
        return "❌ " + err + " (site down, blocked by Cloudflare, or layout changed)"
    return "❌ " + err


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("dir")
    ap.add_argument("--upstream-sha", default="")
    ap.add_argument("--workers", type=int, default=24)
    args = ap.parse_args()
    base = Path(args.dir)
    manifest = json.loads((base / "sources.json").read_text(encoding="utf-8"))

    with ThreadPoolExecutor(args.workers) as pool:
        results = list(pool.map(lambda e: run_one(base, e), manifest))

    status = {e["file"]: r for e, r in results}
    (base / "status.json").write_text(json.dumps(status, indent=1, ensure_ascii=False, sort_keys=True) + "\n", encoding="utf-8")

    working = base / "working"
    shutil.rmtree(working, ignore_errors=True)
    working.mkdir()
    (working / ".gitkeep").touch()
    for entry, result in results:
        if result.get("ok"):
            shutil.copy2(base / entry["file"], working / Path(entry["file"]).name)

    ok = sum(1 for _, r in results if r.get("ok"))
    today = datetime.date.today().isoformat()
    upstream = "keiyoushi/extensions-source"
    if args.upstream_sha:
        upstream = "[%s@%s](https://github.com/keiyoushi/extensions-source/tree/%s)" % (upstream, args.upstream_sha[:7], args.upstream_sha)
    lines = [
        "# Parsers generated from keiyoushi",
        "",
        "These parsers are generated automatically from %s by the" % upstream,
        "`Sync keiyoushi parsers` workflow (`.github/workflows/sync-keiyoushi.yml`). Don't edit them by hand;",
        "change `tools/templates/` instead, or exclude a site in `tools/overrides.json`.",
        "",
        "Only sites built on the **Madara** and **MangaThemesia** site themes are converted: those",
        "share one layout, so one Lua port covers all of them. Other keiyoushi extensions are",
        "custom Kotlin code and can't be converted automatically.",
        "",
        "Last checked %s: **%d of %d** parsers loaded a chapter image in the live test." % (today, ok, len(results)),
        "",
        "## Install",
        "",
        "Copy the `.lua` files you want from [`working/`](working) (the ones that passed) to",
        "`ux0:data/noboru/parsers/` and restart NOBORU. Every parser is also in `madara/` and",
        "`mangathemesia/`, including ones that failed the test.",
        "",
        "Known limits: sites behind Cloudflare checks, sites that need a login, sites whose pages",
        "are encrypted, and sites that serve WebP images (NOBORU can't show WebP) won't work.",
        "",
        "## Status",
        "",
        "| Parser | Language | Theme | Status |",
        "| --- | --- | --- | --- |",
    ]
    for entry, result in sorted(results, key=lambda er: (not er[1].get("ok"), er[0]["lang"], er[0]["name"].lower())):
        name = "[%s](%s)" % (entry["name"].replace("|", "\\|"), entry["file"].replace(" ", "%20").replace("[", "%5B").replace("]", "%5D"))
        if entry["nsfw"]:
            name += " (NSFW)"
        lines.append("| %s | %s | %s | %s |" % (name, entry["lang"], entry["theme"], describe(result).replace("|", "\\|")))
    (base / "README.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("%d of %d parsers work" % (ok, len(results)))


if __name__ == "__main__":
    main()
