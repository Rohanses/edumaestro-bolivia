# Íconos de la app al estilo búho (30-12-2026)

El dueño pidió los íconos al estilo «Conversación con el búho»: el de la app en el
celular (PDCFast y CHISPA) y los de dentro de las pantallas.

## Ícono de la app y logo

- **PDCFast**: el búho (`public/buho.webp`) sobre lavanda, el fondo de la app, con el
  rayo tricolor de siempre hecho de arcilla. El logo de la cabecera es el mismo dibujo
  (`public/icons/logo-buho.webp`) y el rayo solo (`public/icons/rayo-arcilla.webp`) es
  el que gira cuando la app trabaja.
- **CHISPA**: el búho sobre la noche de CHISPA con sus letras de globo (dueño,
  17-12-2026: «con las letras que ya tenemos»; `letras-chispa.png` son esas letras con
  transparencia, sacadas del ícono anterior).

Para regenerar, desde la raíz:

```sh
python3 scripts/iconos-buho/generar.py
```

`rayo.png` es el render 3D del rayo. Sólo hace falta volver a sacarlo si cambia su forma:
en una carpeta aparte `npm i three@0.187.0`, copia `rayo.html` y `render.cjs`, sirve la
carpeta con `python3 -m http.server 8765` y corre `node render.cjs rayo.png`
(Chromium con `--use-angle=swiftshader`, ya va en el script). three NO entra en el
`package.json` de la app: es sólo para dibujar.

Los «maskable» llevan todo al 80 %: el celular los recorta en círculo.

**Un ícono nuevo va con nombre nuevo, nunca encima del viejo.** `public/.htaccess` sirve
todas las imágenes con `max-age` de un año e `immutable`: el CDN de Hostinger y los
celulares guardan la imagen vieja aunque el archivo cambie (pasó el 30-12-2026, el primer
día del búho: pdcfaster.com seguía mostrando el rayo azul). Por eso los íconos se llaman
`buho-*.png`; si se vuelven a cambiar, otro nombre (y actualizar manifests, index.html y
`marcaChispa.js`).

## Íconos 3D de dentro de las pantallas

`public/buho/ic-*.webp` (160 px): casa, calendario, cámara, gráfico, impresora,
rompecabezas, avión, teatro, estudiantes, hoja, mensaje, engranaje, clip, salvavidas,
ojo y perfil. Se generaron en una sola hoja con Figma (archivo «Juegos familia · íconos
3D», el mismo de los íconos de los juegos), así que tienen el mismo estilo que
`public/familia/3d/ic-*`. Qué emoji reemplaza cada uno: `src/lib/iconos3d.js`.
