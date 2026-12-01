# Parsers generated from keiyoushi

These parsers are generated automatically from [keiyoushi/extensions-source@11934d7](https://github.com/keiyoushi/extensions-source/tree/11934d773d5c155653f49e7a80a8dfd02bcbaf55) by the
`Sync keiyoushi parsers` workflow (`.github/workflows/sync-keiyoushi.yml`). Don't edit them by hand;
change `tools/templates/` instead, or exclude a site in `tools/overrides.json`.

Only sites built on a shared site theme with a Lua port in `tools/templates/` are converted
(currently Madara, MangaThemesia and ZeistManga): sites on one theme share a layout, so one
port covers all of them. Other keiyoushi extensions are custom Kotlin code and can't be
converted automatically.

Last checked 2026-12-01: **189 of 379** parsers loaded a chapter image in the live test.

## Install

Copy the `.lua` files you want from [`working/`](working) (the ones that passed) to
`ux0:data/noboru/parsers/` and restart NOBORU. Every parser is also in `madara/` and
`mangathemesia/`, including ones that failed the test.

Known limits: sites behind Cloudflare checks, sites that need a login and sites whose pages
are encrypted won't work. NOBORU can't show WebP images, so for sites the test finds serving
WebP, images are fetched through the [wsrv.nl](https://wsrv.nl) image service, which converts
them to JPEG (set `"webpProxy": false` in `tools/overrides.json` to turn that off). Some
image servers refuse it, so those sites still fail.

## Status

| Parser | Language | Theme | Status |
| --- | --- | --- | --- |
| [Grabber Zone](madara/%5BDF%5DGrabber%20Zone.lua) | all | madara | ✅ works |
| [Hentai20.ink (unoriginal)](madara/%5BDF%5DHentai20.ink%20(unoriginal).lua) (NSFW) | all | madara | ✅ works |
| [MangaCrazy](madara/%5BDF%5DMangaCrazy.lua) (NSFW) | all | madara | ✅ works |
| [MangaForFree.net](madara/%5BDF%5DMangaForFree.net.lua) (NSFW) | all | madara | ✅ works |
| [ManhwaClub.net](madara/%5BDF%5DManhwaClub.net.lua) (NSFW) | all | madara | ✅ works |
| [Miau Scan](mangathemesia/%5BDF%5DMiau%20Scan.lua) | all | mangathemesia | ✅ works |
| [nHentai Yaoi](madara/%5BDF%5DnHentai%20Yaoi.lua) (NSFW) | all | madara | ✅ works |
| [Arabtaku](mangathemesia/%5BAR%5DArabtaku.lua) (NSFW) | ar | mangathemesia | ✅ works |
| [ArbxComix](madara/%5BAR%5DArbxComix.lua) (NSFW) | ar | madara | ✅ works |
| [Hizo Manga](madara/%5BAR%5DHizo%20Manga.lua) | ar | madara | ✅ works |
| [Loner Translations](zeistmanga/%5BAR%5DLoner%20Translations.lua) | ar | zeistmanga | ✅ works |
| [Manga Ai Land](zeistmanga/%5BAR%5DManga%20Ai%20Land.lua) | ar | zeistmanga | ✅ works |
| [MangaHub](madara/%5BAR%5DMangaHub.lua) (NSFW) | ar | madara | ✅ works |
| [Manhatok](zeistmanga/%5BAR%5DManhatok.lua) | ar | zeistmanga | ✅ works |
| [Niji Translations](madara/%5BAR%5DNiji%20Translations.lua) | ar | madara | ✅ works |
| [Yokai](zeistmanga/%5BAR%5DYokai.lua) | ar | zeistmanga | ✅ works |
| [Yuri Moon Sub](zeistmanga/%5BAR%5DYuri%20Moon%20Sub.lua) (NSFW) | ar | zeistmanga | ✅ works |
| [آر هنتاي](madara/%5BAR%5Dآر%20هنتاي.lua) (NSFW) | ar | madara | ✅ works |
| [مانجا العاشق](madara/%5BAR%5Dمانجا%20العاشق.lua) | ar | madara | ✅ works |
| [Akaza Scans](mangathemesia/%5BEN%5DAkaza%20Scans.lua) | en | mangathemesia | ✅ works |
| [AllPornComic](madara/%5BEN%5DAllPornComic.lua) (NSFW) | en | madara | ✅ works |
| [AP Comics](madara/%5BEN%5DAP%20Comics.lua) (NSFW) | en | madara | ✅ works |
| [Arena Scans](mangathemesia/%5BEN%5DArena%20Scans.lua) | en | mangathemesia | ✅ works |
| [Aster Scans](mangathemesia/%5BEN%5DAster%20Scans.lua) | en | mangathemesia | ✅ works |
| [Athrea Scans](mangathemesia/%5BEN%5DAthrea%20Scans.lua) | en | mangathemesia | ✅ works |
| [Bun Manga](madara/%5BEN%5DBun%20Manga.lua) | en | madara | ✅ works |
| [Cucumber Manga](madara/%5BEN%5DCucumber%20Manga.lua) (NSFW) | en | madara | ✅ works |
| [Decadence Scans](madara/%5BEN%5DDecadence%20Scans.lua) | en | madara | ✅ works |
| [Eva Scans](mangathemesia/%5BEN%5DEva%20Scans.lua) | en | mangathemesia | ✅ works |
| [GakaMangas](madara/%5BEN%5DGakaMangas.lua) | en | madara | ✅ works |
| [GalaxyDegenScans](madara/%5BEN%5DGalaxyDegenScans.lua) | en | madara | ✅ works |
| [Gourmet Scans](madara/%5BEN%5DGourmet%20Scans.lua) | en | madara | ✅ works |
| [Hentai Desi](mangathemesia/%5BEN%5DHentai%20Desi.lua) (NSFW) | en | mangathemesia | ✅ works |
| [Hentai1.io](madara/%5BEN%5DHentai1.io.lua) (NSFW) | en | madara | ✅ works |
| [HM2D](madara/%5BEN%5DHM2D.lua) (NSFW) | en | madara | ✅ works |
| [Hunlight Comics](madara/%5BEN%5DHunlight%20Comics.lua) | en | madara | ✅ works |
| [Jinmangas](madara/%5BEN%5DJinmangas.lua) | en | madara | ✅ works |
| [King of Shojo](mangathemesia/%5BEN%5DKing%20of%20Shojo.lua) | en | mangathemesia | ✅ works |
| [KokoMangas](madara/%5BEN%5DKokoMangas.lua) | en | madara | ✅ works |
| [KSGroupScans](madara/%5BEN%5DKSGroupScans.lua) | en | madara | ✅ works |
| [Lagoon Scans](mangathemesia/%5BEN%5DLagoon%20Scans.lua) | en | mangathemesia | ✅ works |
| [LHTranslation](madara/%5BEN%5DLHTranslation.lua) | en | madara | ✅ works |
| [Lily Manga](madara/%5BEN%5DLily%20Manga.lua) | en | madara | ✅ works |
| [Lovesjane Scans](madara/%5BEN%5DLovesjane%20Scans.lua) | en | madara | ✅ works |
| [Madara Scans](mangathemesia/%5BEN%5DMadara%20Scans.lua) | en | mangathemesia | ✅ works |
| [Manga District](madara/%5BEN%5DManga%20District.lua) | en | madara | ✅ works |
| [Manga Eclipse](madara/%5BEN%5DManga%20Eclipse.lua) | en | madara | ✅ works |
| [Manga Trend](mangathemesia/%5BEN%5DManga%20Trend.lua) | en | mangathemesia | ✅ works |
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
| [ManhwaHub.to](madara/%5BEN%5DManhwaHub.to.lua) (NSFW) | en | madara | ✅ works |
| [Manhwatop](madara/%5BEN%5DManhwatop.lua) | en | madara | ✅ works |
| [OctopusManga](madara/%5BEN%5DOctopusManga.lua) (NSFW) | en | madara | ✅ works |
| [Orchisasia](madara/%5BEN%5DOrchisasia.lua) (NSFW) | en | madara | ✅ works |
| [Paritehaber](madara/%5BEN%5DParitehaber.lua) (NSFW) | en | madara | ✅ works |
| [Petrotechsociety](madara/%5BEN%5DPetrotechsociety.lua) (NSFW) | en | madara | ✅ works |
| [Rackus](mangathemesia/%5BEN%5DRackus.lua) | en | mangathemesia | ✅ works |
| [RokariComics](mangathemesia/%5BEN%5DRokariComics.lua) | en | mangathemesia | ✅ works |
| [Ruby Comics](madara/%5BEN%5DRuby%20Comics.lua) (NSFW) | en | madara | ✅ works |
| [Scythe Scans](mangathemesia/%5BEN%5DScythe%20Scans.lua) | en | mangathemesia | ✅ works |
| [SeraphicDeviltry](madara/%5BEN%5DSeraphicDeviltry.lua) (NSFW) | en | madara | ✅ works |
| [Sleepy Translations](madara/%5BEN%5DSleepy%20Translations.lua) | en | madara | ✅ works |
| [Thunder Scans](mangathemesia/%5BEN%5DThunder%20Scans.lua) | en | mangathemesia | ✅ works |
| [Toonizy](madara/%5BEN%5DToonizy.lua) | en | madara | ✅ works |
| [Top Manhua](madara/%5BEN%5DTop%20Manhua.lua) | en | madara | ✅ works |
| [TritiniaScans](madara/%5BEN%5DTritiniaScans.lua) | en | madara | ✅ works |
| [Violet Scans](mangathemesia/%5BEN%5DViolet%20Scans.lua) | en | mangathemesia | ✅ works |
| [YakshaComics](madara/%5BEN%5DYakshaComics.lua) | en | madara | ✅ works |
| [Yaoihub](madara/%5BEN%5DYaoihub.lua) (NSFW) | en | madara | ✅ works |
| [ApollComics](madara/%5BES%5DApollComics.lua) (NSFW) | es | madara | ✅ works |
| [Asia Lotus](mangathemesia/%5BES%5DAsia%20Lotus.lua) (NSFW) | es | mangathemesia | ✅ works |
| [Cerberus Series](mangathemesia/%5BES%5DCerberus%20Series.lua) | es | mangathemesia | ✅ works |
| [Dark Room Fansub](zeistmanga/%5BES%5DDark%20Room%20Fansub.lua) (NSFW) | es | zeistmanga | ✅ works |
| [HOMOcdrs](zeistmanga/%5BES%5DHOMOcdrs.lua) | es | zeistmanga | ✅ works |
| [Inmortal Scan](madara/%5BES%5DInmortal%20Scan.lua) | es | madara | ✅ works |
| [Inventario Oculto](madara/%5BES%5DInventario%20Oculto.lua) | es | madara | ✅ works |
| [Kazoku Den](madara/%5BES%5DKazoku%20Den.lua) | es | madara | ✅ works |
| [Kokkokutei Scan KT](zeistmanga/%5BES%5DKokkokutei%20Scan%20KT.lua) | es | zeistmanga | ✅ works |
| [Marmota](madara/%5BES%5DMarmota.lua) | es | madara | ✅ works |
| [Monopoly Scan](madara/%5BES%5DMonopoly%20Scan.lua) | es | madara | ✅ works |
| [NekoScans](mangathemesia/%5BES%5DNekoScans.lua) | es | mangathemesia | ✅ works |
| [Ragnarok Scanlation](madara/%5BES%5DRagnarok%20Scanlation.lua) | es | madara | ✅ works |
| [Rakuen Translations](mangathemesia/%5BES%5DRakuen%20Translations.lua) | es | mangathemesia | ✅ works |
| [SeraphicDeviltry](madara/%5BES%5DSeraphicDeviltry.lua) (NSFW) | es | madara | ✅ works |
| [Taurus Fansub](madara/%5BES%5DTaurus%20Fansub.lua) | es | madara | ✅ works |
| [TopComicPorno](madara/%5BES%5DTopComicPorno.lua) (NSFW) | es | madara | ✅ works |
| [Uchuujin Projects](mangathemesia/%5BES%5DUchuujin%20Projects.lua) | es | mangathemesia | ✅ works |
| [UnderTranslations](mangathemesia/%5BES%5DUnderTranslations.lua) | es | mangathemesia | ✅ works |
| [Lelmanga](mangathemesia/%5BFR%5DLelmanga.lua) | fr | mangathemesia | ✅ works |
| [Sushi-Scan](mangathemesia/%5BFR%5DSushi-Scan.lua) | fr | mangathemesia | ✅ works |
| [Aarlas](zeistmanga/%5BID%5DAarlas.lua) | id | zeistmanga | ✅ works |
| [Dojing.net](mangathemesia/%5BID%5DDojing.net.lua) (NSFW) | id | mangathemesia | ✅ works |
| [IniOtaku](zeistmanga/%5BID%5DIniOtaku.lua) | id | zeistmanga | ✅ works |
| [Izanami Scans](mangathemesia/%5BID%5DIzanami%20Scans.lua) | id | mangathemesia | ✅ works |
| [Kanzenin](mangathemesia/%5BID%5DKanzenin.lua) (NSFW) | id | mangathemesia | ✅ works |
| [KlikManga](madara/%5BID%5DKlikManga.lua) | id | madara | ✅ works |
| [Kombatch](mangathemesia/%5BID%5DKombatch.lua) (NSFW) | id | mangathemesia | ✅ works |
| [Komik Dewasa Art](mangathemesia/%5BID%5DKomik%20Dewasa%20Art.lua) (NSFW) | id | mangathemesia | ✅ works |
| [Komik Dewasak](mangathemesia/%5BID%5DKomik%20Dewasak.lua) (NSFW) | id | mangathemesia | ✅ works |
| [Komik Station](mangathemesia/%5BID%5DKomik%20Station.lua) | id | mangathemesia | ✅ works |
| [Komikindo](mangathemesia/%5BID%5DKomikindo.lua) (NSFW) | id | mangathemesia | ✅ works |
| [Komikmu](mangathemesia/%5BID%5DKomikmu.lua) (NSFW) | id | mangathemesia | ✅ works |
| [Komiktap](mangathemesia/%5BID%5DKomiktap.lua) (NSFW) | id | mangathemesia | ✅ works |
| [KumaPoi](mangathemesia/%5BID%5DKumaPoi.lua) (NSFW) | id | mangathemesia | ✅ works |
| [LepoyTL](zeistmanga/%5BID%5DLepoyTL.lua) | id | zeistmanga | ✅ works |
| [Mangasusu](mangathemesia/%5BID%5DMangasusu.lua) (NSFW) | id | mangathemesia | ✅ works |
| [Manhwa List](mangathemesia/%5BID%5DManhwa%20List.lua) | id | mangathemesia | ✅ works |
| [ManhwaDesu](mangathemesia/%5BID%5DManhwaDesu.lua) (NSFW) | id | mangathemesia | ✅ works |
| [Mihentai](mangathemesia/%5BID%5DMihentai.lua) (NSFW) | id | mangathemesia | ✅ works |
| [NgamenKomik](zeistmanga/%5BID%5DNgamenKomik.lua) | id | zeistmanga | ✅ works |
| [Ngomik (unoriginal)](mangathemesia/%5BID%5DNgomik%20(unoriginal).lua) | id | mangathemesia | ✅ works |
| [Noromax](mangathemesia/%5BID%5DNoromax.lua) | id | mangathemesia | ✅ works |
| [ReYume](zeistmanga/%5BID%5DReYume.lua) | id | zeistmanga | ✅ works |
| [Rosyscans](mangathemesia/%5BID%5DRosyscans.lua) | id | mangathemesia | ✅ works |
| [Sasangeyou](mangathemesia/%5BID%5DSasangeyou.lua) (NSFW) | id | mangathemesia | ✅ works |
| [Sekte Doujin](mangathemesia/%5BID%5DSekte%20Doujin.lua) (NSFW) | id | mangathemesia | ✅ works |
| [ShiyuraSub](zeistmanga/%5BID%5DShiyuraSub.lua) | id | zeistmanga | ✅ works |
| [AnimeShinigami](madara/%5BIT%5DAnimeShinigami.lua) | it | madara | ✅ works |
| [Shinobi Scans](madara/%5BIT%5DShinobi%20Scans.lua) | it | madara | ✅ works |
| [Kmansin09](madara/%5BJP%5DKmansin09.lua) | ja | madara | ✅ works |
| [망가24](madara/%5BKR%5D망가24.lua) (NSFW) | ko | madara | ✅ works |
| [Boruto Explorer](madara/%5BBR%5DBoruto%20Explorer.lua) | pt-BR | madara | ✅ works |
| [Café com Yaoi](madara/%5BBR%5DCafé%20com%20Yaoi.lua) | pt-BR | madara | ✅ works |
| [Coven Scan](madara/%5BBR%5DCoven%20Scan.lua) (NSFW) | pt-BR | madara | ✅ works |
| [Duo Scans](zeistmanga/%5BBR%5DDuo%20Scans.lua) | pt-BR | zeistmanga | ✅ works |
| [GALAX Scans](zeistmanga/%5BBR%5DGALAX%20Scans.lua) | pt-BR | zeistmanga | ✅ works |
| [Hanmokku Scan](zeistmanga/%5BBR%5DHanmokku%20Scan.lua) | pt-BR | zeistmanga | ✅ works |
| [Hentai Teca](madara/%5BBR%5DHentai%20Teca.lua) (NSFW) | pt-BR | madara | ✅ works |
| [Inkapk](madara/%5BBR%5DInkapk.lua) (NSFW) | pt-BR | madara | ✅ works |
| [Kami Sama Explorer](madara/%5BBR%5DKami%20Sama%20Explorer.lua) | pt-BR | madara | ✅ works |
| [Ler 999](zeistmanga/%5BBR%5DLer%20999.lua) | pt-BR | zeistmanga | ✅ works |
| [Manga Livre.to](madara/%5BBR%5DManga%20Livre.to.lua) | pt-BR | madara | ✅ works |
| [Monte Tai](madara/%5BBR%5DMonte%20Tai.lua) | pt-BR | madara | ✅ works |
| [Nebulosa Scan](madara/%5BBR%5DNebulosa%20Scan.lua) | pt-BR | madara | ✅ works |
| [Tsundoku Traduções](mangathemesia/%5BBR%5DTsundoku%20Traduções.lua) | pt-BR | mangathemesia | ✅ works |
| [Yuri on Air](madara/%5BBR%5DYuri%20on%20Air.lua) | pt-BR | madara | ✅ works |
| [108Read](mangathemesia/%5BTH%5D108Read.lua) (NSFW) | th | mangathemesia | ✅ works |
| [Cat300](madara/%5BTH%5DCat300.lua) (NSFW) | th | madara | ✅ works |
| [Doujin Moon](mangathemesia/%5BTH%5DDoujin%20Moon.lua) (NSFW) | th | mangathemesia | ✅ works |
| [Doujin69](mangathemesia/%5BTH%5DDoujin69.lua) (NSFW) | th | mangathemesia | ✅ works |
| [Doujinx-H](madara/%5BTH%5DDoujinx-H.lua) (NSFW) | th | madara | ✅ works |
| [DoujinZa](madara/%5BTH%5DDoujinZa.lua) (NSFW) | th | madara | ✅ works |
| [Ecchi-Doujin](mangathemesia/%5BTH%5DEcchi-Doujin.lua) (NSFW) | th | mangathemesia | ✅ works |
| [Fin Manga](mangathemesia/%5BTH%5DFin%20Manga.lua) | th | mangathemesia | ✅ works |
| [Flash-Manga](mangathemesia/%5BTH%5DFlash-Manga.lua) | th | mangathemesia | ✅ works |
| [Go Manga](mangathemesia/%5BTH%5DGo%20Manga.lua) | th | mangathemesia | ✅ works |
| [God-Doujin](mangathemesia/%5BTH%5DGod-Doujin.lua) (NSFW) | th | mangathemesia | ✅ works |
| [GodhMan](mangathemesia/%5BTH%5DGodhMan.lua) (NSFW) | th | mangathemesia | ✅ works |
| [Inu Manga](mangathemesia/%5BTH%5DInu%20Manga.lua) | th | mangathemesia | ✅ works |
| [Manga-Neko](mangathemesia/%5BTH%5DManga-Neko.lua) | th | mangathemesia | ✅ works |
| [MangaKimi](mangathemesia/%5BTH%5DMangaKimi.lua) | th | mangathemesia | ✅ works |
| [Mangastep](mangathemesia/%5BTH%5DMangastep.lua) | th | mangathemesia | ✅ works |
| [NTR-Manga](mangathemesia/%5BTH%5DNTR-Manga.lua) (NSFW) | th | mangathemesia | ✅ works |
| [ReaperTrans](mangathemesia/%5BTH%5DReaperTrans.lua) | th | mangathemesia | ✅ works |
| [SingManga](mangathemesia/%5BTH%5DSingManga.lua) | th | mangathemesia | ✅ works |
| [Slow Manga](mangathemesia/%5BTH%5DSlow%20Manga.lua) | th | mangathemesia | ✅ works |
| [Tanuki-Manga](mangathemesia/%5BTH%5DTanuki-Manga.lua) | th | mangathemesia | ✅ works |
| [ThaiManga](mangathemesia/%5BTH%5DThaiManga.lua) | th | mangathemesia | ✅ works |
| [ToomTam-Manga](mangathemesia/%5BTH%5DToomTam-Manga.lua) | th | mangathemesia | ✅ works |
| [สดใสเมะ](mangathemesia/%5BTH%5Dสดใสเมะ.lua) | th | mangathemesia | ✅ works |
| [Amanga Planet](mangathemesia/%5BTR%5DAmanga%20Planet.lua) | tr | mangathemesia | ✅ works |
| [Anikiga](madara/%5BTR%5DAnikiga.lua) | tr | madara | ✅ works |
| [DiamondFansub](madara/%5BTR%5DDiamondFansub.lua) | tr | madara | ✅ works |
| [GhosToon](madara/%5BTR%5DGhosToon.lua) | tr | madara | ✅ works |
| [Koreli Scans](mangathemesia/%5BTR%5DKoreli%20Scans.lua) | tr | mangathemesia | ✅ works |
| [MangaWOW](madara/%5BTR%5DMangaWOW.lua) | tr | madara | ✅ works |
| [Merlin Manga](madara/%5BTR%5DMerlin%20Manga.lua) | tr | madara | ✅ works |
| [Moon Daisy Scans](mangathemesia/%5BTR%5DMoon%20Daisy%20Scans.lua) (NSFW) | tr | mangathemesia | ✅ works |
| [Serein Scan](mangathemesia/%5BTR%5DSerein%20Scan.lua) | tr | mangathemesia | ✅ works |
| [Shadow Çeviri](zeistmanga/%5BTR%5DShadow%20Çeviri.lua) | tr | zeistmanga | ✅ works |
| [Shijie Scans](mangathemesia/%5BTR%5DShijie%20Scans.lua) | tr | mangathemesia | ✅ works |
| [Stray Fansub](mangathemesia/%5BTR%5DStray%20Fansub.lua) (NSFW) | tr | mangathemesia | ✅ works |
| [SummerToon](mangathemesia/%5BTR%5DSummerToon.lua) | tr | mangathemesia | ✅ works |
| [TonizuToon](madara/%5BTR%5DTonizuToon.lua) | tr | madara | ✅ works |
| [Tortuga Ceviri](madara/%5BTR%5DTortuga%20Ceviri.lua) | tr | madara | ✅ works |
| [Türkçe Manga Oku](madara/%5BTR%5DTürkçe%20Manga%20Oku.lua) | tr | madara | ✅ works |
| [Webtoonia](madara/%5BTR%5DWebtoonia.lua) (NSFW) | tr | madara | ✅ works |
| [Roads Team](madara/%5BVI%5DRoads%20Team.lua) (NSFW) | vi | madara | ✅ works |
| [Rùa Hấp Chanh Dây](madara/%5BVI%5DRùa%20Hấp%20Chanh%20Dây.lua) | vi | madara | ✅ works |
| [AllPornComics.co](madara/%5BDF%5DAllPornComics.co.lua) (NSFW) | all | madara | ❌ no chapters found |
| [Lector Hentai](mangathemesia/%5BDF%5DLector%20Hentai.lua) (NSFW) | all | mangathemesia | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Manhwa-raw](madara/%5BDF%5DManhwa-raw.lua) (NSFW) | all | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Anyone Manga](madara/%5BAR%5DAnyone%20Manga.lua) | ar | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Comic Verse](zeistmanga/%5BAR%5DComic%20Verse.lua) | ar | zeistmanga | ❌ no chapters found |
| [Empire Webtoon](madara/%5BAR%5DEmpire%20Webtoon.lua) (NSFW) | ar | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Fastest Manga](madara/%5BAR%5DFastest%20Manga.lua) | ar | madara | ❌ failed |
| [Goon Scans](mangathemesia/%5BAR%5DGoon%20Scans.lua) (NSFW) | ar | mangathemesia | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Hijala](mangathemesia/%5BAR%5DHijala.lua) | ar | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [Lava Scans](mangathemesia/%5BAR%5DLava%20Scans.lua) | ar | mangathemesia | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Manga Starz](madara/%5BAR%5DManga%20Starz.lua) | ar | madara | ❌ blocked by Cloudflare or the site's firewall |
| [MangaLionz](madara/%5BAR%5DMangaLionz.lua) | ar | madara | ❌ blocked by Cloudflare or the site's firewall |
| [MangaSpark](madara/%5BAR%5DMangaSpark.lua) | ar | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Murim](zeistmanga/%5BAR%5DMurim.lua) | ar | zeistmanga | ❌ no chapters found |
| [Paradise BL](madara/%5BAR%5DParadise%20BL.lua) (NSFW) | ar | madara | ❌ blocked by Cloudflare or the site's firewall |
| [REUO MANGA](zeistmanga/%5BAR%5DREUO%20MANGA.lua) | ar | zeistmanga | ❌ no chapters found |
| [XSano Manga](zeistmanga/%5BAR%5DXSano%20Manga.lua) | ar | zeistmanga | ❌ no chapters found |
| [Yona Bar](madara/%5BAR%5DYona%20Bar.lua) (NSFW) | ar | madara | ❌ failed |
| [أريا مانجا](mangathemesia/%5BAR%5Dأريا%20مانجا.lua) | ar | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [شبكة كونان العربية](madara/%5BAR%5Dشبكة%20كونان%20العربية.lua) | ar | madara | ❌ blocked by Cloudflare or the site's firewall |
| [مانجا ليك](madara/%5BAR%5Dمانجا%20ليك.lua) | ar | madara | ❌ blocked by Cloudflare or the site's firewall |
| [مانجا لينك](madara/%5BAR%5Dمانجا%20لينك.lua) | ar | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Evil production](mangathemesia/%5BCS%5DEvil%20production.lua) (NSFW) | cs | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [AllPornComic.io](madara/%5BEN%5DAllPornComic.io.lua) (NSFW) | en | madara | ❌ failed |
| [Aqua Manga](madara/%5BEN%5DAqua%20Manga.lua) | en | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Battle In 5 Seconds After Meeting](madara/%5BEN%5DBattle%20In%205%20Seconds%20After%20Meeting.lua) | en | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Borat Scans](madara/%5BEN%5DBorat%20Scans.lua) | en | madara | ❌ blocked by Cloudflare or the site's firewall |
| [BrainRotComics](madara/%5BEN%5DBrainRotComics.lua) | en | madara | ❌ blocked by Cloudflare or the site's firewall |
| [CartoonPorn](madara/%5BEN%5DCartoonPorn.lua) (NSFW) | en | madara | ❌ no pages found |
| [Cocomic](madara/%5BEN%5DCocomic.lua) | en | madara | ❌ no pages found |
| [Comic Asura](mangathemesia/%5BEN%5DComic%20Asura.lua) | en | mangathemesia | ❌ no manga in popular or latest lists (site down or layout changed) |
| [DragonTea](madara/%5BEN%5DDragonTea.lua) | en | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Ero18x](madara/%5BEN%5DEro18x.lua) (NSFW) | en | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Fastest Manga](madara/%5BEN%5DFastest%20Manga.lua) | en | madara | ❌ failed |
| [Frieren Online](madara/%5BEN%5DFrieren%20Online.lua) | en | madara | ❌ blocked by Cloudflare or the site's firewall |
| [GEDE Comix](madara/%5BEN%5DGEDE%20Comix.lua) (NSFW) | en | madara | ❌ failed |
| [Hentai4Free](madara/%5BEN%5DHentai4Free.lua) (NSFW) | en | madara | ❌ no pages found |
| [HentaiDeck](mangathemesia/%5BEN%5DHentaiDeck.lua) (NSFW) | en | mangathemesia | ❌ failed |
| [HentaiXComic](madara/%5BEN%5DHentaiXComic.lua) (NSFW) | en | madara | ❌ failed |
| [HentaiXDickgirl](madara/%5BEN%5DHentaiXDickgirl.lua) (NSFW) | en | madara | ❌ failed |
| [HentaiXYuri](madara/%5BEN%5DHentaiXYuri.lua) (NSFW) | en | madara | ❌ failed |
| [KaliScan.org (unoriginal)](madara/%5BEN%5DKaliScan.org%20(unoriginal).lua) | en | madara | ❌ failed |
| [Kensscan](madara/%5BEN%5DKensscan.lua) | en | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Kissmanga.in](madara/%5BEN%5DKissmanga.in.lua) | en | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Lgbtics](madara/%5BEN%5DLgbtics.lua) (NSFW) | en | madara | ❌ blocked by Cloudflare or the site's firewall |
| [LinkManga](madara/%5BEN%5DLinkManga.lua) | en | madara | ❌ blocked by Cloudflare or the site's firewall |
| [MadaraDex](madara/%5BEN%5DMadaraDex.lua) | en | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Manga 18x](madara/%5BEN%5DManga%2018x.lua) (NSFW) | en | madara | ❌ failed |
| [Manga18Free](madara/%5BEN%5DManga18Free.lua) (NSFW) | en | madara | ❌ no chapters found |
| [MangaGG](madara/%5BEN%5DMangaGG.lua) | en | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [ManhuaUS](madara/%5BEN%5DManhuaUS.lua) | en | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Manhwa Comics](madara/%5BEN%5DManhwa%20Comics.lua) (NSFW) | en | madara | ❌ failed |
| [Manhwa Toon](madara/%5BEN%5DManhwa%20Toon.lua) | en | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Manhwa18.today](madara/%5BEN%5DManhwa18.today.lua) (NSFW) | en | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Manhwa68](madara/%5BEN%5DManhwa68.lua) (NSFW) | en | madara | ❌ blocked by Cloudflare or the site's firewall |
| [ManhwaDen](madara/%5BEN%5DManhwaDen.lua) (NSFW) | en | madara | ❌ no pages found |
| [MurimScan](zeistmanga/%5BEN%5DMurimScan.lua) | en | zeistmanga | ❌ no pages found |
| [NovelCrow](madara/%5BEN%5DNovelCrow.lua) (NSFW) | en | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Pornhwaz](madara/%5BEN%5DPornhwaz.lua) (NSFW) | en | madara | ❌ failed |
| [Rage Scans](mangathemesia/%5BEN%5DRage%20Scans.lua) | en | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [Raven Scans](mangathemesia/%5BEN%5DRaven%20Scans.lua) | en | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [Rizz Comic](mangathemesia/%5BEN%5DRizz%20Comic.lua) | en | mangathemesia | ❌ failed |
| [Rose Squad Scans](madara/%5BEN%5DRose%20Squad%20Scans.lua) (NSFW) | en | madara | ❌ no pages found |
| [S2Manga](madara/%5BEN%5DS2Manga.lua) | en | madara | ❌ failed |
| [Setsu Scans](madara/%5BEN%5DSetsu%20Scans.lua) | en | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [ToonGod](madara/%5BEN%5DToonGod.lua) | en | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Toonily](madara/%5BEN%5DToonily.lua) | en | madara | ❌ failed |
| [TopManhua.fan](madara/%5BEN%5DTopManhua.fan.lua) | en | madara | ❌ failed |
| [WebtoonScan](madara/%5BEN%5DWebtoonScan.lua) (NSFW) | en | madara | ❌ failed |
| [WebtoonXYZ](madara/%5BEN%5DWebtoonXYZ.lua) | en | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Wildtoon](mangathemesia/%5BEN%5DWildtoon.lua) (NSFW) | en | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [WuxiaWorld](madara/%5BEN%5DWuxiaWorld.lua) | en | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [YaoiScan](madara/%5BEN%5DYaoiScan.lua) | en | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Zazamanga](madara/%5BEN%5DZazamanga.lua) | en | madara | ❌ failed |
| [Zinmanga](madara/%5BEN%5DZinmanga.lua) | en | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [BarManga](madara/%5BES%5DBarManga.lua) | es | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Bega Translation](madara/%5BES%5DBega%20Translation.lua) | es | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Bloom Scans](mangathemesia/%5BES%5DBloom%20Scans.lua) | es | mangathemesia | ❌ no chapters found |
| [BokugenTranslation](mangathemesia/%5BES%5DBokugenTranslation.lua) | es | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [Bymichi Scan](mangathemesia/%5BES%5DBymichi%20Scan.lua) (NSFW) | es | mangathemesia | ❌ failed |
| [Dat-Gar Scan](zeistmanga/%5BES%5DDat-Gar%20Scan.lua) | es | zeistmanga | ❌ no chapters found |
| [DoujinsHell](madara/%5BES%5DDoujinsHell.lua) (NSFW) | es | madara | ❌ blocked by Cloudflare or the site's firewall |
| [DragonTranslation.org](madara/%5BES%5DDragonTranslation.org.lua) | es | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Hades no Fansub](madara/%5BES%5DHades%20no%20Fansub.lua) | es | madara | ❌ failed |
| [Hibon BL Scanlation](zeistmanga/%5BES%5DHibon%20BL%20Scanlation.lua) | es | zeistmanga | ❌ no chapters found |
| [House Of Otakus](madara/%5BES%5DHouse%20Of%20Otakus.lua) | es | madara | ❌ failed |
| [InfraFandub](madara/%5BES%5DInfraFandub.lua) | es | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [JenTranslation](zeistmanga/%5BES%5DJenTranslation.lua) (NSFW) | es | zeistmanga | ❌ no chapters found |
| [Manga  TV](mangathemesia/%5BES%5DManga%20TV.lua) | es | mangathemesia | ❌ no pages found |
| [Mangas No Sekai](madara/%5BES%5DMangas%20No%20Sekai.lua) | es | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Manhwa-Latino](madara/%5BES%5DManhwa-Latino.lua) | es | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Mundo Manhwa](madara/%5BES%5DMundo%20Manhwa.lua) (NSFW) | es | madara | ❌ failed |
| [RichtoScan](madara/%5BES%5DRichtoScan.lua) | es | madara | ❌ failed |
| [Toon-es](madara/%5BES%5DToon-es.lua) (NSFW) | es | madara | ❌ blocked by Cloudflare or the site's firewall |
| [TopComicPorno.net](madara/%5BES%5DTopComicPorno.net.lua) (NSFW) | es | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Ver Manhwas](madara/%5BES%5DVer%20Manhwas.lua) (NSFW) | es | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Yuri-Online](madara/%5BES%5DYuri-Online.lua) | es | madara | ❌ no chapters found |
| [Hentai-Scantrad](madara/%5BFR%5DHentai-Scantrad.lua) (NSFW) | fr | madara | ❌ failed |
| [HentaiZone](madara/%5BFR%5DHentaiZone.lua) (NSFW) | fr | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Ma Brute](madara/%5BFR%5DMa%20Brute.lua) (NSFW) | fr | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Manga-Scantrad](madara/%5BFR%5DManga-Scantrad.lua) | fr | madara | ❌ blocked by Cloudflare or the site's firewall |
| [MangaHub.fr](madara/%5BFR%5DMangaHub.fr.lua) | fr | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Pantheon Scan](madara/%5BFR%5DPantheon%20Scan.lua) | fr | madara | ❌ no chapters found |
| [Toon FR](madara/%5BFR%5DToon%20FR.lua) (NSFW) | fr | madara | ❌ blocked by Cloudflare or the site's firewall |
| [APKOMIK](mangathemesia/%5BID%5DAPKOMIK.lua) | id | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [Astral Scans](mangathemesia/%5BID%5DAstral%20Scans.lua) (NSFW) | id | mangathemesia | ❌ no chapters found |
| [Doujinku](mangathemesia/%5BID%5DDoujinku.lua) (NSFW) | id | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [Kuro Manga](mangathemesia/%5BID%5DKuro%20Manga.lua) | id | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [Lightsaber Scanlation](zeistmanga/%5BID%5DLightsaber%20Scanlation.lua) (NSFW) | id | zeistmanga | ❌ no chapters found |
| [Luvyaa](mangathemesia/%5BID%5DLuvyaa.lua) | id | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [Manga Can](mangathemesia/%5BID%5DManga%20Can.lua) | id | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [ManhwaLand.baby (unoriginal)](mangathemesia/%5BID%5DManhwaLand.baby%20(unoriginal).lua) (NSFW) | id | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [Ota Scans](madara/%5BID%5DOta%20Scans.lua) | id | madara | ❌ no pages found |
| [Walpurgi Scan](mangathemesia/%5BIT%5DWalpurgi%20Scan.lua) | it | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [GoodToon](madara/%5BKR%5DGoodToon.lua) | ko | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Acervo Hentai](madara/%5BBR%5DAcervo%20Hentai.lua) (NSFW) | pt-BR | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Amuy](madara/%5BBR%5DAmuy.lua) | pt-BR | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Apenas Uma Fã](zeistmanga/%5BBR%5DApenas%20Uma%20Fã.lua) | pt-BR | zeistmanga | ❌ no chapters found |
| [Arthur Scan](madara/%5BBR%5DArthur%20Scan.lua) | pt-BR | madara | ❌ failed |
| [Black Paradise](madara/%5BBR%5DBlack%20Paradise.lua) (NSFW) | pt-BR | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Euphoria Scan](madara/%5BBR%5DEuphoria%20Scan.lua) (NSFW) | pt-BR | madara | ❌ failed |
| [Fleur Blanche](madara/%5BBR%5DFleur%20Blanche.lua) (NSFW) | pt-BR | madara | ❌ failed |
| [FlowerManga.net](madara/%5BBR%5DFlowerManga.net.lua) | pt-BR | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Hanami Heaven](madara/%5BBR%5DHanami%20Heaven.lua) (NSFW) | pt-BR | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Hentai Teca.net](madara/%5BBR%5DHentai%20Teca.net.lua) (NSFW) | pt-BR | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Hot Cabaret Scan](madara/%5BBR%5DHot%20Cabaret%20Scan.lua) | pt-BR | madara | ❌ failed |
| [Hunters Scan](madara/%5BBR%5DHunters%20Scan.lua) | pt-BR | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Leitor Reverse](zeistmanga/%5BBR%5DLeitor%20Reverse.lua) | pt-BR | zeistmanga | ❌ no chapters found |
| [Little Tyrant](madara/%5BBR%5DLittle%20Tyrant.lua) | pt-BR | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [MiniTwo Scan](madara/%5BBR%5DMiniTwo%20Scan.lua) | pt-BR | madara | ❌ blocked by Cloudflare or the site's firewall |
| [MR Tenzus](madara/%5BBR%5DMR%20Tenzus.lua) (NSFW) | pt-BR | madara | ❌ failed |
| [Ninja Scan](madara/%5BBR%5DNinja%20Scan.lua) | pt-BR | madara | ❌ failed |
| [Nocturne Summer](madara/%5BBR%5DNocturne%20Summer.lua) | pt-BR | madara | ❌ no pages found |
| [Pink Rosa](zeistmanga/%5BBR%5DPink%20Rosa.lua) | pt-BR | zeistmanga | ❌ no chapters found |
| [Pink Sea Unicorn](madara/%5BBR%5DPink%20Sea%20Unicorn.lua) (NSFW) | pt-BR | madara | ❌ no chapters found |
| [Portal Yaoi](madara/%5BBR%5DPortal%20Yaoi.lua) (NSFW) | pt-BR | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Starlight Scan](mangathemesia/%5BBR%5DStarlight%20Scan.lua) (NSFW) | pt-BR | mangathemesia | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Tankou Hentai](madara/%5BBR%5DTankou%20Hentai.lua) (NSFW) | pt-BR | madara | ❌ failed |
| [Temaki mangás](zeistmanga/%5BBR%5DTemaki%20mangás.lua) (NSFW) | pt-BR | zeistmanga | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Tia Manhwa](madara/%5BBR%5DTia%20Manhwa.lua) (NSFW) | pt-BR | madara | ❌ failed |
| [Traduções do Lipe](zeistmanga/%5BBR%5DTraduções%20do%20Lipe.lua) | pt-BR | zeistmanga | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Yaoi Fan Club](madara/%5BBR%5DYaoi%20Fan%20Club.lua) | pt-BR | madara | ❌ blocked by Cloudflare or the site's firewall |
| [1668Manga](mangathemesia/%5BTH%5D1668Manga.lua) | th | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [Doodmanga](madara/%5BTH%5DDoodmanga.lua) | th | madara | ❌ no pages found |
| [Doujin-Lc](madara/%5BTH%5DDoujin-Lc.lua) (NSFW) | th | madara | ❌ no pages found |
| [Manga-Lc](madara/%5BTH%5DManga-Lc.lua) | th | madara | ❌ no pages found |
| [MangaIsekaiThai](madara/%5BTH%5DMangaIsekaiThai.lua) | th | madara | ❌ no pages found |
| [ManhuaBug](madara/%5BTH%5DManhuaBug.lua) | th | madara | ❌ no pages found |
| [ManhuaThai](madara/%5BTH%5DManhuaThai.lua) | th | madara | ❌ no pages found |
| [ManhwaBreakup](madara/%5BTH%5DManhwaBreakup.lua) | th | madara | ❌ no pages found |
| [Speed Manga](mangathemesia/%5BTH%5DSpeed%20Manga.lua) | th | mangathemesia | ❌ failed |
| [ToonHunter](mangathemesia/%5BTH%5DToonHunter.lua) (NSFW) | th | mangathemesia | ❌ failed |
| [AesirScans](zeistmanga/%5BTR%5DAesirScans.lua) | tr | zeistmanga | ❌ no chapters found |
| [Arcura Fansub](mangathemesia/%5BTR%5DArcura%20Fansub.lua) | tr | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [Averis Fansub](madara/%5BTR%5DAveris%20Fansub.lua) (NSFW) | tr | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Fastest Manga](madara/%5BTR%5DFastest%20Manga.lua) | tr | madara | ❌ failed |
| [gafeland](mangathemesia/%5BTR%5Dgafeland.lua) | tr | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [Gaiatoon](mangathemesia/%5BTR%5DGaiatoon.lua) | tr | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [Hayalistic](madara/%5BTR%5DHayalistic.lua) | tr | madara | ❌ blocked by Cloudflare or the site's firewall |
| [KazeScans](zeistmanga/%5BTR%5DKazeScans.lua) | tr | zeistmanga | ❌ no chapters found |
| [Kuroi Manga](madara/%5BTR%5DKuroi%20Manga.lua) (NSFW) | tr | madara | ❌ no pages found |
| [Lavinia Fansub](madara/%5BTR%5DLavinia%20Fansub.lua) (NSFW) | tr | madara | ❌ no pages found |
| [Luna Scans](madara/%5BTR%5DLuna%20Scans.lua) (NSFW) | tr | madara | ❌ no chapters found |
| [Manga Kusu](mangathemesia/%5BTR%5DManga%20Kusu.lua) | tr | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [MangaTilkisi](madara/%5BTR%5DMangaTilkisi.lua) | tr | madara | ❌ failed |
| [MilaSub](madara/%5BTR%5DMilaSub.lua) | tr | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Minda Fansub](madara/%5BTR%5DMinda%20Fansub.lua) (NSFW) | tr | madara | ❌ failed |
| [Nirvana Manga](mangathemesia/%5BTR%5DNirvana%20Manga.lua) | tr | mangathemesia | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Nivera Fansub](madara/%5BTR%5DNivera%20Fansub.lua) | tr | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Nona Fansub](madara/%5BTR%5DNona%20Fansub.lua) | tr | madara | ❌ no pages found |
| [Opiatoon](madara/%5BTR%5DOpiatoon.lua) (NSFW) | tr | madara | ❌ no pages found |
| [Outcats Scans](madara/%5BTR%5DOutcats%20Scans.lua) (NSFW) | tr | madara | ❌ no pages found |
| [Pati Manga](mangathemesia/%5BTR%5DPati%20Manga.lua) | tr | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [Raindrop Fansub](mangathemesia/%5BTR%5DRaindrop%20Fansub.lua) | tr | mangathemesia | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Rüya Manga](madara/%5BTR%5DRüya%20Manga.lua) | tr | madara | ❌ failed |
| [Saç Güzellik](madara/%5BTR%5DSaç%20Güzellik.lua) | tr | madara | ❌ no pages found |
| [Tarot Scans](madara/%5BTR%5DTarot%20Scans.lua) | tr | madara | ❌ failed |
| [Webtoon Hatti](madara/%5BTR%5DWebtoon%20Hatti.lua) | tr | madara | ❌ blocked by Cloudflare or the site's firewall |
| [Yaoi Flix](madara/%5BTR%5DYaoi%20Flix.lua) (NSFW) | tr | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Yaoi Manga Oku](madara/%5BTR%5DYaoi%20Manga%20Oku.lua) (NSFW) | tr | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [Zenith Scans](mangathemesia/%5BTR%5DZenith%20Scans.lua) | tr | mangathemesia | ❌ blocked by Cloudflare or the site's firewall |
| [Mangarama](madara/%5BUK%5DMangarama.lua) | uk | madara | ❌ no pages found |
| [CBHentai](madara/%5BVI%5DCBHentai.lua) (NSFW) | vi | madara | ❌ blocked by Cloudflare or the site's firewall |
| [HongTraTeam](madara/%5BVI%5DHongTraTeam.lua) | vi | madara | ❌ no chapters found |
| [Jelly Comics](madara/%5BVI%5DJelly%20Comics.lua) (NSFW) | vi | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [QuaDaoCute](madara/%5BVI%5DQuaDaoCute.lua) | vi | madara | ❌ no chapters found |
| [TruyenTini](madara/%5BVI%5DTruyenTini.lua) | vi | madara | ❌ no manga in popular or latest lists (site down or layout changed) |
| [TruyenTuoiTho](madara/%5BVI%5DTruyenTuoiTho.lua) | vi | madara | ❌ no pages found |
| [Truyện tranh đam mỹ](madara/%5BVI%5DTruyện%20tranh%20đam%20mỹ.lua) (NSFW) | vi | madara | ❌ failed |
| [巴卡漫画](madara/%5BCN%5D巴卡漫画.lua) (NSFW) | zh | madara | ❌ blocked by Cloudflare or the site's firewall |
