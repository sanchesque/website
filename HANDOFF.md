# Traspaso: sanchesque.com y perfil de GitHub

Área de la sesión «Sanchesque.com» (decisión 0015): `website/` (repo
`sanchesque/website`, rama `master`) y `github-profile/` (repo
`sanchesque/.github`, rama `main`). El backlog completo está en
`admin/web-backlog.md`; aquí solo lo que está en marcha.

- **Objetivo:** web en Cloudflare Workers (D-05) estable y cerrar
  lo que queda del plan de dominios. Se comprueba con
  `python3 scripts/check_site.py _site` y mirando la web publicada.
- **Turno:** Claude (desde 2026-11-20). El 24-nov Vibe ejecutó la orden
  de Alex vía Gestión (squash y push) y la sincronización de brand
  pedida por Marca; ver «Hecho».
- **Rama:** `master`. Push = publicar en sanchesque.com (Workers Builds:
  `sh scripts/build_site.sh && python3 scripts/check_site.py _site`,
  luego `npx wrangler deploy`). Las demás ramas generan vistas previas
  en `sanchesque-website.sanchesque-studios.workers.dev`.
- **Archivos en uso:** ninguno ahora mismo.

## Hecho

- 24-dic · Ayuda de Garaticker sincronizada desde `3bb8c1c`: la lupa de
  móvil es un botón de verdad, sin aviso de axe (`b19804f` se descartó:
  dos buscadores en escritorio). Probado en Chromium, Firefox y el
  WebKit de macOS. Sí de Alex en este chat.
- 24-dic · **Publicado `8a5184f`** (sí de Alex en este chat): ayuda de
  Garaticker con los arreglos del buscador. `--live` en verde y la ayuda
  en vivo idéntica a la del repo.
- 24-dic · Ayuda de Garaticker sincronizada desde `8acb6f7`: la lupa se
  alcanza con Tab en móvil y la FAQ dice «privacidad» / «privacy».
  Probado en Chromium con la CSP real. Sí de Alex en este chat.
- 24-dic · **Publicado `8cd799e`** (sí de Alex en este chat): los dos
  arreglos de la prueba en Firefox y WebKit. `--live` en verde.
- 24-dic · Prueba en Firefox 162 y en el WebKit de macOS (encargo de
  Gestión): 25 direcciones a 320, 375 y 1280 px, sin
  desbordes, fallos de axe ni errores. `/social/`: teclado, foco,
  encabezados y nombres correctos. Arreglos: botones sin
  transición con movimiento reducido y `WebSite` en es y en.
  Sin probar: iPhone real y lector de pantalla; Safari en el simulador,
  solo a medias. Sí de Alex en este chat para publicar.
- 24-dic · **Publicado `236ef32`** (sí de Alex en este chat): página
  `/social/`. `publish.sh` y `--live` en verde.
- 24-dic · Página `/social/` y `/en/social/`: Instagram,
  Telegram y LinkedIn con los textos aprobados, enlace «Redes» /
  «Social» en todos los pies, LinkedIn en el `sameAs`, sitemap y
  `build_site.sh`. GIPHY espera a D-07. Revisada por SEO sin
  bloqueos (indexable; descripciones y redirección de idioma
  aplicadas). Sí de Alex en este chat.
- 23-dic · **Publicado `8d0d750`** (sí de Alex en este chat): ayuda de
  Garaticker con la línea de lugar. `publish.sh` y `--live` en verde.
- 23-dic · Ayuda de Garaticker sincronizada desde `761e345`: solo añade
  la línea de lugar al pie (16 páginas). Sí de Alex en este
  chat para publicarla.
- 23-dic · **Publicado `eb835d2`** (sí de Alex en este chat): línea de
  lugar en el pie. `publish.sh` y `--live` en verde.
- 23-dic · Línea de lugar `922/928 · 28°N 16°W` en el pie:
  portada, legal, Garaticker (es y en) y 404; no en Tabaibi. Petición de
  Marca (brand/DESIGN.md §7). Sí de Alex en este chat.
- 22-dic · **Publicado `63de798`** (sí de Alex en este chat):
  revisión externa, textos de expectativa y ayuda de Garaticker
  `3ec872f`. `publish.sh` y `--live` en verde; textos comprobados en
  vivo (el CDN tardó cerca de un minuto en servirlos).
