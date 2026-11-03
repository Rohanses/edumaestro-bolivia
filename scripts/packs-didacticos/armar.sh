#!/bin/bash
# Arma los PDF de los packs y sus miniaturas en public/packs/.
# Necesita python3, node con playwright, pdfunite y pdftoppm (poppler) e internet
# para la letra Andika (Google Fonts).
set -euo pipefail
D="$(cd "$(dirname "$0")" && pwd)"
R="$(cd "$D/../.." && pwd)"
cd "$R"
# La guía impresa sale de los mismos datos que muestra la app.
node -e "
import('./src/lib/packsDidacticos.js').then((m) => {
  const o = {}
  for (const p of m.PACKS) o[p.id] = { pack: p, guia: m.GUIAS[p.id], hojas: m.hojasDe(p) }
  require('fs').writeFileSync('$D/guias.json', JSON.stringify(o, null, 1))
})"
python3 "$D/generar.py"
node "$D/pdf.cjs"
mkdir -p public/packs/pdf public/packs/hojas
for m in tiendita:p1 lectura:p2 rincones:p3 sonidos:p4 llama:p5 charla:p6; do
  id=${m%%:*}; pre=${m##*:}
  pdfunite $(ls "$D"/pdf/$pre-*.pdf | sort) "public/packs/pdf/$id.pdf"
  i=1
  for f in $(ls "$D"/pdf/$pre-*.pdf | sort); do
    pdftoppm -r 40 -jpeg -jpegopt quality=72 -f 1 -l 1 -singlefile "$f" "public/packs/hojas/$id-$i"
    i=$((i+1))
  done
done
echo "Listo: public/packs/pdf y public/packs/hojas"
