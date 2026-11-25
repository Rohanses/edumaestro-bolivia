#!/bin/bash
# Arma los «Juegos para imprimir» del Espacio familia (versión casa de los packs) en
# public/packs/casa/: <pack>.pdf (blanco y negro), <pack>-color.pdf y sus miniaturas en
# public/packs/casa/hojas/ y hojas-color/ (<pack>-<n>.jpg, la 1 es la guía).
# Parte de las hojas del maestro: primero genera las de armar.sh (html/ y html-color/).
set -euo pipefail
D="$(cd "$(dirname "$0")" && pwd)"
R="$(cd "$D/../.." && pwd)"
cd "$R"
node -e "
import('./src/lib/packsDidacticos.js').then((m) => {
  const o = {}
  for (const p of m.PACKS) o[p.id] = { pack: p, guia: m.GUIAS[p.id], hojas: m.hojasDe(p) }
  require('fs').writeFileSync('$D/guias.json', JSON.stringify(o, null, 1))
})"
rm -rf "$D"/html-familia "$D"/html-familia-color "$D"/pdf-familia "$D"/pdf-familia-color
for color in 0 1; do
  PACK_COLOR=$color python3 "$D/generar.py" >/dev/null
  PACK_COLOR=$color python3 "$D/familia.py"
  PACK_COLOR=$color python3 "$D/familia_tiendita.py"
done
node "$D/pdf-familia.cjs"
mkdir -p public/packs/casa/hojas public/packs/casa/hojas-color
IDS=$(ls "$D"/pdf-familia/*-00-guia.pdf | xargs -n1 basename | sed 's/-00-guia.pdf//')
for suf in "" "-color"; do
  for id in $IDS; do
    hojas=$(ls "$D"/pdf-familia$suf/$id-*.pdf | sort)
    pdfunite $hojas "public/packs/casa/$id$suf.pdf"
    i=1
    for f in $hojas; do
      pdftoppm -r 40 -jpeg -jpegopt quality=72 -f 1 -l 1 -singlefile "$f" "public/packs/casa/hojas$suf/$id-$i"
      i=$((i+1))
    done
  done
done
echo "Listo: public/packs/casa"