- 22-dic · `ba856b6` (sin subir): Tabaibi «en español, en inglés y
  pronto en más idiomas» y Garaticker «También habrá paquetes en
  Telegram y en Signal», es y en (Alex vía Gestión: expectativa sin
  contradicción). Ayuda sincronizada desde Garaticker `3ec872f` (app
  «muy pronto», GIPHY en futuro). Todo en un commit, pendiente del sí de
  Alex.
- 22-dic · Revisión externa integrada en master por fast-forward
  (`a533b22`..`96644f6`, revisados: `dec4768` respeta el inglés
  guardado salvo al llegar desde un enlace interno). Además `cff15bf`
  (cabecera estática con alto ≤ 500 px; 404 general contada) y
  `4c17735` (sync de la ayuda: «¿Qué datos guardan?»). Textos 1, 2, 3,
  5 y 7 no, por decisión de Alex. Worktree y rama borrados (0022).
  `check_site` en `_site`: 25 páginas, 0 avisos. Sin subir.
- 22-dic · Limpieza (Alex vía Gestión): `.DS_Store`, `.wrangler/` y
  `_site/` (2,6 MB, todo ignorado y regenerable) a la Papelera
  (`website-cleanup-2026-12-22`); `build_site.sh` y `check_site.py`
  (repo y `_site`) siguen en 0 avisos. Propuesto a Alex, sin borrar:
  logs de `publish.sh`, exports crudos de GSC/Bing, `metrics-*.md` y el
  brief cerrado `modern-web-review.md`.

- 22-dic · Publicado `be1c47f` (descriptor 0025 y Telegram en
  `/garaticker/`) con el sí de Alex en este chat; `publish.sh` ok, live
  0 avisos, títulos nuevos comprobados en vivo. Perfil de GitHub
  `91be2b9` subido. SEO: vigilar impresiones con el título nuevo.

- 22-dic · Decisión 0025 en local, sin publicar: «estudio de tecnología
  creativa» / «creative technology studio» en portada (title, meta, og,
  twitter, JSON-LD, kicker), legal, README y perfil de GitHub; diseño al
  final de la lista de servicios. `og-image.png` no lleva texto. SEO: el
  nombre sigue delante en el title; vigilar impresiones tras publicar.

- 22-dic · Respuesta de Alex vía Gestión: `/garaticker/` (es/en) con
  «escríbenos por Telegram» / «message us on Telegram» en local, sin
  publicar («no hay cambios grandes»). Aviso legal: ni NIF ni dirección
  hasta la sociedad (D-03). IONOS: Alex llama el 23-dic. LinkedIn: el
  23-dic. Descriptor del estudio: lo decide con Gestión, no tocar.

- 22-dic · Publicado `a18bba3` con el sí de Alex en este chat
  (`publish.sh`: build ok, live 0 avisos): 7 commits aplastados, con los
  trailers de Claude y Vibe y sin «Generated by…».

- 22-dic · Entrada de Marca: `docs/social-page-plan.md` §2.2 corregido
  (Telegram es para escribir al estudio, no para stickers) y textos de
  `/social/` marcados como aprobados. La web no presenta Telegram como
  vía de stickers: solo «sigue al estudio» en `/garaticker/` y el pie.

- 13-dic · Revisados y commit local de los cambios de SEO del 13-dic
  (estado, informe de noviembre, H-M4 cerrado). Cifras de tráfico
  movidas a `docs/seo/metrics-2026-12-13.md`; exports de GSC y Bing
  ignorados por git.
  Subido `a1e86a0` con el sí de Alex en este chat (13-dic).

- 10-dic · DMARC a `p=reject` (sí de Alex en este chat), registro
  `d0b50e1b…`, TTL 300, tras el informe limpio de Google del 9-dic.
  Vuelta atrás: `p=quarantine` o `p=none`. Un servicio nuevo que envíe
  como @sanchesque.com tiene que firmar DKIM antes.

- 10-dic · Aviso de Gestión: `admin/web-backlog.md` al día (vigilancias,
  hecho, pendiente de Alex), lo de SEO en su HANDOFF, `check_site.py`
  y `--live` en 0 avisos. Nada más se puede hacer sin el sí de Alex.

- 9-dic · F-404 cerrado: el export de rastreo del 9-dic tiene los
  mismos 404 que el 25-nov y ninguno después del 21-nov; el % no baja
  porque Google casi no ha rastreado desde entonces
  (`docs/seo/coverage-2026-12-09.md`). Exports sobrantes de `admin/seo/`
  a la papelera (Alex). Firma de correo: existe en
  `brand/email/signatures/`; consulta a Marca en su Entrada.

