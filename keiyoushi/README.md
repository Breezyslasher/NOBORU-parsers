# Parsers generated from keiyoushi

These parsers are generated automatically from [keiyoushi/extensions-source@11934d7](https://github.com/keiyoushi/extensions-source/tree/11934d773d5c155653f49e7a80a8dfd02bcbaf55) by the
`Sync keiyoushi parsers` workflow (`.github/workflows/sync-keiyoushi.yml`). Don't edit them by hand;
change `tools/templates/` instead, or exclude a site in `tools/overrides.json`.

Only sites built on the **Madara** and **MangaThemesia** site themes are converted: those
share one layout, so one Lua port covers all of them. Other keiyoushi extensions are
custom Kotlin code and can't be converted automatically.

Last checked 2026-12-01: **102 of 344** parsers loaded a chapter image in the live test.

## Install

Copy the `.lua` files you want from [`working/`](working) (the ones that passed) to
`ux0:data/noboru/parsers/` and restart NOBORU. Every parser is also in `madara/` and
`mangathemesia/`, including ones that failed the test.

Known limits: sites behind Cloudflare checks, sites that need a login, sites whose pages
are encrypted, and sites that serve WebP images (NOBORU can't show WebP) won't work.

## Status

| Parser | Language | Theme | Status |
| --- | --- | --- | --- |
| [Grabber Zone](madara/%5BDF%5DGrabber%20Zone.lua) | all | madara | ✅ works |
| [Hentai20.ink (unoriginal)](madara/%5BDF%5DHentai20.ink%20(unoriginal).lua) (NSFW) | all | madara | ✅ works |
| [MangaCrazy](madara/%5BDF%5DMangaCrazy.lua) (NSFW) | all | madara | ✅ works |
| [MangaForFree.net](madara/%5BDF%5DMangaForFree.net.lua) (NSFW) | all | madara | ✅ works |
| [ManhwaClub.net](madara/%5BDF%5DManhwaClub.net.lua) (NSFW) | all | madara | ✅ works |
| [nHentai Yaoi](madara/%5BDF%5DnHentai%20Yaoi.lua) (NSFW) | all | madara | ✅ works |
| [ArbxComix](madara/%5BAR%5DArbxComix.lua) (NSFW) | ar | madara | ✅ works |
| [Hizo Manga](madara/%5BAR%5DHizo%20Manga.lua) | ar | madara | ✅ works |
| [MangaHub](madara/%5BAR%5DMangaHub.lua) (NSFW) | ar | madara | ✅ works |
| [Niji Translations](madara/%5BAR%5DNiji%20Translations.lua) | ar | madara | ✅ works |
| [Yona Bar](madara/%5BAR%5DYona%20Bar.lua) (NSFW) | ar | madara | ✅ works |
| [آر هنتاي](madara/%5BAR%5Dآر%20هنتاي.lua) (NSFW) | ar | madara | ✅ works |
| [مانجا العاشق](madara/%5BAR%5Dمانجا%20العاشق.lua) | ar | madara | ✅ works |
| [AllPornComic](madara/%5BEN%5DAllPornComic.lua) (NSFW) | en | madara | ✅ works |
| [AP Comics](madara/%5BEN%5DAP%20Comics.lua) (NSFW) | en | madara | ✅ works |
| [Aster Scans](mangathemesia/%5BEN%5DAster%20Scans.lua) | en | mangathemesia | ✅ works |
| [Athrea Scans](mangathemesia/%5BEN%5DAthrea%20Scans.lua) | en | mangathemesia | ✅ works |
| [Bun Manga](madara/%5BEN%5DBun%20Manga.lua) | en | madara | ✅ works |
| [Cucumber Manga](madara/%5BEN%5DCucumber%20Manga.lua) (NSFW) | en | madara | ✅ works |
| [Decadence Scans](madara/%5BEN%5DDecadence%20Scans.lua) | en | madara | ✅ works |
| [GakaMangas](madara/%5BEN%5DGakaMangas.lua) | en | madara | ✅ works |
| [GEDE Comix](madara/%5BEN%5DGEDE%20Comix.lua) (NSFW) | en | madara | ✅ works |
| [Gourmet Scans](madara/%5BEN%5DGourmet%20Scans.lua) | en | madara | ✅ works |
| [Hentai1.io](madara/%5BEN%5DHentai1.io.lua) (NSFW) | en | madara | ✅ works |
| [HM2D](madara/%5BEN%5DHM2D.lua) (NSFW) | en | madara | ✅ works |
| [Hunlight Comics](madara/%5BEN%5DHunlight%20Comics.lua) | en | madara | ✅ works |
| [Jinmangas](madara/%5BEN%5DJinmangas.lua) | en | madara | ✅ works |
| [King of Shojo](mangathemesia/%5BEN%5DKing%20of%20Shojo.lua) | en | mangathemesia | ✅ works |
| [KSGroupScans](madara/%5BEN%5DKSGroupScans.lua) | en | madara | ✅ works |
| [LHTranslation](madara/%5BEN%5DLHTranslation.lua) | en | madara | ✅ works |
| [Lovesjane Scans](madara/%5BEN%5DLovesjane%20Scans.lua) | en | madara | ✅ works |
| [Manga District](madara/%5BEN%5DManga%20District.lua) | en | madara | ✅ works |
| [Manga Eclipse](madara/%5BEN%5DManga%20Eclipse.lua) | en | madara | ✅ works |
| [Mangaforfree.com](madara/%5BEN%5DMangaforfree.com.lua) (NSFW) | en | madara | ✅ works |
| [Mangafree](madara/%5BEN%5DMangafree.lua) (NSFW) | en | madara | ✅ works |
| [MangaHot](madara/%5BEN%5DMangaHot.lua) (NSFW) | en | madara | ✅ works |
| [MangaManiacs](madara/%5BEN%5DMangaManiacs.lua) (NSFW) | en | madara | ✅ works |
| [MangaOwl.io (unoriginal)](madara/%5BEN%5DMangaOwl.io%20(unoriginal).lua) | en | madara | ✅ works |
| [MangaPark.tv (unoriginal)](madara/%5BEN%5DMangaPark.tv%20(unoriginal).lua) (NSFW) | en | madara | ✅ works |
| [MangaRead.org](madara/%5BEN%5DMangaRead.org.lua) | en | madara | ✅ works |
| [Mangasushi](madara/%5BEN%5DMangasushi.lua) | en | madara | ✅ works |
| [Manhua Plus](madara/%5BEN%5DManhua%20Plus.lua) | en | madara | ✅ works |
| [ManhuaHot](madara/%5BEN%5DManhuaHot.lua) | en | madara | ✅ works |
| [Manhuanext](madara/%5BEN%5DManhuanext.lua) | en | madara | ✅ works |
| [Manhwa Reads](madara/%5BEN%5DManhwa%20Reads.lua) | en | madara | ✅ works |
| [Manhwatop](madara/%5BEN%5DManhwatop.lua) | en | madara | ✅ works |
| [OctopusManga](madara/%5BEN%5DOctopusManga.lua) (NSFW) | en | madara | ✅ works |
| [Orchisasia](madara/%5BEN%5DOrchisasia.lua) (NSFW) | en | madara | ✅ works |
| [Paritehaber](madara/%5BEN%5DParitehaber.lua) (NSFW) | en | madara | ✅ works |
| [Petrotechsociety](madara/%5BEN%5DPetrotechsociety.lua) (NSFW) | en | madara | ✅ works |
| [RokariComics](mangathemesia/%5BEN%5DRokariComics.lua) | en | mangathemesia | ✅ works |
| [Ruby Comics](madara/%5BEN%5DRuby%20Comics.lua) (NSFW) | en | madara | ✅ works |
| [SeraphicDeviltry](madara/%5BEN%5DSeraphicDeviltry.lua) (NSFW) | en | madara | ✅ works |
| [Sleepy Translations](madara/%5BEN%5DSleepy%20Translations.lua) | en | madara | ✅ works |
| [Toonizy](madara/%5BEN%5DToonizy.lua) | en | madara | ✅ works |
| [Top Manhua](madara/%5BEN%5DTop%20Manhua.lua) | en | madara | ✅ works |
| [TritiniaScans](madara/%5BEN%5DTritiniaScans.lua) | en | madara | ✅ works |
| [YakshaComics](madara/%5BEN%5DYakshaComics.lua) | en | madara | ✅ works |
| [ApollComics](madara/%5BES%5DApollComics.lua) (NSFW) | es | madara | ✅ works |
| [Inventario Oculto](madara/%5BES%5DInventario%20Oculto.lua) | es | madara | ✅ works |
| [Marmota](madara/%5BES%5DMarmota.lua) | es | madara | ✅ works |
| [Ragnarok Scanlation](madara/%5BES%5DRagnarok%20Scanlation.lua) | es | madara | ✅ works |
| [SeraphicDeviltry](madara/%5BES%5DSeraphicDeviltry.lua) (NSFW) | es | madara | ✅ works |
| [TopComicPorno](madara/%5BES%5DTopComicPorno.lua) (NSFW) | es | madara | ✅ works |
| [Hentai-Scantrad](madara/%5BFR%5DHentai-Scantrad.lua) (NSFW) | fr | madara | ✅ works |
| [Kanzenin](mangathemesia/%5BID%5DKanzenin.lua) (NSFW) | id | mangathemesia | ✅ works |
| [KlikManga](madara/%5BID%5DKlikManga.lua) | id | madara | ✅ works |
| [Komik Dewasa Art](mangathemesia/%5BID%5DKomik%20Dewasa%20Art.lua) (NSFW) | id | mangathemesia | ✅ works |
| [Komik Station](mangathemesia/%5BID%5DKomik%20Station.lua) | id | mangathemesia | ✅ works |
| [AnimeShinigami](madara/%5BIT%5DAnimeShinigami.lua) | it | madara | ✅ works |
| [Shinobi Scans](madara/%5BIT%5DShinobi%20Scans.lua) | it | madara | ✅ works |
| [Kmansin09](madara/%5BJP%5DKmansin09.lua) | ja | madara | ✅ works |
| [망가24](madara/%5BKR%5D망가24.lua) (NSFW) | ko | madara | ✅ works |
| [Arthur Scan](madara/%5BBR%5DArthur%20Scan.lua) | pt-BR | madara | ✅ works |
| [Boruto Explorer](madara/%5BBR%5DBoruto%20Explorer.lua) | pt-BR | madara | ✅ works |
| [Café com Yaoi](madara/%5BBR%5DCafé%20com%20Yaoi.lua) | pt-BR | madara | ✅ works |
| [Coven Scan](madara/%5BBR%5DCoven%20Scan.lua) (NSFW) | pt-BR | madara | ✅ works |
| [Euphoria Scan](madara/%5BBR%5DEuphoria%20Scan.lua) (NSFW) | pt-BR | madara | ✅ works |
| [Hentai Teca](madara/%5BBR%5DHentai%20Teca.lua) (NSFW) | pt-BR | madara | ✅ works |
| [Hot Cabaret Scan](madara/%5BBR%5DHot%20Cabaret%20Scan.lua) | pt-BR | madara | ✅ works |
| [Inkapk](madara/%5BBR%5DInkapk.lua) (NSFW) | pt-BR | madara | ✅ works |
| [Kami Sama Explorer](madara/%5BBR%5DKami%20Sama%20Explorer.lua) | pt-BR | madara | ✅ works |
| [Monte Tai](madara/%5BBR%5DMonte%20Tai.lua) | pt-BR | madara | ✅ works |
| [Tsundoku Traduções](mangathemesia/%5BBR%5DTsundoku%20Traduções.lua) | pt-BR | mangathemesia | ✅ works |
| [Yuri on Air](madara/%5BBR%5DYuri%20on%20Air.lua) | pt-BR | madara | ✅ works |
| [Cat300](madara/%5BTH%5DCat300.lua) (NSFW) | th | madara | ✅ works |
| [Doujinx-H](madara/%5BTH%5DDoujinx-H.lua) (NSFW) | th | madara | ✅ works |
| [DoujinZa](madara/%5BTH%5DDoujinZa.lua) (NSFW) | th | madara | ✅ works |
| [Fin Manga](mangathemesia/%5BTH%5DFin%20Manga.lua) | th | mangathemesia | ✅ works |
| [God-Doujin](mangathemesia/%5BTH%5DGod-Doujin.lua) (NSFW) | th | mangathemesia | ✅ works |
| [MangaKimi](mangathemesia/%5BTH%5DMangaKimi.lua) | th | mangathemesia | ✅ works |
| [Anikiga](madara/%5BTR%5DAnikiga.lua) | tr | madara | ✅ works |
| [DiamondFansub](madara/%5BTR%5DDiamondFansub.lua) | tr | madara | ✅ works |
| [GhosToon](madara/%5BTR%5DGhosToon.lua) | tr | madara | ✅ works |
| [MangaWOW](madara/%5BTR%5DMangaWOW.lua) | tr | madara | ✅ works |
| [Minda Fansub](madara/%5BTR%5DMinda%20Fansub.lua) (NSFW) | tr | madara | ✅ works |
| [SummerToon](mangathemesia/%5BTR%5DSummerToon.lua) | tr | mangathemesia | ✅ works |
| [TonizuToon](madara/%5BTR%5DTonizuToon.lua) | tr | madara | ✅ works |
| [Tortuga Ceviri](madara/%5BTR%5DTortuga%20Ceviri.lua) | tr | madara | ✅ works |
| [Türkçe Manga Oku](madara/%5BTR%5DTürkçe%20Manga%20Oku.lua) | tr | madara | ✅ works |
| [Webtoonia](madara/%5BTR%5DWebtoonia.lua) (NSFW) | tr | madara | ✅ works |
| [Roads Team](madara/%5BVI%5DRoads%20Team.lua) (NSFW) | vi | madara | ✅ works |
| [AllPornComics.co](madara/%5BDF%5DAllPornComics.co.lua) (NSFW) | all | madara | ❌ no chapters found |
| [Lector Hentai](mangathemesia/%5BDF%5DLector%20Hentai.lua) (NSFW) | all | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Manhwa-raw](madara/%5BDF%5DManhwa-raw.lua) (NSFW) | all | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Miau Scan](mangathemesia/%5BDF%5DMiau%20Scan.lua) | all | mangathemesia | ❌ failed |
| [Anyone Manga](madara/%5BAR%5DAnyone%20Manga.lua) | ar | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Arabtaku](mangathemesia/%5BAR%5DArabtaku.lua) (NSFW) | ar | mangathemesia | ❌ failed |
| [Empire Webtoon](madara/%5BAR%5DEmpire%20Webtoon.lua) (NSFW) | ar | madara | ❌ no chapters found |
| [Fastest Manga](madara/%5BAR%5DFastest%20Manga.lua) | ar | madara | ❌ failed |
| [Goon Scans](mangathemesia/%5BAR%5DGoon%20Scans.lua) (NSFW) | ar | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Hijala](mangathemesia/%5BAR%5DHijala.lua) | ar | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Lava Scans](mangathemesia/%5BAR%5DLava%20Scans.lua) | ar | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Manga Starz](madara/%5BAR%5DManga%20Starz.lua) | ar | madara | ❌ no chapters found |
| [MangaLionz](madara/%5BAR%5DMangaLionz.lua) | ar | madara | ❌ no chapters found |
| [MangaSpark](madara/%5BAR%5DMangaSpark.lua) | ar | madara | ❌ no chapters found |
| [Paradise BL](madara/%5BAR%5DParadise%20BL.lua) (NSFW) | ar | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [أريا مانجا](mangathemesia/%5BAR%5Dأريا%20مانجا.lua) | ar | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [شبكة كونان العربية](madara/%5BAR%5Dشبكة%20كونان%20العربية.lua) | ar | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [مانجا ليك](madara/%5BAR%5Dمانجا%20ليك.lua) | ar | madara | ❌ no chapters found |
| [مانجا لينك](madara/%5BAR%5Dمانجا%20لينك.lua) | ar | madara | ❌ no chapters found |
| [Evil production](mangathemesia/%5BCS%5DEvil%20production.lua) (NSFW) | cs | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Akaza Scans](mangathemesia/%5BEN%5DAkaza%20Scans.lua) | en | mangathemesia | ❌ pages are WebP, which NOBORU can't show |
| [AllPornComic.io](madara/%5BEN%5DAllPornComic.io.lua) (NSFW) | en | madara | ❌ pages are WebP, which NOBORU can't show |
| [Aqua Manga](madara/%5BEN%5DAqua%20Manga.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Arena Scans](mangathemesia/%5BEN%5DArena%20Scans.lua) | en | mangathemesia | ❌ failed |
| [Battle In 5 Seconds After Meeting](madara/%5BEN%5DBattle%20In%205%20Seconds%20After%20Meeting.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Borat Scans](madara/%5BEN%5DBorat%20Scans.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [BrainRotComics](madara/%5BEN%5DBrainRotComics.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [CartoonPorn](madara/%5BEN%5DCartoonPorn.lua) (NSFW) | en | madara | ❌ no pages found |
| [Cocomic](madara/%5BEN%5DCocomic.lua) | en | madara | ❌ no pages found |
| [Comic Asura](mangathemesia/%5BEN%5DComic%20Asura.lua) | en | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [DragonTea](madara/%5BEN%5DDragonTea.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Ero18x](madara/%5BEN%5DEro18x.lua) (NSFW) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Eva Scans](mangathemesia/%5BEN%5DEva%20Scans.lua) | en | mangathemesia | ❌ failed |
| [Fastest Manga](madara/%5BEN%5DFastest%20Manga.lua) | en | madara | ❌ failed |
| [Frieren Online](madara/%5BEN%5DFrieren%20Online.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [GalaxyDegenScans](madara/%5BEN%5DGalaxyDegenScans.lua) | en | madara | ❌ pages are WebP, which NOBORU can't show |
| [Hentai Desi](mangathemesia/%5BEN%5DHentai%20Desi.lua) (NSFW) | en | mangathemesia | ❌ failed |
| [Hentai4Free](madara/%5BEN%5DHentai4Free.lua) (NSFW) | en | madara | ❌ no pages found |
| [HentaiDeck](mangathemesia/%5BEN%5DHentaiDeck.lua) (NSFW) | en | mangathemesia | ❌ failed |
| [HentaiXComic](madara/%5BEN%5DHentaiXComic.lua) (NSFW) | en | madara | ❌ pages are WebP, which NOBORU can't show |
| [HentaiXDickgirl](madara/%5BEN%5DHentaiXDickgirl.lua) (NSFW) | en | madara | ❌ pages are WebP, which NOBORU can't show |
| [HentaiXYuri](madara/%5BEN%5DHentaiXYuri.lua) (NSFW) | en | madara | ❌ pages are WebP, which NOBORU can't show |
| [KaliScan.org (unoriginal)](madara/%5BEN%5DKaliScan.org%20(unoriginal).lua) | en | madara | ❌ failed |
| [Kensscan](madara/%5BEN%5DKensscan.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Kissmanga.in](madara/%5BEN%5DKissmanga.in.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [KokoMangas](madara/%5BEN%5DKokoMangas.lua) | en | madara | ❌ pages are WebP, which NOBORU can't show |
| [Lagoon Scans](mangathemesia/%5BEN%5DLagoon%20Scans.lua) | en | mangathemesia | ❌ failed |
| [Lgbtics](madara/%5BEN%5DLgbtics.lua) (NSFW) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Lily Manga](madara/%5BEN%5DLily%20Manga.lua) | en | madara | ❌ pages are WebP, which NOBORU can't show |
| [LinkManga](madara/%5BEN%5DLinkManga.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Madara Scans](mangathemesia/%5BEN%5DMadara%20Scans.lua) | en | mangathemesia | ❌ failed |
| [MadaraDex](madara/%5BEN%5DMadaraDex.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Manga 18x](madara/%5BEN%5DManga%2018x.lua) (NSFW) | en | madara | ❌ failed |
| [Manga Trend](mangathemesia/%5BEN%5DManga%20Trend.lua) | en | mangathemesia | ❌ failed |
| [Manga18Free](madara/%5BEN%5DManga18Free.lua) (NSFW) | en | madara | ❌ no chapters found |
| [MangaGG](madara/%5BEN%5DMangaGG.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [ManhuaUS](madara/%5BEN%5DManhuaUS.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Manhwa Comics](madara/%5BEN%5DManhwa%20Comics.lua) (NSFW) | en | madara | ❌ failed |
| [Manhwa Toon](madara/%5BEN%5DManhwa%20Toon.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Manhwa18.today](madara/%5BEN%5DManhwa18.today.lua) (NSFW) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Manhwa68](madara/%5BEN%5DManhwa68.lua) (NSFW) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [ManhwaDen](madara/%5BEN%5DManhwaDen.lua) (NSFW) | en | madara | ❌ no pages found |
| [ManhwaHub.to](madara/%5BEN%5DManhwaHub.to.lua) (NSFW) | en | madara | ❌ pages are WebP, which NOBORU can't show |
| [NovelCrow](madara/%5BEN%5DNovelCrow.lua) (NSFW) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Pornhwaz](madara/%5BEN%5DPornhwaz.lua) (NSFW) | en | madara | ❌ pages are WebP, which NOBORU can't show |
| [Rackus](mangathemesia/%5BEN%5DRackus.lua) | en | mangathemesia | ❌ pages are WebP, which NOBORU can't show |
| [Rage Scans](mangathemesia/%5BEN%5DRage%20Scans.lua) | en | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Raven Scans](mangathemesia/%5BEN%5DRaven%20Scans.lua) | en | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Rizz Comic](mangathemesia/%5BEN%5DRizz%20Comic.lua) | en | mangathemesia | ❌ pages are WebP, which NOBORU can't show |
| [Rose Squad Scans](madara/%5BEN%5DRose%20Squad%20Scans.lua) (NSFW) | en | madara | ❌ no pages found |
| [S2Manga](madara/%5BEN%5DS2Manga.lua) | en | madara | ❌ failed |
| [Scythe Scans](mangathemesia/%5BEN%5DScythe%20Scans.lua) | en | mangathemesia | ❌ failed |
| [Setsu Scans](madara/%5BEN%5DSetsu%20Scans.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Thunder Scans](mangathemesia/%5BEN%5DThunder%20Scans.lua) | en | mangathemesia | ❌ failed |
| [ToonGod](madara/%5BEN%5DToonGod.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Toonily](madara/%5BEN%5DToonily.lua) | en | madara | ❌ pages are WebP, which NOBORU can't show |
| [TopManhua.fan](madara/%5BEN%5DTopManhua.fan.lua) | en | madara | ❌ pages are WebP, which NOBORU can't show |
| [Violet Scans](mangathemesia/%5BEN%5DViolet%20Scans.lua) | en | mangathemesia | ❌ failed |
| [WebtoonScan](madara/%5BEN%5DWebtoonScan.lua) (NSFW) | en | madara | ❌ pages are WebP, which NOBORU can't show |
| [WebtoonXYZ](madara/%5BEN%5DWebtoonXYZ.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Wildtoon](mangathemesia/%5BEN%5DWildtoon.lua) (NSFW) | en | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [WuxiaWorld](madara/%5BEN%5DWuxiaWorld.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Yaoihub](madara/%5BEN%5DYaoihub.lua) (NSFW) | en | madara | ❌ pages are WebP, which NOBORU can't show |
| [YaoiScan](madara/%5BEN%5DYaoiScan.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Zazamanga](madara/%5BEN%5DZazamanga.lua) | en | madara | ❌ pages are WebP, which NOBORU can't show |
| [Zinmanga](madara/%5BEN%5DZinmanga.lua) | en | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Asia Lotus](mangathemesia/%5BES%5DAsia%20Lotus.lua) (NSFW) | es | mangathemesia | ❌ failed |
| [BarManga](madara/%5BES%5DBarManga.lua) | es | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Bega Translation](madara/%5BES%5DBega%20Translation.lua) | es | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Bloom Scans](mangathemesia/%5BES%5DBloom%20Scans.lua) | es | mangathemesia | ❌ no chapters found |
| [BokugenTranslation](mangathemesia/%5BES%5DBokugenTranslation.lua) | es | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Bymichi Scan](mangathemesia/%5BES%5DBymichi%20Scan.lua) (NSFW) | es | mangathemesia | ❌ failed |
| [Cerberus Series](mangathemesia/%5BES%5DCerberus%20Series.lua) | es | mangathemesia | ❌ failed |
| [DoujinsHell](madara/%5BES%5DDoujinsHell.lua) (NSFW) | es | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [DragonTranslation.org](madara/%5BES%5DDragonTranslation.org.lua) | es | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Hades no Fansub](madara/%5BES%5DHades%20no%20Fansub.lua) | es | madara | ❌ pages are WebP, which NOBORU can't show |
| [House Of Otakus](madara/%5BES%5DHouse%20Of%20Otakus.lua) | es | madara | ❌ pages are WebP, which NOBORU can't show |
| [InfraFandub](madara/%5BES%5DInfraFandub.lua) | es | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Inmortal Scan](madara/%5BES%5DInmortal%20Scan.lua) | es | madara | ❌ pages are WebP, which NOBORU can't show |
| [Kazoku Den](madara/%5BES%5DKazoku%20Den.lua) | es | madara | ❌ pages are WebP, which NOBORU can't show |
| [Manga  TV](mangathemesia/%5BES%5DManga%20TV.lua) | es | mangathemesia | ❌ failed |
| [Mangas No Sekai](madara/%5BES%5DMangas%20No%20Sekai.lua) | es | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Manhwa-Latino](madara/%5BES%5DManhwa-Latino.lua) | es | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Monopoly Scan](madara/%5BES%5DMonopoly%20Scan.lua) | es | madara | ❌ failed |
| [Mundo Manhwa](madara/%5BES%5DMundo%20Manhwa.lua) (NSFW) | es | madara | ❌ failed |
| [NekoScans](mangathemesia/%5BES%5DNekoScans.lua) | es | mangathemesia | ❌ failed |
| [Rakuen Translations](mangathemesia/%5BES%5DRakuen%20Translations.lua) | es | mangathemesia | ❌ failed |
| [RichtoScan](madara/%5BES%5DRichtoScan.lua) | es | madara | ❌ pages are WebP, which NOBORU can't show |
| [Taurus Fansub](madara/%5BES%5DTaurus%20Fansub.lua) | es | madara | ❌ pages are WebP, which NOBORU can't show |
| [Toon-es](madara/%5BES%5DToon-es.lua) (NSFW) | es | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [TopComicPorno.net](madara/%5BES%5DTopComicPorno.net.lua) (NSFW) | es | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Uchuujin Projects](mangathemesia/%5BES%5DUchuujin%20Projects.lua) | es | mangathemesia | ❌ failed |
| [UnderTranslations](mangathemesia/%5BES%5DUnderTranslations.lua) | es | mangathemesia | ❌ failed |
| [Ver Manhwas](madara/%5BES%5DVer%20Manhwas.lua) (NSFW) | es | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Yuri-Online](madara/%5BES%5DYuri-Online.lua) | es | madara | ❌ no chapters found |
| [HentaiZone](madara/%5BFR%5DHentaiZone.lua) (NSFW) | fr | madara | ❌ no chapters found |
| [Lelmanga](mangathemesia/%5BFR%5DLelmanga.lua) | fr | mangathemesia | ❌ failed |
| [Ma Brute](madara/%5BFR%5DMa%20Brute.lua) (NSFW) | fr | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Manga-Scantrad](madara/%5BFR%5DManga-Scantrad.lua) | fr | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [MangaHub.fr](madara/%5BFR%5DMangaHub.fr.lua) | fr | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Pantheon Scan](madara/%5BFR%5DPantheon%20Scan.lua) | fr | madara | ❌ no chapters found |
| [Sushi-Scan](mangathemesia/%5BFR%5DSushi-Scan.lua) | fr | mangathemesia | ❌ failed |
| [Toon FR](madara/%5BFR%5DToon%20FR.lua) (NSFW) | fr | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [APKOMIK](mangathemesia/%5BID%5DAPKOMIK.lua) | id | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Astral Scans](mangathemesia/%5BID%5DAstral%20Scans.lua) (NSFW) | id | mangathemesia | ❌ no chapters found |
| [Dojing.net](mangathemesia/%5BID%5DDojing.net.lua) (NSFW) | id | mangathemesia | ❌ failed |
| [Doujinku](mangathemesia/%5BID%5DDoujinku.lua) (NSFW) | id | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Izanami Scans](mangathemesia/%5BID%5DIzanami%20Scans.lua) | id | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Kombatch](mangathemesia/%5BID%5DKombatch.lua) (NSFW) | id | mangathemesia | ❌ failed |
| [Komik Dewasak](mangathemesia/%5BID%5DKomik%20Dewasak.lua) (NSFW) | id | mangathemesia | ❌ failed |
| [Komikindo](mangathemesia/%5BID%5DKomikindo.lua) (NSFW) | id | mangathemesia | ❌ failed |
| [Komikmu](mangathemesia/%5BID%5DKomikmu.lua) (NSFW) | id | mangathemesia | ❌ failed |
| [Komiktap](mangathemesia/%5BID%5DKomiktap.lua) (NSFW) | id | mangathemesia | ❌ failed |
| [KumaPoi](mangathemesia/%5BID%5DKumaPoi.lua) (NSFW) | id | mangathemesia | ❌ failed |
| [Kuro Manga](mangathemesia/%5BID%5DKuro%20Manga.lua) | id | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Luvyaa](mangathemesia/%5BID%5DLuvyaa.lua) | id | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Manga Can](mangathemesia/%5BID%5DManga%20Can.lua) | id | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Mangasusu](mangathemesia/%5BID%5DMangasusu.lua) (NSFW) | id | mangathemesia | ❌ failed |
| [Manhwa List](mangathemesia/%5BID%5DManhwa%20List.lua) | id | mangathemesia | ❌ failed |
| [ManhwaDesu](mangathemesia/%5BID%5DManhwaDesu.lua) (NSFW) | id | mangathemesia | ❌ failed |
| [ManhwaLand.baby (unoriginal)](mangathemesia/%5BID%5DManhwaLand.baby%20(unoriginal).lua) (NSFW) | id | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Mihentai](mangathemesia/%5BID%5DMihentai.lua) (NSFW) | id | mangathemesia | ❌ failed |
| [Ngomik (unoriginal)](mangathemesia/%5BID%5DNgomik%20(unoriginal).lua) | id | mangathemesia | ❌ failed |
| [Noromax](mangathemesia/%5BID%5DNoromax.lua) | id | mangathemesia | ❌ failed |
| [Ota Scans](madara/%5BID%5DOta%20Scans.lua) | id | madara | ❌ no pages found |
| [Rosyscans](mangathemesia/%5BID%5DRosyscans.lua) | id | mangathemesia | ❌ failed |
| [Sasangeyou](mangathemesia/%5BID%5DSasangeyou.lua) (NSFW) | id | mangathemesia | ❌ failed |
| [Sekte Doujin](mangathemesia/%5BID%5DSekte%20Doujin.lua) (NSFW) | id | mangathemesia | ❌ failed |
| [Walpurgi Scan](mangathemesia/%5BIT%5DWalpurgi%20Scan.lua) | it | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [GoodToon](madara/%5BKR%5DGoodToon.lua) | ko | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Acervo Hentai](madara/%5BBR%5DAcervo%20Hentai.lua) (NSFW) | pt-BR | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Amuy](madara/%5BBR%5DAmuy.lua) | pt-BR | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Black Paradise](madara/%5BBR%5DBlack%20Paradise.lua) (NSFW) | pt-BR | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Fleur Blanche](madara/%5BBR%5DFleur%20Blanche.lua) (NSFW) | pt-BR | madara | ❌ pages are WebP, which NOBORU can't show |
| [FlowerManga.net](madara/%5BBR%5DFlowerManga.net.lua) | pt-BR | madara | ❌ no chapters found |
| [Hanami Heaven](madara/%5BBR%5DHanami%20Heaven.lua) (NSFW) | pt-BR | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Hentai Teca.net](madara/%5BBR%5DHentai%20Teca.net.lua) (NSFW) | pt-BR | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Hunters Scan](madara/%5BBR%5DHunters%20Scan.lua) | pt-BR | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Little Tyrant](madara/%5BBR%5DLittle%20Tyrant.lua) | pt-BR | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Manga Livre.to](madara/%5BBR%5DManga%20Livre.to.lua) | pt-BR | madara | ❌ pages are WebP, which NOBORU can't show |
| [MiniTwo Scan](madara/%5BBR%5DMiniTwo%20Scan.lua) | pt-BR | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [MR Tenzus](madara/%5BBR%5DMR%20Tenzus.lua) (NSFW) | pt-BR | madara | ❌ failed |
| [Nebulosa Scan](madara/%5BBR%5DNebulosa%20Scan.lua) | pt-BR | madara | ❌ pages are WebP, which NOBORU can't show |
| [Ninja Scan](madara/%5BBR%5DNinja%20Scan.lua) | pt-BR | madara | ❌ pages are WebP, which NOBORU can't show |
| [Nocturne Summer](madara/%5BBR%5DNocturne%20Summer.lua) | pt-BR | madara | ❌ no pages found |
| [Pink Sea Unicorn](madara/%5BBR%5DPink%20Sea%20Unicorn.lua) (NSFW) | pt-BR | madara | ❌ no chapters found |
| [Portal Yaoi](madara/%5BBR%5DPortal%20Yaoi.lua) (NSFW) | pt-BR | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Starlight Scan](mangathemesia/%5BBR%5DStarlight%20Scan.lua) (NSFW) | pt-BR | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Tankou Hentai](madara/%5BBR%5DTankou%20Hentai.lua) (NSFW) | pt-BR | madara | ❌ pages are WebP, which NOBORU can't show |
| [Tia Manhwa](madara/%5BBR%5DTia%20Manhwa.lua) (NSFW) | pt-BR | madara | ❌ pages are WebP, which NOBORU can't show |
| [Yaoi Fan Club](madara/%5BBR%5DYaoi%20Fan%20Club.lua) | pt-BR | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [108Read](mangathemesia/%5BTH%5D108Read.lua) (NSFW) | th | mangathemesia | ❌ failed |
| [1668Manga](mangathemesia/%5BTH%5D1668Manga.lua) | th | mangathemesia | ❌ failed |
| [Doodmanga](madara/%5BTH%5DDoodmanga.lua) | th | madara | ❌ no pages found |
| [Doujin Moon](mangathemesia/%5BTH%5DDoujin%20Moon.lua) (NSFW) | th | mangathemesia | ❌ failed |
| [Doujin-Lc](madara/%5BTH%5DDoujin-Lc.lua) (NSFW) | th | madara | ❌ no pages found |
| [Doujin69](mangathemesia/%5BTH%5DDoujin69.lua) (NSFW) | th | mangathemesia | ❌ failed |
| [Ecchi-Doujin](mangathemesia/%5BTH%5DEcchi-Doujin.lua) (NSFW) | th | mangathemesia | ❌ failed |
| [Flash-Manga](mangathemesia/%5BTH%5DFlash-Manga.lua) | th | mangathemesia | ❌ failed |
| [Go Manga](mangathemesia/%5BTH%5DGo%20Manga.lua) | th | mangathemesia | ❌ failed |
| [GodhMan](mangathemesia/%5BTH%5DGodhMan.lua) (NSFW) | th | mangathemesia | ❌ failed |
| [Inu Manga](mangathemesia/%5BTH%5DInu%20Manga.lua) | th | mangathemesia | ❌ failed |
| [Manga-Lc](madara/%5BTH%5DManga-Lc.lua) | th | madara | ❌ no pages found |
| [Manga-Neko](mangathemesia/%5BTH%5DManga-Neko.lua) | th | mangathemesia | ❌ failed |
| [MangaIsekaiThai](madara/%5BTH%5DMangaIsekaiThai.lua) | th | madara | ❌ no pages found |
| [Mangastep](mangathemesia/%5BTH%5DMangastep.lua) | th | mangathemesia | ❌ failed |
| [ManhuaBug](madara/%5BTH%5DManhuaBug.lua) | th | madara | ❌ no pages found |
| [ManhuaThai](madara/%5BTH%5DManhuaThai.lua) | th | madara | ❌ no pages found |
| [ManhwaBreakup](madara/%5BTH%5DManhwaBreakup.lua) | th | madara | ❌ no pages found |
| [NTR-Manga](mangathemesia/%5BTH%5DNTR-Manga.lua) (NSFW) | th | mangathemesia | ❌ failed |
| [ReaperTrans](mangathemesia/%5BTH%5DReaperTrans.lua) | th | mangathemesia | ❌ failed |
| [SingManga](mangathemesia/%5BTH%5DSingManga.lua) | th | mangathemesia | ❌ failed |
| [Slow Manga](mangathemesia/%5BTH%5DSlow%20Manga.lua) | th | mangathemesia | ❌ failed |
| [Speed Manga](mangathemesia/%5BTH%5DSpeed%20Manga.lua) | th | mangathemesia | ❌ failed |
| [Tanuki-Manga](mangathemesia/%5BTH%5DTanuki-Manga.lua) | th | mangathemesia | ❌ failed |
| [ThaiManga](mangathemesia/%5BTH%5DThaiManga.lua) | th | mangathemesia | ❌ failed |
| [ToomTam-Manga](mangathemesia/%5BTH%5DToomTam-Manga.lua) | th | mangathemesia | ❌ failed |
| [ToonHunter](mangathemesia/%5BTH%5DToonHunter.lua) (NSFW) | th | mangathemesia | ❌ failed |
| [สดใสเมะ](mangathemesia/%5BTH%5Dสดใสเมะ.lua) | th | mangathemesia | ❌ failed |
| [Amanga Planet](mangathemesia/%5BTR%5DAmanga%20Planet.lua) | tr | mangathemesia | ❌ failed |
| [Arcura Fansub](mangathemesia/%5BTR%5DArcura%20Fansub.lua) | tr | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Averis Fansub](madara/%5BTR%5DAveris%20Fansub.lua) (NSFW) | tr | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Fastest Manga](madara/%5BTR%5DFastest%20Manga.lua) | tr | madara | ❌ failed |
| [gafeland](mangathemesia/%5BTR%5Dgafeland.lua) | tr | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Gaiatoon](mangathemesia/%5BTR%5DGaiatoon.lua) | tr | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Hayalistic](madara/%5BTR%5DHayalistic.lua) | tr | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Koreli Scans](mangathemesia/%5BTR%5DKoreli%20Scans.lua) | tr | mangathemesia | ❌ failed |
| [Kuroi Manga](madara/%5BTR%5DKuroi%20Manga.lua) (NSFW) | tr | madara | ❌ no pages found |
| [Lavinia Fansub](madara/%5BTR%5DLavinia%20Fansub.lua) (NSFW) | tr | madara | ❌ no pages found |
| [Luna Scans](madara/%5BTR%5DLuna%20Scans.lua) (NSFW) | tr | madara | ❌ no chapters found |
| [Manga Kusu](mangathemesia/%5BTR%5DManga%20Kusu.lua) | tr | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [MangaTilkisi](madara/%5BTR%5DMangaTilkisi.lua) | tr | madara | ❌ pages are WebP, which NOBORU can't show |
| [Merlin Manga](madara/%5BTR%5DMerlin%20Manga.lua) | tr | madara | ❌ pages are WebP, which NOBORU can't show |
| [MilaSub](madara/%5BTR%5DMilaSub.lua) | tr | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Moon Daisy Scans](mangathemesia/%5BTR%5DMoon%20Daisy%20Scans.lua) (NSFW) | tr | mangathemesia | ❌ failed |
| [Nirvana Manga](mangathemesia/%5BTR%5DNirvana%20Manga.lua) | tr | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Nivera Fansub](madara/%5BTR%5DNivera%20Fansub.lua) | tr | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Nona Fansub](madara/%5BTR%5DNona%20Fansub.lua) | tr | madara | ❌ no pages found |
| [Opiatoon](madara/%5BTR%5DOpiatoon.lua) (NSFW) | tr | madara | ❌ no pages found |
| [Outcats Scans](madara/%5BTR%5DOutcats%20Scans.lua) (NSFW) | tr | madara | ❌ no pages found |
| [Pati Manga](mangathemesia/%5BTR%5DPati%20Manga.lua) | tr | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Raindrop Fansub](mangathemesia/%5BTR%5DRaindrop%20Fansub.lua) | tr | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Rüya Manga](madara/%5BTR%5DRüya%20Manga.lua) | tr | madara | ❌ failed |
| [Saç Güzellik](madara/%5BTR%5DSaç%20Güzellik.lua) | tr | madara | ❌ no pages found |
| [Serein Scan](mangathemesia/%5BTR%5DSerein%20Scan.lua) | tr | mangathemesia | ❌ failed |
| [Shijie Scans](mangathemesia/%5BTR%5DShijie%20Scans.lua) | tr | mangathemesia | ❌ failed |
| [Stray Fansub](mangathemesia/%5BTR%5DStray%20Fansub.lua) (NSFW) | tr | mangathemesia | ❌ failed |
| [Tarot Scans](madara/%5BTR%5DTarot%20Scans.lua) | tr | madara | ❌ failed |
| [Webtoon Hatti](madara/%5BTR%5DWebtoon%20Hatti.lua) | tr | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Yaoi Flix](madara/%5BTR%5DYaoi%20Flix.lua) (NSFW) | tr | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Yaoi Manga Oku](madara/%5BTR%5DYaoi%20Manga%20Oku.lua) (NSFW) | tr | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Zenith Scans](mangathemesia/%5BTR%5DZenith%20Scans.lua) | tr | mangathemesia | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [Mangarama](madara/%5BUK%5DMangarama.lua) | uk | madara | ❌ no pages found |
| [CBHentai](madara/%5BVI%5DCBHentai.lua) (NSFW) | vi | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [HongTraTeam](madara/%5BVI%5DHongTraTeam.lua) | vi | madara | ❌ no chapters found |
| [Jelly Comics](madara/%5BVI%5DJelly%20Comics.lua) (NSFW) | vi | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [QuaDaoCute](madara/%5BVI%5DQuaDaoCute.lua) | vi | madara | ❌ no chapters found |
| [Rùa Hấp Chanh Dây](madara/%5BVI%5DRùa%20Hấp%20Chanh%20Dây.lua) | vi | madara | ❌ pages are WebP, which NOBORU can't show |
| [TruyenTini](madara/%5BVI%5DTruyenTini.lua) | vi | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
| [TruyenTuoiTho](madara/%5BVI%5DTruyenTuoiTho.lua) | vi | madara | ❌ no pages found |
| [Truyện tranh đam mỹ](madara/%5BVI%5DTruyện%20tranh%20đam%20mỹ.lua) (NSFW) | vi | madara | ❌ pages are WebP, which NOBORU can't show |
| [巴卡漫画](madara/%5BCN%5D巴卡漫画.lua) (NSFW) | zh | madara | ❌ no manga in popular or latest lists (site down, blocked by Cloudflare, or layout changed) |
