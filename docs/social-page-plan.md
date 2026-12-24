# Plan: página `/social/` y enlaces a GIPHY

- **Estado:** publicada el 24-dic-2026 con la URL de LinkedIn
  (llegó por Marca). Revisada por SEO, con el sí de Alex. GIPHY se añade después (D-07).
- **Origen:** dos peticiones de Marca · Social en `admin/web-backlog.md`
  (24-nov). Textos de cada red en `brand/social/copy-2026-11-24.md`; borrador de
  la página en `brand/social/social-page-2026-11-24.md`.
- **No es público:** `docs/` no está en `scripts/build_site.sh`.

## 1. Qué es

Una página bilingüe (`/social/` y `/en/social/`) con el índice de los
perfiles públicos del estudio. Es el
enlace que irá en la bio de Instagram (copy de Marca · Social).

## 2. Decidido por Alex (24-nov)

1. **Perfiles del estudio:** Instagram, Telegram y LinkedIn. WhatsApp
   Business queda fuera: Alex decidió después, en Gestión, que es «Solo
   clientes» (el número no se publica ni se enlaza; aviso de Marca).
2. **Productos sin cuentas propias:** todo va desde las cuentas del
   estudio (Alex, 24-nov). `@garaticker_bot` es solo interno y no se
   enlaza en ningún sitio; `t.me/sanchesque` es para escribir al
   estudio, no para conseguir stickers (Alex, 22-dic): su línea en la
   página es «escríbenos por Telegram» / «message us on Telegram», y los
   stickers están en `/garaticker/`. Tabaibi no tiene
   canal. Los dos salen en Instagram como destacados de `@sanchesque`.
3. **GIPHY:** entra en `/social/` el mismo día que en el pie, el
   `sameAs`, la página de Garaticker y el perfil de GitHub (D-07).
4. **Acceso:** solo desde el pie (un enlace en la fila de canales).
   No va en el menú.
5. **Textos de la página** (título, intro, una línea por perfil, es/en):
   los escribe Marca · Social y los aprueba Alex.

## 3. Lo que bloquea cada pieza

| Pieza | Estado | Desbloquea |
|---|---|---|
| La página entera | Publicada (24-dic) | Nada |
| Instagram | `https://www.instagram.com/sanchesque` (ya en el pie) | Nada |
| Telegram | `https://t.me/sanchesque` (ya en el pie) | Nada |
| LinkedIn | `https://www.linkedin.com/company/sanchesque` | Nada |
| GIPHY | Canal de marca sin aprobar | D-07 y su URL |
| Textos | Aprobados de nuevo por Alex el 22-dic en `brand/social/social-page-2026-11-24.md` | Nada |

## 4. Cómo se construiría

- Archivos `social/index.html` y `en/social/index.html`, con la misma
  cabecera, pie, `hreflang`, canónica, Open Graph y GoatCounter que el
  resto. Carpeta nueva: añadirla a `scripts/build_site.sh` (si no, no
  se publica) y a los dos sitemaps.
- Enlaces en texto, sin iconos de terceros, con la regla monocroma de
  la marca (website-plan §4). `rel="me"` en los perfiles del estudio.
- Lo que se enlace aquí se enlaza también en el `sameAs` de la portada
  (solo perfiles del estudio) y, si encaja, en el pie.
- `check_site.py` en verde; la subsesión «Sanchesque.com · SEO» revisa
  la página antes de subirla.
- Se sube aplastado con el sí de Alex en el chat de esta sesión, y se
  comprueba en vivo.

## 5. Preguntas abiertas

1. ¿Se enlazan las tiendas de Garaticker (App Store, Google Play) en
   `/social/` cuando existan, o solo en su página?
2. Orden de los perfiles en la página.

Resuelta el 24-dic (SEO): la página se indexa y va en el sitemap.

Resueltas el 24-nov (Marca): qué es la Fase 1 y qué canales de producto
entran (arriba, en «Estado» y §2).
