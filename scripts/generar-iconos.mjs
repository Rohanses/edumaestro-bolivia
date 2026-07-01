// Genera los íconos PWA (public/icons/*.png) a partir del diseño del logo:
// rayo en colores de la bandera boliviana sobre azul de marca. Mantener en
// sincronía con src/components/Logo.jsx.
// Uso: node scripts/generar-iconos.mjs  (desde la raíz del proyecto)
import sharp from 'sharp'
import { mkdirSync } from 'node:fs'

const RAYO = 'M7.5 27 28.5 4.5 24 21h16.5L19.5 43.5 24 27H7.5Z'
const BOLIVIA = { rojo: '#DA291C', amarillo: '#FFD100', verde: '#007A33' }

// Fondo a sangre completa (requisito de los íconos maskable) y el rayo al 80%
// centrado, dentro de la "zona segura" que los launchers pueden recortar.
const svg = (px) => `<svg xmlns="http://www.w3.org/2000/svg" width="${px}" height="${px}" viewBox="0 0 48 48">
  <defs>
    <linearGradient id="fondo" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#0a4fd6"/>
      <stop offset="1" stop-color="#002a73"/>
    </linearGradient>
    <clipPath id="rayo"><path d="${RAYO}"/></clipPath>
  </defs>
  <rect width="48" height="48" fill="url(#fondo)"/>
  <g transform="translate(24 24) scale(0.8) translate(-24 -24)">
    <g clip-path="url(#rayo)">
      <rect x="4" y="4.5" width="40" height="13" fill="${BOLIVIA.rojo}"/>
      <rect x="4" y="17.5" width="40" height="13" fill="${BOLIVIA.amarillo}"/>
      <rect x="4" y="30.5" width="40" height="13" fill="${BOLIVIA.verde}"/>
    </g>
    <path d="${RAYO}" fill="none" stroke="rgba(255,255,255,0.9)" stroke-width="1.5" stroke-linejoin="round"/>
  </g>
</svg>`

mkdirSync('public/icons', { recursive: true })
for (const px of [192, 512]) {
  await sharp(Buffer.from(svg(px))).png().toFile(`public/icons/pwa-${px}x${px}.png`)
  console.log(`✓ public/icons/pwa-${px}x${px}.png`)
}