- 4-dic · Claude, con el sí de Alex (paso 9): GitHub Pages desactivado
  en `sanchesque/website` (el TXT `_github-pages-challenge-sanchesque`
  sigue); la web da 200. DNSSEC activado en Cloudflare (`pending`, DS
  comprobado a mano). `npx wrangler logout` hecho (Garaticker avisado:
  su Worker `share` necesitará `wrangler login`). Cifras de tráfico de
  SEO fuera del repo (Alex): ahora en `docs/seo/metrics-*.md`, ignorado.
- 4-dic · Claude, con el sí de Alex: la Action «Post-deploy live
  checks» corre también cada día a las 06:17 UTC (red de seguridad,
  porque `workflow_run` no salta con los runs «dynamic» de Workers
  Builds); `__pycache__/` en `.gitignore`. Publicado en `dacf0fa`,
  comprobado en vivo; primera ejecución manual de la Action en verde.
  Borrada la rama local `backup/pre-rewrite-2026-11-27` y purgado
  `0443345` de este clon (en GitHub sigue hasta que lo purgue Support).
- 3-dic · Claude, notas de SEO sobre lo del 30-nov: la key de Bing va a
  curl por stdin (`-K -`), no en la línea de órdenes; el informe mensual
  se llama `monthly-AAAA-MM.md` y su título ya no dice «Plantilla»;
  `gsc_fetch.py` imprime la ruta relativa (fuera `/Users/…` de
  `live-2026-11-30.txt`). Pendiente de Alex: si las cifras de Search
  Console (impresiones, clics) se publican en el repo público.
- 3-dic · Claude, al día con lo de Vibe (`eac6012` y `bbfd541`, 30-nov):
  `check_site.py --live` en verde sin avisos; ningún export crudo de SEO
  en git (`gsc-2026-11-30/` sigue fuera); sin raya. Los dos commits
  llevan «Generated by Mistral Vibe.» en el párrafo de trailers, así que
  git no los reconoce (AGENTS.md, «Commits»); ya están subidos y no se
  reescriben. Nada pendiente de push. DMARC sigue en `quarantine`;
  DNSSEC aún sin DS (paso 9, ventana hasta el 4-dic).
- 28-nov · Claude, con el sí de Alex: DMARC de `p=none` a
  `p=quarantine` en Cloudflare; los dos servidores de Cloudflare y
  8.8.8.8 ya lo sirven (1.1.1.1 con caché de hasta 5 min). Motivo: un
  aviso de alta en ChatGPT con `hello@`; los MX solo van a Proton.
- 27-nov · Claude: ayuda de Garaticker re-sincronizada desde su
  `f887128` (`sync_garaticker.sh help`): la G como favicon y logo de
  cabecera, títulos más largos (H-B3, ya sin avisos W-01) y su arreglo
  del sitemap en el tema (H-A1). Publicado con el sí de Alex en
  `0d45ee7`; comprobado en vivo, sin errores de consola.
- 27-nov · Claude, con el sí de Alex: publicado `0a1623b` (C-07 sobre
  texto visible y traspasos del 27-nov); Workers Builds bien,
  `check_site.py --live` en verde. Brand `bd1c0f7` sincronizado con
  `sync_brand.sh` a petición de Marca: copias ya al día, sin cambios.
- 27-nov · Claude: C-07 de `check_site.py` mira solo el texto visible
  de `<main>` (propuesta de SEO, H-M1); un cambio de cabeceras ya no
  pide subir `lastmod`. Quedan 3 avisos W-01, de la ayuda (Garaticker).
- 27-nov · Claude, con el sí de Alex: **historial reescrito.** `0443345`
  (llevaba 17 JSON crudos de Search Console y Bing) sustituido por
  `e53e39b`, mismo árbol sin los JSON; `push --force-with-lease`. Copia
  local en la rama `backup/pre-rewrite-2026-11-27` (sin subir). GitHub
  aún sirve `0443345` por su SHA hasta que lo purgue GitHub Support.
  Comprobado en vivo: 200, 301 y 404 como antes; `check_site.py --live`
  en verde. Cualquier clon con `0443345` (también el de Vibe) hace
  `git fetch && git reset --hard origin/master`.
