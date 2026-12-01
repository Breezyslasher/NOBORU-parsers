#!/usr/bin/env python3
"""Generate NOBORU parsers from keiyoushi/extensions-source.

Keiyoushi extensions are Kotlin plugins for Mihon/Tachiyomi and can't run in NOBORU.
Most of them, though, are built on shared site "themes" (lib-multisrc). This script
finds every extension built on a theme we have a Lua port of, reads its settings
(name, URL, language, NSFW flag and the theme options the port understands) and
writes one NOBORU parser per site from tools/templates/<theme>.lua.

Usage: generate.py <path to extensions-source checkout> <output dir>
"""

import json
import re
import shutil
import sys
from pathlib import Path

TOOLS = Path(__file__).resolve().parent
TEMPLATES = TOOLS / "templates"

# Bump when the Lua templates change so NOBORU sees the parsers as updated.
TEMPLATE_VERSION = 2

# Theme -> template files, in order. json.lua is only included where a theme needs it.
THEME_PARTS = {
    "madara": ["common", "madara"],
    "mangathemesia": ["common", "mangathemesia"],
    "zeistmanga": ["common", "json", "zeistmanga"],
    "keyoapp": ["common", "json", "keyoapp"],
    "mangacatalog": ["common", "mangacatalog"],
    "yiimanga": ["common", "yiimanga"],
    "initmanga": ["common", "json", "initmanga"],
    "wpcomics": ["common", "json", "wpcomics"],
    "foolslide": ["common", "json", "foolslide"],
    "pizzareader": ["common", "json", "pizzareader"],
    "iken": ["common", "json", "iken"],
}
THEMES = tuple(THEME_PARTS)

# keiyoushi language -> (NOBORU parser language, file name tag)
LANGS = {
    "all": ("DIF", "DF"),
    "other": ("DIF", "DF"),
    "en": ("ENG", "EN"),
    "es": ("ESP", "ES"),
    "es-419": ("ESP", "ES"),
    "pt": ("PRT", "PT"),
    "pt-BR": ("BRA", "BR"),
    "fr": ("FRA", "FR"),
    "ru": ("RUS", "RU"),
    "uk": ("UKR", "UK"),
    "ja": ("JAP", "JP"),
    "ko": ("KOR", "KR"),
    "zh": ("CHN", "CN"),
    "zh-Hans": ("CHN", "CN"),
    "zh-Hant": ("CHN", "CN"),
    "tr": ("TUR", "TR"),
    "it": ("ITA", "IT"),
    "vi": ("VIE", "VI"),
    "pl": ("POL", "PL"),
    "de": ("DEU", "DE"),
    "id": ("IDN", "ID"),
    "th": ("THA", "TH"),
    "ar": ("ARA", "AR"),
    "cs": ("CES", "CS"),
    "ca": ("CAT", "CA"),
    "hi": ("HIN", "HI"),
    "bn": ("BEN", "BN"),
    "bg": ("BUL", "BG"),
}

# Overrides that don't change how pages are scraped.
HARMLESS_FUNS = {
    "configureClient",
    "configureHeaders",
    "setupPreferenceScreen",
    "headersBuilder",
    "getMangaUrl",
    "getChapterUrl",
    "getMangaByUrl",
    "getFilterList",
    "fetchFilterData",
}


def string_value(text, prop):
    """Value of `override val prop = "x"` or `override val prop get() = "x"`."""
    m = re.search(r"override\s+va[lr]\s+" + prop + r"\b[^=\n]*?(?:get\(\)\s*)?=\s*\"([^\"]*)\"", text)
    return m.group(1) if m else None


def bool_value(text, prop):
    m = re.search(r"override\s+va[lr]\s+" + prop + r"\b[^=\n]*?(?:get\(\)\s*)?=\s*(true|false)\b", text)
    return None if not m else m.group(1) == "true"


def parse_gradle(path):
    text = path.read_text(encoding="utf-8")
    theme = re.search(r'^\s*theme\s*=\s*"([^"]+)"', text, re.M)
    if not theme or theme.group(1) not in THEMES:
        return None
    name = re.search(r'^\s{4}name\s*=\s*"([^"]+)"', text, re.M)
    version = re.search(r"versionCode\s*=\s*(\d+)", text)
    nsfw = re.search(r"contentWarning\s*=\s*ContentWarning\.(\w+)", text)
    sources = []
    for block in re.finditer(r"^(\s*)source\s*\{(.*?)^\1\}", text, re.M | re.S):
        body = block.group(2)
        # `lang = it` inside listOf(...).forEach: one website shown per language; port it once as "all".
        lang = re.search(r'lang\s*=\s*"([^"]+)"', body)
        lang = lang.group(1) if lang else "all"
        url = re.search(r'baseUrl\s*=\s*"([^"]+)"', body) or re.search(r'baseUrl\s*\{.*?"(https?://[^"]+)"', body, re.S)
        source_name = re.search(r'^\s*name\s*=\s*"([^"]+)"', body, re.M)
        if url:
            url = url.group(1).rstrip("/")
            same = [s for s in sources if s["baseUrl"] == url]
            if same:
                same[0]["lang"] = "all"
            else:
                sources.append({"lang": lang, "baseUrl": url, "name": source_name.group(1) if source_name else None})
    return {
        "theme": theme.group(1),
        "name": name.group(1) if name else path.parent.name,
        "versionCode": int(version.group(1)) if version else 0,
        "nsfw": bool(nsfw and nsfw.group(1) == "NSFW"),
        "sources": sources,
    }


