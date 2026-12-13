# Bing · estado de los sitemaps (2026-12-13)

Por orden de Alex (13-dic-2026): reenviar los sitemaps de la ayuda a
Bing. Resultado:

- El endpoint público de ping (`bing.com/ping?sitemap=...`) devuelve
  **410 Gone** y la API JSON `SubmitSitemap` ya no existe (404/400):
  Bing retiró el reenvío manual de sitemaps.
- Los tres feeds siguen registrados y en **Success** vía
  `GetFeedDetails` (API key del llavero, no se imprime):
  - `https://sanchesque.com/sitemap.xml` · Success
  - `https://sanchesque.com/garaticker/help/sitemap.xml` · Success
  - `https://sanchesque.com/en/garaticker/help/sitemap.xml` · Success
- `scripts/seo_weekly.sh` vuelve a leerlos cada semana con
  `GetFeedDetails`, así que Bing los relee solo. No queda nada que
  reenviar a mano.
