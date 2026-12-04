#!/bin/sh
# Rastreo semanal de sanchesque.com (subsesión «Sanchesque.com · SEO»).
# 1. check_site.py --live (L-01..L-05) y los chequeos locales.
# 2. Fetch de Google Search Console (cuenta de servicio) y de Bing
#    Webmaster Tools (API key del llavero): sitemaps y tráfico.
# Guarda todo con fecha (UTC) en docs/seo/ y alerta (exit 2) si:
#   - falla L-03 o L-04 (404 que pediría la ayuda, H-A1)
#   - algún chequeo local da error
#   - algún sitemap de GSC/Bing tiene warnings o errores, o Bing no es Success
# Uso: scripts/seo_weekly.sh   (cron semanal; también vale a mano tras un despliegue)
set -u
cd "$(dirname "$0")/.."
D=$(date -u +%Y-%m-%d)
out="docs/seo/live-$D.txt"
alert=0

python3 scripts/check_site.py --live > "$out" 2>&1
code=$?
echo "guardado: $out (exit $code)"
grep -q 'ERROR: L-0[34]' "$out" && { echo "ALERTA: fallan L-03/L-04:" >&2; grep 'ERROR: L-0[34]' "$out" >&2; alert=1; }
grep -q '^ERROR' "$out" && { echo "ALERTA: hay errores locales:" >&2; grep '^ERROR' "$out" >&2; alert=1; }

# --- Google Search Console (venv con google-api-python-client) ---
GSC_PY="$HOME/.venvs/gsc/bin/python"
if [ -x "$GSC_PY" ] && [ -f "$HOME/.secrets/gsc-sa.json" ]; then
  if GSC_SA_FILE="$HOME/.secrets/gsc-sa.json" "$GSC_PY" docs/seo/gsc_fetch.py >> "$out" 2>&1; then
    echo "GSC: datos en docs/seo/gsc-$D/"
  else
    echo "ALERTA: gsc_fetch.py falló" >&2; alert=1
  fi
  # L-06: sitemaps de GSC sin warnings ni errores
  "$GSC_PY" - "$D" >> "$out" 2>&1 <<'PYEOF' || alert=1
import json, sys, glob
bad = []
for f in glob.glob(f"docs/seo/gsc-{sys.argv[1]}/sitemaps.json"):
    for s in json.load(open(f)).get("sitemap", []):
        if int(s.get("warnings") or 0) or int(s.get("errors") or 0):
            bad.append(f"{s['path']}: warnings={s['warnings']} errors={s['errors']}")
if bad:
    print("ALERTA L-06 GSC: " + "; ".join(bad), file=sys.stderr)
    sys.exit(1)
PYEOF
else
  echo "aviso: sin venv GSC o sin SA, se salta GSC" >&2
fi

# --- Bing Webmaster Tools (API key en el llavero) ---
if KEY=$(security find-generic-password -s "bing-webmaster-api-key" -w 2>/dev/null) && [ -n "$KEY" ]; then
  K=$(printf '%s' "$KEY" | python3 -c "import urllib.parse,sys;print(urllib.parse.quote(sys.stdin.read(),safe=''))")
  SU=$(printf '%s' "https://sanchesque.com" | python3 -c "import urllib.parse,sys;print(urllib.parse.quote(sys.stdin.read(),safe=''))")
  mkdir -p "docs/seo/bing-$D"
  for feed in "https://sanchesque.com/sitemap.xml" "https://sanchesque.com/garaticker/help/sitemap.xml" "https://sanchesque.com/en/garaticker/help/sitemap.xml"; do
    F=$(printf '%s' "$feed" | python3 -c "import urllib.parse,sys;print(urllib.parse.quote(sys.stdin.read(),safe=''))")
    # the key goes to curl on stdin (printf is a builtin), never in argv where ps shows it
    printf 'url = "%s"\n' "https://ssl.bing.com/webmaster/api.svc/json/GetFeedDetails?siteUrl=$SU&feedUrl=$F&apikey=$K" | curl -s --max-time 20 -K - \
      -o "docs/seo/bing-$D/$(printf '%s' "$feed" | md5sum | cut -c1-6).json"
  done
  printf 'url = "%s"\n' "https://ssl.bing.com/webmaster/api.svc/json/GetRankAndTrafficStats?siteUrl=$SU&apikey=$K" | curl -s --max-time 20 -K - \
    -o "docs/seo/bing-$D/rank.json"
  unset KEY K SU F
  # L-06: feeds de Bing en Success
  python3 - "$D" >> "$out" 2>&1 <<'PYEOF' || alert=1
import json, sys, glob
bad = []
for f in glob.glob(f"docs/seo/bing-{sys.argv[1]}/*.json"):
    if f.endswith("rank.json"):
        continue
    for x in json.load(open(f)).get("d", []):
        if x.get("Status") != "Success":
            bad.append(f"{x.get('Url')}: {x.get('Status')}")
if bad:
    print("ALERTA L-06 Bing: " + "; ".join(bad), file=sys.stderr)
    sys.exit(1)
PYEOF
  echo "Bing: datos en docs/seo/bing-$D/"
else
  echo "aviso: sin API key de Bing en el llavero, se salta Bing" >&2
fi

[ "$alert" = 1 ] && exit 2
exit "$code"