def kotlin_config(ext_dir, theme):
    text = "\n".join(p.read_text(encoding="utf-8") for p in sorted(ext_dir.rglob("*.kt")))
    custom = sorted({m for m in re.findall(r"override\s+(?:suspend\s+)?fun\s+(?:[\w.]+\.)?(\w+)", text) if m not in HARMLESS_FUNS})
    config = {}
    if theme == "madara":
        mode = re.search(r"override\s+val\s+chapterMode[^=]*=\s*ChapterMode\.(\w+)", text)
        config["MangaSubString"] = string_value(text, "mangaSubString") or "manga"
        config["ChapterMode"] = mode.group(1) if mode else "MangaPage"
        config["ChapterAjaxPaginatedParam"] = string_value(text, "chapterAjaxPaginatedParam") or "t"
        filter_non_manga = bool_value(text, "filterNonMangaItems")
        config["FilterNonMangaItems"] = True if filter_non_manga is None else filter_non_manga
        # MadaraNoAjax sites list manga from archive pages instead of admin-ajax.
        config["UseAjaxListing"] = not re.search(r":\s*MadaraNoAjax\s*\(", text)
    elif theme == "mangathemesia":
        config["MangaUrlDirectory"] = string_value(text, "mangaUrlDirectory") or "/manga"
    elif theme == "zeistmanga":
        config["ChapterCategory"] = string_value(text, "chapterCategory") or "Chapter"
    elif theme == "keyoapp":
        # KeyoappV2 sites use the ?_ajax= endpoints; the rest scrape HTML pages.
        config["Version"] = 2 if re.search(r":\s*KeyoappV2\s*\(", text) else 1
    elif theme == "mangacatalog":
        # Each site is a fixed list of series: Pair("Name", "$baseUrl/manga/x/") or "Name" to "$baseUrl/...".
        listed = re.sub(r"^\s*//.*$", "", text, flags=re.M)
        entries = []
        for a, b, c, d in re.findall(r'(?:Pair\(\s*"([^"]+)"\s*,\s*("[^"]*"|baseUrl)\s*\)|"([^"]+)"\s+to\s+("[^"]*"|baseUrl))', listed):
            name, path = (a, b) if a else (c, d)
            path = "/" if path == "baseUrl" else path.strip('"').replace("$baseUrl", "")
            if "@@" not in name and "|" not in name + path:
                entries.append(name + "@@" + path)
        config["SourceList"] = "|".join(entries)
    elif theme == "yiimanga":
        config["SearchParam"] = string_value(text, "searchParam") or "s"
        config["PopularPath"] = string_value(text, "popularPath") or ""
    elif theme == "initmanga":
        directory = string_value(text, "mangaUrlDirectory") or "seri"
        config["PopularUrlSlug"] = string_value(text, "popularUrlSlug") or directory
        config["LatestUrlSlug"] = string_value(text, "latestUrlSlug") or "son-guncellemeler"
        config["ChapterPrefix"] = string_value(text, "chapterPrefix") or "Bölüm"
    elif theme == "wpcomics":
        config["PopularPath"] = string_value(text, "popularPath") or "hot"
        config["SearchPath"] = string_value(text, "searchPath") or "tim-truyen"
        config["QueryParam"] = string_value(text, "queryParam") or "keyword"
        config["UseChapterListApi"] = bool_value(text, "useChapterListApi") or False
    elif theme == "foolslide":
        config["UrlModifier"] = string_value(text, "urlModifier") or ""
    elif theme == "pizzareader":
        config["ApiPath"] = string_value(text, "apiPath") or "/api"
    elif theme == "iken":
        config["ApiUrl"] = string_value(text, "apiUrl") or ""  # "" = baseUrl with https://api.
        per_page = re.search(r"override\s+val\s+perPage[^=]*=\s*(\d+)", text)
        config["PerPage"] = int(per_page.group(1)) if per_page else 18
        config["SortPagesByFilename"] = bool(bool_value(text, "sortPagesByFilename"))
    return config, custom


