# Informe mensual SEO · noviembre 2026 · sanchesque.com

Subsesión «Sanchesque.com · SEO». Período: 2026-11. Ejecutado el
2026-12-13 (datos de cierre a 30-nov). Despliegues del mes en
`origin/master`: `456ac08` (24-nov, squash con fixes SEO), `9e823ec`,
`766b9cd` (25-nov), `e53e39b`/`0a1623b`/`0d45ee7` (27-nov, ayuda con fix
H-A1 en origen).

## Consola (exports en `admin/seo/` + API)

- **Páginas (25-nov, P-2):** 18 indexadas, 1 redirección (`http://`,
  normal), 3 de la ayuda «rastreadas sin indexar» (`requests` es/en,
  `signal` en). Al 30-nov ya constan indexadas por `urlInspection`.
- **Rastreo (P-1, 25-nov):** los 404 eran los 12 `…/help/*/sitemap.xml`
  (H-A1, últimos 404 el 21-nov) más favicons de la época Pages. Tras
  `456ac08` dan 301; C-16 vigila regresión. El % oficial de 404 se
  reevalúa en diciembre (F-404, ver `state-2026-12-09.md`).
- **Sitemaps GSC (API):** 3, 0 warnings/0 errors, descargados a lo
  largo del mes. **Bing (API):** 3 feeds Success, 22 URL; principal
  releído el 22-nov y el 3-dic.
- **Rendimiento (GSC analytics, 1 a 30-nov):** cifras en
  `metrics-2026-12-13.md` (solo en disco).

## Local, en vivo y lab

- `check_site.py` (repo y `_site`): 25 páginas, 0 errores; avisos solo
  W-01 (títulos de la ayuda) hasta `0d45ee7`, que los cerró.
- `seo_weekly.sh` / `--live`: L-01 a L-05 pasan; L-04 confirma los 301
  de H-A1. Salidas: `live-2026-11-25.txt`, `live-2026-11-30.txt`.
- **PageSpeed (H-M4):** web de `/` el 25-nov: 100/100/100/100 (FCP
  0,8 s, LCP 1,1 s, TBT 0, CLS 0). Resto de URL, medidas propias el
  13-dic: todas 200, TTFB 96-222 ms, HTML 8,8-27 KB (ver
  `state-2026-12-13.md`). Lighthouse local del 13-dic: 98-100 en todas
  (`pagespeed-2026-12-13.md`).

## Acciones decididas en noviembre

- H-A1: 301 por subpágina (`456ac08`) + fix en origen del tema
  (`0d45ee7`). Cerrado.
- H-B1, H-B4, H-B5, H-M1, H-M2, sameAs GitHub: hechos en `456ac08`.
- H-B3 (títulos de la ayuda): cerrado en `0d45ee7`.
- P-1, P-2, P-3: cerrados con datos (ver informes de 25-nov).
- Pendiente a diciembre: P-4 (Alex), F-404 (cerrado el 9-dic),
  H-M3/H-B6/H-B7 (Garaticker), D-07 y `/social/` (madre).
