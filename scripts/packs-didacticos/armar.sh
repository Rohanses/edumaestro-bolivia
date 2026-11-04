#!/bin/bash
# Arma los PDF de los packs y sus miniaturas en public/packs/, en dos versiones:
#   <pack>.pdf        blanco y negro, para colorear y fotocopiar
#   <pack>-color.pdf  a colores (aguayo y dibujos pintados)
# Necesita python3 (con numpy y scipy para colorear.py y portadas.py), node con playwright,
# pdfunite y pdftoppm (poppler) e internet para la letra Andika (Google Fonts).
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
python3 "$D/colorear.py"
python3 "$D/portadas.py"
mkdir -p public/packs/pdf public/packs/hojas public/packs/hojas-color
# El número de cada pack es su lugar en PACKS: el pack N tiene sus hojas en pdf/pN-*.pdf.
IDS=$(node -e "console.log(Object.keys(require('$D/guias.json')).join(' '))")
for color in 0 1; do
  suf=$([ $color = 1 ] && echo -color || echo)
  PACK_COLOR=$color python3 "$D/generar.py"
  PACK_COLOR=$color node "$D/pdf.cjs"
  n=1
  for id in $IDS; do
    hojas=$(ls "$D"/pdf$suf/p$n-*.pdf | sort)
    pdfunite $hojas "public/packs/pdf/$id$suf.pdf"
    i=1
    for f in $hojas; do
      pdftoppm -r 40 -jpeg -jpegopt quality=72 -f 1 -l 1 -singlefile "$f" "public/packs/hojas$suf/$id-$i"
      i=$((i+1))
    done
    n=$((n+1))
  done
done
echo "Listo: public/packs/pdf, public/packs/hojas y public/packs/hojas-color"