def lua_value(v):
    if isinstance(v, bool):
        return "true" if v else "false"
    if isinstance(v, int):
        return str(v)
    return '"' + str(v).replace("\\", "\\\\").replace('"', '\\"') + '"'


def safe_filename(name):
    name = re.sub(r'[\\/:*?"<>|\x00-\x1f]', "", name).strip()
    return re.sub(r"\s+", " ", name) or "Unnamed"


def parser_id_for(upstream_path, lang):
    return re.sub(r"[^A-Z0-9]", "", ("KEI" + upstream_path.split("/")[-1] + lang).upper())


def build_parser(meta, source, config, custom, upstream_path):
    lang_code, _ = LANGS.get(source["lang"], ("DIF", "DF"))
    name = source["name"] or meta["name"]
    parser_id = parser_id_for(upstream_path, source["lang"])
    config = dict(config)
    config.setdefault("ConvertWebP", False)
    version = TEMPLATE_VERSION * 1000 + meta["versionCode"]
    header = [
        "-- Generated from keiyoushi/extensions-source/" + upstream_path,
        "-- by tools/generate.py. Don't edit by hand: changes are overwritten on the next sync.",
        "-- To fix a site, change the template in tools/templates/ or exclude the site in tools/overrides.json.",
    ]
    if custom:
        header.append("-- Upstream customizes " + ", ".join(custom) + "; this generic port may not handle that.")
    lines = header + [
        "",
        "local Source = Parser:new(%s, %s, %s, %s, %d)" % (lua_value(name), lua_value(source["baseUrl"]), lua_value(lang_code), lua_value(parser_id), version),
    ]
    if meta["nsfw"]:
        lines.append("Source.NSFW = true")
    lines.append("")
    lines.append("local CFG = {")
    for key in sorted(config):
        lines.append("\t%s = %s," % (key, lua_value(config[key])))
    lines.append("}")
    lines.append("")
    body = "\n".join((TEMPLATES / (part + ".lua")).read_text(encoding="utf-8") for part in THEME_PARTS[meta["theme"]])
    return "\n".join(lines) + "\n" + body, name, parser_id


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    upstream = Path(sys.argv[1])
    out = Path(sys.argv[2])
    overrides_file = TOOLS / "overrides.json"
    overrides = json.loads(overrides_file.read_text(encoding="utf-8")) if overrides_file.exists() else {}
    excluded = set(overrides.get("exclude", []))
    # Parser IDs the live test caught serving WebP (written by smoke_test.py).
    webp_file = out / "webp-sites.json"
    webp_ids = set(json.loads(webp_file.read_text(encoding="utf-8"))) if webp_file.exists() and overrides.get("webpProxy", True) else set()

    for theme in THEMES:
        shutil.rmtree(out / theme, ignore_errors=True)
    out.mkdir(parents=True, exist_ok=True)

    manifest = []
    used_files = set()
    for gradle in sorted(upstream.glob("src/*/*/build.gradle.kts")):
        meta = parse_gradle(gradle)
        if not meta:
            continue
        upstream_path = gradle.parent.relative_to(upstream).as_posix()
        config, custom = kotlin_config(gradle.parent, meta["theme"])
        for source in meta["sources"]:
            key = upstream_path + ":" + source["lang"]
            if upstream_path in excluded or key in excluded:
                continue
            site_config = dict(config, ConvertWebP=parser_id_for(upstream_path, source["lang"]) in webp_ids)
            text, name, parser_id = build_parser(meta, source, site_config, custom, upstream_path)
            _, tag = LANGS.get(source["lang"], ("DIF", "DF"))
            filename = "[%s]%s.lua" % (tag, safe_filename(name))
            if filename in used_files:
                filename = "[%s]%s (%s).lua" % (tag, safe_filename(name), upstream_path.split("/")[-1])
            used_files.add(filename)
            target = out / meta["theme"] / filename
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_text(text, encoding="utf-8")
            manifest.append({
                "file": target.relative_to(out).as_posix(),
                "name": name,
                "id": parser_id,
                "theme": meta["theme"],
                "lang": source["lang"],
                "baseUrl": source["baseUrl"],
                "nsfw": meta["nsfw"],
                "upstream": upstream_path,
                "customizedUpstream": custom,
            })

    (out / "sources.json").write_text(json.dumps(manifest, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    counts = {t: sum(1 for m in manifest if m["theme"] == t) for t in THEMES}
    print("Generated %d parsers: %s" % (len(manifest), ", ".join("%s %d" % kv for kv in counts.items())))


if __name__ == "__main__":
    main()
