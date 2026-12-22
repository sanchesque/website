# website · Sanchesque Studios

Web de Sanchesque Studios, en español e inglés al mismo nivel, servida
por Cloudflare Workers en [sanchesque.com](https://sanchesque.com/) y
[sanchesque.com/en/](https://sanchesque.com/en/).

## Identidad visual

Fuente de verdad: el repo `sanchesque/brand` (`DESIGN.md`, tokens y
logos). Esta web solo sirve copias generadas. Resumen operativo:

- **Marca:** Sanchesque Studios: estudio de tecnología creativa con base en
  las Islas Canarias. Voz: creativa, clara, cercana y segura.
- **Idea central:** creatividad con carácter propio.
- **Logotipo:** símbolo orgánico que recuerda a una chola, o un skate
  saltando (el «skatechola» de la historia del nombre)
  + nombre en minúsculas. En esta web se usan:
  - `img/brand/sanchesque-primary-black.svg`: **versión principal** (símbolo sobre el
    nombre), vectorial, como acento del hero. Nunca por debajo de 160 px
    de ancho en pantalla y sin alterar proporciones.
  - `img/brand/sanchesque-horizontal-black.svg`: **versión horizontal**
    (nombre a la izquierda, símbolo a la derecha) en la cabecera, a 42 px
    de alto (unos 167 px de ancho, por encima del mínimo de 160 px).
  - Versión **tipográfica** ("sanchesque" + "studios") en el pie, la
    única permitida sin el símbolo.
  - `img/brand/favicon.svg` / `favicon.ico` / `apple-touch-icon.png`: favicons.
- **Paleta (monocroma):** negro `#000000`, blanco `#FFFFFF`, gris
  carbón `#222222`, gris claro `#F2F2F2`. Sin acentos de color salvo
  decisión deliberada posterior.
- **Tipografía:** una familia, **Manrope** (700 titulares, 600
  subtítulos, 400 cuerpo). Máximo dos familias en cualquier pieza.
- **Reglas rápidas:** no estirar, girar, separar ni recolorear el logo;
  área de seguridad alrededor del logotipo equivalente a la altura de la
  "s"; contraste alto siempre; el símbolo aparece una vez como acento,
  no como patrón.

**Copia maestra del logo:** repo `sanchesque/brand`, carpeta
`logos/sanchesque/` (SVG en contornos, PNG a 250/500/1000 px, favicons
y los originales de 2022 en CDR, EPS, PDF y Sketch). Para cualquier uso
nuevo, partir de ahí y no redibujar el símbolo.

## Estructura

- `index.html`: home en español (`/`)
- `en/index.html`: home en inglés (`/en/`); se escribe pensando en quien
  lo lee en inglés, no se traduce palabra por palabra (brand DESIGN.md §13)
- `tabaibi/` y `en/tabaibi/`: página del producto Tabaibi. Su URL no
  cambia nunca: la enlaza el «powered by tabaibi» de todos los chats
- `garaticker/` y `en/garaticker/`: página de la app Garaticker, con la
  marca de Sanchesque (decisión 0011 del estudio). Su ayuda y su guía
  para artistas llegarán como copias generadas desde su repo
  (`admin/website-plan.md` del estudio). La ayuda (`garaticker/help/`)
  ya está; su privacidad y la guía para artistas, todavía no. Los
  sitemaps de las guías van en `robots.txt`
- `legal/` y `en/legal/`: aviso legal, privacidad y cookies. Los datos
  del titular (razón social, NIF, domicilio) se añaden al constituir la
  sociedad
- `fonts/manrope/`: Manrope autoalojada (copia de `brand/fonts/`); la
  web no carga nada de Google Fonts
- `img/hero-placeholder.svg`: foto provisional del hero (una chola en
  la arena) hasta tener la real
- Canales del estudio en el pie y en `sameAs`: Instagram
  (`instagram.com/sanchesque`) y Telegram (`t.me/sanchesque`). GIPHY
  (`giphy.com/channel/sanchesque`) vuelve cuando GIPHY apruebe el canal
  de marca: hasta entonces da 404. WhatsApp existe pero no se publica;
  en el contacto sigue en gris (`.soon`)
- Estadísticas: GoatCounter, sin cookies, código `sanchesque`
  (`https://sanchesque.goatcounter.com`)
- `404.html`: página de error bilingüe que Workers sirve para
  cualquier ruta que no existe (rutas absolutas, `noindex`)
- `robots.txt` y `sitemap.xml`: indexación; el sitemap declara las dos
  versiones con `hreflang`. Al añadir una página, se añade aquí
- Cada página lleva `canonical`, Open Graph/Twitter (imagen
  `img/brand/og-image.png`) y datos estructurados `Organization`
- `scripts/lang.js`: selector de idioma: recuerda la elección del
  visitante y, si eligió inglés, lo lleva a `/en/` al volver a `/`
- `styles/brand/sanchesque.css`: tokens de la marca (copia de `brand/dist/`, no editar)
- `styles/site.css`: capa propia de la web: escala editorial y componentes
- `img/brand/`: logos (principal y horizontal) y favicons (copias de `brand/logos/`, no editar)
- `scripts/sync_brand.sh`: refresca las copias desde `../brand`
- `scripts/sync_garaticker.sh help [artists]`: genera las guías en el
  repo de Garaticker y copia la salida a `garaticker/` y
  `en/garaticker/`; se niega a copiar borradores y nunca lee
  `site/internal/`. Las copias no se editan aquí
- `scripts/check_site.py`: antes de subir; busca rayas, enlaces internos
  rotos, páginas sin su versión en `/en/` y páginas que faltan en el
  sitemap, más los chequeos SEO C-01..C-17 y avisos W-01..W-04. Con
  `_site` como argumento revisa lo que se publica (incluye C-16, que
  exige las reglas 301 de `…/help/*/sitemap.xml` en `_redirects`). Con
  `--live` corre los chequeos en vivo L-01..L-05 contra la web en
  producción
- `scripts/build_site.sh`: copia en `_site/` solo lo que se publica (una
  lista cerrada). Lo usa la Action; `README.md`, `HANDOFF.md` y los
  scripts internos no salen. Un archivo público nuevo se añade aquí
- `scripts/publish.sh`: pipeline local de publicación (check del repo,
  build, check de `_site`, push, espera del run «Push on master» de
  Workers Builds vía `gh` y check `--live`); guarda la salida en
  `logs/`. Con `--no-push` solo comprueba y construye. El push necesita
  el sí de Alex en el chat de la sesión
- `scripts/seo_weekly.sh` y `scripts/seo_monthly.sh`: rastreo semanal
  (checks en vivo + GSC/Bing vía API, L-06) e informe mensual de la
  subsesión «Sanchesque.com · SEO»; guardan sus datos en `docs/seo/`
- `.github/workflows/post-deploy.yml`: repite `check_site.py --live`
  tras «Push on master» en `master` y falla si L-01..L-05 no pasan;
  también se lanza a mano con workflow_dispatch (el trigger
  `workflow_run` no engancha con los runs «dynamic» de Workers Builds)

## Despliegue

Cloudflare Workers con archivos estáticos (decisión 0014), sin script de
Worker. Workers Builds publica con cada push a `master`: construye
`_site/` con `scripts/build_site.sh`, lo revisa con
`check_site.py _site` y despliega con `npx wrangler deploy`. Solo se
sirve `_site/`. En local se publica con `scripts/publish.sh` (mismo
pipeline más la espera del despliegue y los checks en vivo).

- `wrangler.jsonc`: nombre `sanchesque-website`, carpeta `_site`,
  dominios `sanchesque.com` y `www.sanchesque.com` (una regla de la zona
  manda `www` a `sanchesque.com` con un 301) y la vista previa en
  `sanchesque-website.sanchesque-studios.workers.dev`. Sin secretos.
- `_headers`: HSTS sin subdominios (el panel y los chats van en otros
  proveedores), `nosniff`, `Referrer-Policy`, CSP (en modo informe al
  principio), aislamiento, reglas de especulación, fuentes a 30 días e
  imágenes a 7. `build_site.sh` lo copia a `_site/` junto con
  `speculationrules.json` y genera `_redirects` (301 de `/carpeta` a
  `/carpeta/`).
- Las demás ramas generan vistas previas en workers.dev.
- Prueba local: `sh scripts/build_site.sh && npx wrangler@4.156.0 dev --port 8788`.

## Derechos

© Sanchesque Studios. Todos los derechos reservados: el código, los
textos, las imágenes y la marca de este repo son públicos para consulta,
pero no se pueden reutilizar sin permiso. La fuente Manrope tiene su
propia licencia: `fonts/manrope/OFL.txt`.
