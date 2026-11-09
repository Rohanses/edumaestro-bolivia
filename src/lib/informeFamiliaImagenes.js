import { REGIONES } from './informeFamilia.js'
import { img3d } from './juegosFamilia/imagenes3d.js'

/**
 * Los dibujos 3D del informe de la familia, listos para jsPDF (que no lee
 * webp): se pasan por un canvas a PNG (los íconos, con transparencia) o JPEG
 * (el paisaje). Si uno no carga (sin señal), el informe sale sin ese dibujo.
 */
function cargar(url) {
  return new Promise((ok, mal) => {
    const im = new Image()
    im.onload = () => ok(im)
    im.onerror = mal
    im.src = url
  })
}

async function icono(nombre, lado = 160) {
  const im = await cargar(img3d(nombre))
  const c = document.createElement('canvas')
  const k = Math.min(1, lado / Math.max(im.naturalWidth, im.naturalHeight))
  c.width = Math.round(im.naturalWidth * k)
  c.height = Math.round(im.naturalHeight * k)
  c.getContext('2d').drawImage(im, 0, 0, c.width, c.height)
  return { data: c.toDataURL('image/png'), formato: 'PNG' }
}

/**
 * La banda de la portada (todo el ancho de la hoja × 40 mm) con el velo
 * blanco ya pintado a la izquierda: en el canvas el degradado sale parejo;
 * dibujado en el PDF quedaba con franjas.
 *
 * Sale de public/familia/informe/banda-*.jpg (1536 px de ancho, recortada del
 * dibujo original del banco de los Packs). El paisaje de los juegos (240 px)
 * se veía pixelado estirado a 21 cm (dueño, 09-11-2026); queda de respaldo.
 */
async function escena(region, proporcion) {
  const im = await cargar(`/familia/informe/banda-${region.banda}.jpg`).catch(() => cargar(img3d(region.escena)))
  const w = Math.min(1600, im.naturalWidth)
  const h = Math.round(w / proporcion)
  const c = document.createElement('canvas')
  c.width = w
  c.height = h
  const g = c.getContext('2d')
  g.imageSmoothingQuality = 'high'
  const altoFuente = Math.min(im.naturalHeight, im.naturalWidth / proporcion)
  const top = Math.max(0, (im.naturalHeight - altoFuente) * 0.62)
  g.drawImage(im, 0, top, im.naturalWidth, altoFuente, 0, 0, w, h)
  const velo = g.createLinearGradient(0, 0, w * 0.7, 0)
  velo.addColorStop(0, 'rgba(255,255,255,0.92)')
  velo.addColorStop(1, 'rgba(255,255,255,0)')
  g.fillStyle = velo
  g.fillRect(0, 0, w, h)
  return { data: c.toDataURL('image/jpeg', 0.88), formato: 'JPEG', conVelo: true }
}

const ICONOS = {
  diana: 'ic-diana',
  medalla: 'ic-medalla',
  racha: 'ic-racha',
  mando: 'ic-mando',
  estrella: 'ic-estrella',
  moneda: 'ic-moneda',
  lupa: 'ic-lupa',
  planta: 'ic-planta',
}

/** Todos los dibujos del informe para esa región; los que fallan quedan fuera. */
export async function imagenesInforme(region, proporcionBanda) {
  const r = REGIONES[region] ?? REGIONES.bolivia
  const tareas = {
    escena: escena(r, proporcionBanda),
    animal: icono(r.animal, 240),
    ...Object.fromEntries(Object.entries(ICONOS).map(([k, n]) => [k, icono(n)])),
  }
  const res = await Promise.allSettled(Object.values(tareas))
  return Object.fromEntries(
    Object.keys(tareas)
      .map((k, i) => [k, res[i].status === 'fulfilled' ? res[i].value : null])
      .filter(([, v]) => v),
  )
}
