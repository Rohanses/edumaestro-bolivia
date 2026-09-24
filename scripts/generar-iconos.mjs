// Genera los íconos PWA (public/icons/*.png) a partir del diseño del logo:
// rayo en colores de la bandera boliviana sobre azul de marca. Mantener en
// sincronía con src/components/Logo.jsx.
//
// AQUÍ EL RAYO VA PLANO, y no es un descuido: el ícono del celular y el de la
// pestaña son imágenes fijas del sistema operativo, así que no pueden girar ni
// llevar el relieve por capas. Lo que sí comparten con el logo de la app es la
// CARA: las bandas en diagonal, que son las que dejan que el rayo se siga
// leyendo a 22 px (con las tres franjas horizontales de antes se volvía un
// borrón tricolor). El volumen se simula con una sombra proyectada del rayo.
// Uso: node scripts/generar-iconos.mjs  (desde la raíz del proyecto)
import sharp from 'sharp'
import { mkdirSync } from 'node:fs'

const RAYO = 'M8.5 26.5 28.8 4.6 24.4 20.6h15.9L20 43.2l4.4-16.7H8.5Z'
// La misma sombra, desplazada: da el relieve sin poder usar capas.
const SOMBRA = 'M9.6 27.2 29.9 5.3 25.5 21.3h15.9L21.1 43.9l4.4-16.7H9.6Z'
const BOLIVIA = { rojo: '#DA291C', amarillo: '#FFD100', verde: '#007A33' }

// Fondo a sangre completa (requisito de los íconos maskable) y el rayo al 80%
// centrado, dentro de la "zona segura" que los launchers pueden recortar.
const svg = (px) => `<svg xmlns="http://www.w3.org/2000/svg" width="${px}" height="${px}" viewBox="0 0 48 48">
  <defs>
    <linearGradient id="fondo" x1="0" y1="0" x2="0.8" y2="1">
      <stop offset="0" stop-color="#1f63ea"/>
      <stop offset="1" stop-color="#07286b"/>
    </linearGradient>
    <linearGradient id="luz" x1="0" y1="0" x2="0.7" y2="1">
      <stop offset="0" stop-color="#ffffff" stop-opacity="0.45"/>
      <stop offset="0.5" stop-color="#ffffff" stop-opacity="0"/>
    </linearGradient>
    <clipPath id="rayo"><path d="${RAYO}"/></clipPath>
  </defs>
  <rect width="48" height="48" fill="url(#fondo)"/>
  <g transform="translate(24 24) scale(0.8) translate(-24 -24)">
    <path d="${SOMBRA}" fill="#021235" opacity="0.5"/>
    <g clip-path="url(#rayo)">
      <g transform="rotate(-28 24 24)">
        <rect x="-14" y="-14" width="76" height="33.1" fill="${BOLIVIA.rojo}"/>
        <rect x="-14" y="19.1" width="76" height="10" fill="${BOLIVIA.amarillo}"/>
        <rect x="-14" y="29.1" width="76" height="33" fill="${BOLIVIA.verde}"/>
      </g>
      <rect width="48" height="48" fill="url(#luz)"/>
    </g>
  </g>
</svg>`

mkdirSync('public/icons', { recursive: true })
for (const px of [192, 512]) {
  await sharp(Buffer.from(svg(px))).png().toFile(`public/icons/pwa-${px}x${px}.png`)
  console.log(`✓ public/icons/pwa-${px}x${px}.png`)
}
