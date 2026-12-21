# Dibujos 3D de los juegos (monedas, billetes, figuras, cuerpos)

Imágenes renderizadas con three.js en Chromium sin pantalla (19-12-2026).

1. En una carpeta aparte: `npm i three@0.187.0`, copia aquí los `.html` y, para los
   billetes, `public/familia/tiendita/b*.webp`.
2. `python3 -m http.server 8765` en esa carpeta.
3. `node render.cjs` (monedas), `node renderb.cjs` (billetes), `node rendergeo.cjs`
   (polígonos y cuerpos). Chromium necesita `--use-angle=swiftshader` (ya va en los scripts).
4. Recorta el borde vacío y pásalo a webp (256 px monedas, 480 billetes, 300 figuras) en
   `public/familia/dinero/` y `public/familia/3d/geo/`. Si cambia el alto de una imagen,
   actualízalo en `dinero.js` / `figuras3d.js`.


Billetes (21-12-2026): antes de `renderb.cjs`, corre `python3 billete-grande.py` en la misma carpeta:
pone el valor («Bs 10») grande en el centro y deja `tex/bNN.png`, que es lo que lee `bill.html`.
Planetas: `planeta.html?p=<nombre>` + `renderp.cjs` → `public/familia/3d/planetas/` (160 px).