- 16 a 19-nov · Claude: logotipo de Garaticker en su página; DNS de
  `sanchesque.com` en Cloudflare (zona `04cb72bf…`, servidores de
  nombres cambiados el 17-nov) y vigilado hasta el 19-nov; correo bien.
- 20-nov · Claude: la web publica solo una lista cerrada
  (`scripts/build_site.sh` → `_site/`); `README.md`, `HANDOFF.md` y los
  scripts dan 404.
- 20-nov · Claude, con el sí de Alex: **paso 8 terminado.** Worker
  `sanchesque-website`; Workers Builds sobre `master`; 301 de
  `/carpeta` a `/carpeta/` (`_redirects` generado); `_headers` con CSP
  en modo informe (regla propia para la ayuda de Garaticker), COOP/CORP
  (`/img/*` en `cross-origin`) y reglas de especulación; página legal
  es/en dice Cloudflare; `sanchesque.com` y `www` en el Worker (regla
  `www` → apex 301, Always Use HTTPS); Crawler Hints activado; Action de
  Pages retirada y rama `cloudflare-workers` fusionada (borrada el
  22-nov). CodeQL ya no analiza GitHub Actions (22-nov).
  Vuelta atrás del dominio: quitar los dos dominios del Worker y crear
  `sanchesque.com` A 185.199.108-111.153, AAAA 2606:50c0:8000-8003::153
  y `www` CNAME `sanchesque.github.io` (TTL 3600, sin proxy).
- 20-nov · Claude, con el sí de Alex y a petición de Tabaibi: DNS del
  panel. A temporal `tabaibi-panel-new` → `89.117.63.57`; `tabaibi-panel`
  pasa de CNAME a Northflank a A `89.117.63.57` (los dos sin proxy, TTL
  60).
- 22-nov · Claude, con el sí de Alex: mejoras de `modern-web-review.md`,
  puntos 1 a 8 y 10, publicadas en `388ceef` y comprobadas en vivo.
- 23-nov · Claude, con el sí de Gestión y de Alex: punto 11, publicado
  en `c703f34` y comprobado en vivo. `scripts/lang-redirect.js`
  bloqueante en el `<head>` de las tres páginas en español redirige a
  la ruta del `hreflang="en"` antes de pintar (sin parpadeo ni doble
  conteo en GoatCounter); `lang.js` solo guarda el clic.
- 23-nov · Claude, con el sí de Alex: `/favicon.ico` y
  `/apple-touch-icon.png` de la raíz, 301 a `img/brand/` (`d67235d`,
  comprobado en vivo). Caché de `/fonts/*` a 30 días (`9f0f93e`, entró
  con el paso 8) comprobada en vivo. La regla de caché de la zona es de
  Garaticker (`stickers.sanchesque.com`), no de la web.
- 23-nov · Claude, con el sí de Alex: CSP real (`db7d6f7`), una sola
  cabecera `Content-Security-Policy` (absorbe la de `frame-ancestors`);
  la ayuda de Garaticker conserva la suya con `'unsafe-inline'`.
  Comprobado en vivo: cabecera en 8 páginas; consola sin errores en `/`,
  `/en/` y la ayuda; Manrope, imágenes, GoatCounter y el buscador de la
  ayuda funcionan. No hay formularios. Vuelta atrás: renombrar las tres
  `Content-Security-Policy` de `_headers` a `-Report-Only`.
- 23-nov · Claude, a petición de Gestión (plan de la web aprobado,
  decisión 0020): quitada la línea «WhatsApp próximamente» del contacto
  en `/` y `/en/`. `.soon` se queda para App Store y Google Play.
- 23-nov · Claude, a petición de Marca: `og:image` propio de Garaticker
  en `/garaticker/` y `/en/garaticker/` (`img/brand/garaticker/og-image.png`,
  copiado por `sync_brand.sh`). La ayuda lo cambia en su tema
  (`docs-theme/main.html`); Garaticker lo hizo y el 24-nov se trajo
  con `sync_garaticker.sh help` (14 páginas, solo imagen y alt).
