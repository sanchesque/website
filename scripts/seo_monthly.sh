#!/bin/sh
# Crea el informe mensual SEO a partir de la plantilla (subsesión «Sanchesque.com · SEO»).
# Rellena la cabecera con el mes, el último despliegue publicado y el último
# rastreo semanal guardado. Uso:
#   scripts/seo_monthly.sh
set -eu
cd "$(dirname "$0")/.."
D=$(date -u +%Y-%m-%d)
M=$(date -u +%Y-%m)
out="docs/seo/monthly-$M.md"
hash=$(git log -1 --format='%h' origin/master 2>/dev/null || git log -1 --format='%h')
live=$(ls docs/seo/live-*.txt 2>/dev/null | sort | tail -1)
sed -e "s/^# Plantilla de informe mensual SEO/# Informe mensual SEO $M/" -e "s/AAAA-MM-DD/$D/g" -e "s/AAAA-MM/$M/g" \
    -e "s/hash(es) de \`master\`/hash de \`origin\/master\`: \`$hash\`/" \
    -e "s|salidas en \`docs/seo/live-\*.txt\`|última: \`$live\`|" \
    docs/seo/monthly-report-template.md > "$out"
echo "creado: $out (despliegue $hash, último live: ${live:-ninguno})"
