# H-M4 · PageSpeed/Lighthouse del resto de URL (2026-12-13)

Medido por la sesión «Sanchesque.com» por orden de Alex (13-dic-2026),
con `npx lighthouse` headless (Chrome local) contra producción, solo
categoría `performance`, estrategia móvil. La API pública de PageSpeed
devolvía 429 (cuota anónima agotada), por eso Lighthouse local. `/`
tenía 100 en la lectura anterior.

| URL | perf | FCP | LCP | CLS | TBT | TTI |
|---|---|---|---|---|---|---|
| `/en/` | 70 (1.ª pasada) / **98** (repetición) | 1,1 s | 1,2 s | 0 | 160 ms | 1,5 s |
| `/tabaibi/` | **100** | 1,0 s | 1,0 s | 0 | 0 ms | 1,0 s |
| `/en/tabaibi/` | **100** | 0,9 s | 0,9 s | 0 | 0 ms | 0,9 s |
| `/garaticker/` | **100** | 1,0 s | 1,0 s | 0 | 0 ms | 1,0 s |
| `/en/garaticker/` | **100** | 1,0 s | 1,0 s | 0 | 0 ms | 1,0 s |
| `/garaticker/help/faq/` | **100** | 1,2 s | 1,2 s | 0,002 | 0 ms | 1,2 s |
| `/en/garaticker/help/faq/` | **100** | 1,1 s | 1,1 s | 0,002 | 10 ms | 1,9 s |

Conclusión: H-M4 cerrado. Todas las URL en 98-100; el 70 de la primera
pasada de `/en/` fue ruido de la corrida (TBT 2,1 s), en la repetición
98 con TBT 160 ms. Sin CLS apreciable ni bloqueo real. Nada que optimizar.