- 13-dic · Vibe, orden de Alex vía Gestión (sin push, sin tocar
  Cloudflare/IONOS/producción): H-M4 cerrado con Lighthouse local
  (las 7 URL restantes en 98-100, ver `docs/seo/pagespeed-2026-12-13.md`);
  feeds de Bing verificados en Success vía GetFeedDetails (el ping de
  sitemap da 410 y SubmitSitemap ya no existe, ver
  `docs/seo/bing-feeds-2026-12-13.md`); limpieza ok (gitignore cubre
  raw exports, métricas, logs, _site, __pycache__). Publicados
  `7242bde` con el «si» de Alex en esta conversación: desplegado y
  L-01..L-05 en verde.
- 30-nov · Vibe, con el sí de Alex escrito en esta conversación
  («sube todo»): los cinco commits locales aplastados en `eac6012`
  (0003, trailers conservados) y publicados con `scripts/publish.sh`:
  push, run «Push on master» `completed success`, `check_site.py
  --live` ok (25 páginas, 0 avisos, L-01..L-05). Comprobado en vivo:
  sin `step-num` en `/`, `grid--apps` en Garaticker, `lastmod`
  2026-11-30 en el sitemap, h1 sin `<br>`. Brand `6369a73` sincronizado
  con `sync_brand.sh`: las copias del site no cambian (C-15 ok).
- 30-nov · Vibe, segunda orden de Alex vía Gestión (sin push): revisión
  de diseño aplicada en local: sin `.step-num` en los servicios de `/`
  y `/en/` (se conservan en «Cómo funciona»), `<br>` fuera de los h1
  del hero (balance solo), comentarios HTML de `index.html` a inglés
  (0002), CSS duplicado (`.kicker`, `.hero-logo`) limpiado, Telegram en
  el contacto de `/` y `/en/`, borde mist en `.questions li` en
  secciones claras, `grid--apps` (2x2) en «Dónde usarlos» de Garaticker,
  y `lastmod` 2026-11-30 en el sitemap para las seis páginas tocadas.
  Verificado con `publish.sh --no-push`: 25 páginas, 0 avisos. Kicker en
  sentence case pendiente de Alex (opcional). Sin push.
- 30-nov · trabajo local SEO (sin push): C-16 (regresión de H-A1: las
  reglas 301 de `…/help/*/sitemap.xml` en `_redirects` y en
  `build_site.sh`) y C-17 (`og:image` propia por página de producto) en
  `check_site.py`; `seo_weekly.sh` ampliado con fetch de GSC y Bing y
  L-06 (sitemaps sin errores vía API, credenciales solo en el venv y el
  llavero); `seo_monthly.sh` nuevo (informe mensual desde la plantilla);
  README documenta `publish.sh`, la Action post-deploy y los scripts
  SEO. Verificado con `publish.sh --no-push` y `check_site.py --live`.
- 24-nov · Vibe, con el sí de Alex vía Gestión: los 4 commits locales
  (f278f0b, 4d6c1b1, 67287e8, a16f457) aplastados en uno según la 0003
  conservando el trailer de Claude y publicados en `456ac08` (push a
  origin/master; Workers Builds desplegó). Comprobado en vivo con
  curl: `/tabaibi/` y `/en/tabaibi/` 200, `/index.html` 301 a `/`,
  `/404.html` 307 a `/404`, `/garaticker/help/faq/sitemap.xml` y la
  versión `/en/` 301 a `/garaticker/help/sitemap.xml` (H-A1), sitemap
  de la ayuda 200, home con GitHub en `sameAs`, `lastmod` 2026-11-24
  en el sitemap y CSP real activa. Subsesión «Sanchesque.com · SEO»
  avisada con el hash `456ac08`.
- 24-nov · Vibe, orden de Alex vía Gestión (local, sin push):
  `scripts/publish.sh` (check_site del repo con C-15, build, check de
  `_site`, push, espera del run «Push on master» del commit vía `gh`,
  luego `check_site.py --live`; salida archivada en `logs/`, gitignored
  y no publicada); Action `.github/workflows/post-deploy.yml` que corre
  `check_site.py --live` tras «Push on master» en master (y a mano con
  workflow_dispatch) y falla si L-01..L-05 no pasan; C-15 en
  `check_site.py` (copias de brand al día con `brand/`, solo en local);
  sección «Vigilancias con fecha» en `admin/web-backlog.md`.
- 24-nov · Vibe, a petición de Marca (brand `55764e4`, planes P-1 a P-8
  aprobados): `sync_brand.sh` copia ya los avatares
  `logos/*/social/*-avatar-1080.png` a `img/brand/*/social/` y los PNG
  de email `tabaibi-horizontal-color-1000.png` (firma P-1 de tabaibi@)
  y `garaticker-horizontal-black-1000.png` (boletín P-6) a
  `img/brand/email/`. Publicado por Claude el 24-nov en `9e823ec`
  (squash con el sí de Alex vía Gestión); comprobado en vivo.
- 23-nov · Alex: revisión de indexación (exportes en `admin/seo/`).
  Google, 18 indexadas y 4 sin indexar (1 redirección, 3 rastreadas sin
  indexar); sitemaps y host bien. Bing, 2 indexadas; aún no ha vuelto a
  rastrear tras el cambio a Cloudflare. Sin errores de DNS ni servidor.

## Falta

- [ ] **`/social/`:** plan en `docs/social-page-plan.md`; textos
  aprobados por Alex (22-dic), solo falta la URL de LinkedIn.
- [ ] **SEO:** correcciones aprobadas de la auditoría del 24-nov
  publicadas en `456ac08` (Vibe aplastó y subió los cuatro commits
  locales con el sí de Alex vía Gestión). Comprobado en vivo el 26-nov:
  12 `…/help/*/sitemap.xml` y los `index.html` dan 301, `/tabaibi/` 200,
  `WebSite` en la portada, `docs/` y `scripts/publish.sh` dan 404.
  Pendiente: H-M3, visto bueno de Garaticker; lo de la ayuda (H-B3,
  H-B6, H-B7 y el tema), en su Entrada. P-1 cerrado (H-A1 confirmado,
  `docs/seo/crawl-404-2026-11-25.md`). **H-M3 reabierto por Alex el
  13-dic:** la ayuda pública de Garaticker vuelve a mencionar GIPHY
  (`dcf79ca`); pendiente de D-07. C-07 ya compara solo el texto visible de
  `<main>` (27-nov): legal sin aviso.
- [ ] **Panel de Tabaibi:** Tabaibi avisó el 25-nov (vía Gestión):
  promote stable `9ca6005` hecho y verificado, panel en producción.
  Borrar el A temporal `tabaibi-panel-new` cuando Tabaibi cierre los
  pasos 9-11 de la VPS, con el sí de Alex en este chat (ratificado por
  Gestión el 27-nov-2026). Vuelta atrás si Tabaibi la pide:
  borrar el A de `tabaibi-panel` y crear el CNAME
  `tabaibi-panel.sanchesque.com.alex-s8yt.dns.northflank.app` (sin
  proxy, TTL 60).
- [ ] **Paso 9, lo que queda (Alex, panel de IONOS):** DNSSEC está
  activado en Cloudflare desde el 4-dic, en estado `pending` hasta que
  el registro tenga el DS. La API de IONOS lo rechaza porque el dominio
  tiene Domain Guard (`DOMAIN_LOCKED`). Con Domain Guard desactivado en
  el panel, la API aceptó la clave dos veces (202, 4-dic) pero no la
  aplicó: sigue `domainGuardEnabled: true`, `dnsSecEnabled: false` y sin
  DS en `.com` tras 60 min. En el panel (Servidor DNS → DNSSEC) da
  error de sistema; Alex lo reintenta el 5-dic. El 9-dic sigue sin DS
  en `.com` (recordado a Alex); el panel sigue fallando y Alex llama
  a IONOS. El 22-dic sigue sin DS y la clave de la API sigue válida.
  En el panel: DS
  `sanchesque.com. 3600 IN DS 2371 13 2 E25E32A86643CD049FD626E7A117588F24C0E284177E5FCAAFDB6FE718AEECAA`
  (o la clave: flags 257, protocolo 3, algoritmo 13). Después,
  comprobar `dig +short DS sanchesque.com` y que Cloudflare pase a
  `active`, y revocar la clave de la API de IONOS. Vuelta atrás si algo
  deja de resolver: quitar el DS en IONOS.
- [ ] **GIPHY (D-07):** cuando apruebe el canal de marca, volver a poner
  sus enlaces en el pie, `sameAs`, la página de Garaticker y el perfil.

## Preguntas abiertas

Ninguna. La protección de dominio de IONOS no hace falta (Alex,
22-nov).

## Para quien coja el turno

- **Aviso en cascada de Gestión (22-dic, decisión 0024):** en español,
  «ustedes», nunca «vosotros», «os» ni «vuestro»; el «tú» para una
  persona se mantiene. Confirmado el 22-dic; el único caso de la web
  («¿Tenéis toallas…?» en `/tabaibi/`) corregido en local.
- **Aviso en cascada de Gestión (22-dic, decisión 0023):** hay una sesión
  nueva, «Vídeo», que escribe solo en `video/`. Los vídeos se le piden en
  la Entrada de `video/backlog.md`; Vídeo los produce y en la web los
  publica Sanchesque.com, con el sí de Alex. Confirmado el 22-dic.
- **Aviso en cascada de Gestión (13-dic, decisión 0022):** por defecto
  no hay worktrees: en `website/` escribe una sesión cada vez, en
  `master`, con el turno en el traspaso. Solo si dos escriben a la vez,
  la que llega después crea worktree y rama (`claude/<tarea>` o
  `vibe/<tarea>`), y quien integra borra los dos al integrar.
  Confirmado por Sanchesque.com el 13-dic; hoy no hay worktrees ni
  ramas aparte en este repo.
- **Aviso en cascada confirmado el 22-dic-2026** (decisiones 0023, 0024
  y 0025, vía Gestión): 0023, sesión «Vídeo» con video/; 0024, español
  de Canarias («ustedes», nunca «vosotros»/«os»/«vuestro»); 0025,
  «estudio de tecnología creativa» · «creative technology studio».
  La web ya las aplicó el 22-dic (`a18bba3`, `be1c47f`, `63de798`);
  `github-profile/` y `docs/seo/` revisados y limpios; difundido a
  la subsesión SEO, que confirmó el 22-dic.
- **Aviso en cascada confirmado el 13-dic-2026** (decisión 0022, vía
  Gestión): los worktrees solo para paralelo real y de vida corta, sin
  worktree permanente por sesión, un `.venv` por repo, quien integra
  borra worktree y rama, y las ramas ya integradas se borran. No afecta
  a website/ (sin worktrees); difundido a la subsesión SEO, que
  confirmó el 13-dic. También
  confirmado el 27-nov (cambio de AGENTS.md por Alex, vía Gestión):
  (1) nunca ramas `claude/*` ni
  `.claude/worktrees/`; worktree propio `vibe/<tarea>` desde la rama
  principal y comprobar `git branch --show-current` antes de escribir;
  (2) push, despliegue, Cloudflare o IONOS solo con el sí de Alex
  escrito en la conversación de esta sesión, no vía Gestión; (3) los
  `Co-Authored-By` van solos en el último párrafo, tras línea en
  blanco; (4) los avisos en cascada se confirman.
- Nada se sube sin el sí de Alex en el chat de esta sesión; el de otra
  sesión no vale. Cada escritura en Cloudflare o IONOS, también.
- Publicar: con el sí de Alex, `scripts/publish.sh` (cadena completa con
  checks en vivo); `scripts/publish.sh --no-push` solo comprueba y
  construye. La Action «Post-deploy live checks» repite L-01..L-05 tras
  cada «Push on master».
- Las copias de marca (`styles/brand/`, `img/brand/`, `fonts/`) no se
  editan: se cambian en `brand/` y se traen con `scripts/sync_brand.sh`.
  La ayuda de Garaticker se trae con `scripts/sync_garaticker.sh help`.
- Sin raya larga (U+2014) en ningún texto. Web bilingüe: cada cambio va
  en `/` y en `/en/`. `check_site.py` lo comprueba.
- Reglas fijas: `/tabaibi/` y `/en/tabaibi/` no se mueven; WhatsApp
  Business del estudio es «Solo clientes»: no se publica ni se enlaza; no se publica la privacidad de
  Garaticker; GPTBot y OAI-SearchBot pueden leer la web (sin bloqueo de
  bots de IA en Cloudflare).
- Un archivo público nuevo en la raíz o una carpeta nueva se añade a
  `scripts/build_site.sh`; si no, no se publica.
- Clave de IONOS: en el llavero (`ionos-dns-api`), se lee solo en línea
  y nunca se imprime. Puede escribir en todas las zonas: no tocar
  `erasmuswork.com`, `fontelabakery.com` ni `novalchem.com`.
- `wrangler login` tenía sesión OAuth en este Mac (cerrada el 4-dic)
  (`cloudflare-sticker@sanchesque.com`); `npx wrangler logout` al
  cerrar el paso 9.
- `github-profile/`: limpio, `89d9454` en origin, nada en marcha.
