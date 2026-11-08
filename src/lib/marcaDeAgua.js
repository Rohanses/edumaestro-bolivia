/**
 * El escudo aclarado para la marca de agua del centro de la hoja.
 *
 * POR QUÉ se prepara aquí y no en cada generador: Word no deja aclarar una
 * imagen desde la librería `docx`, y el PDF del Cuaderno la dibuja encima del
 * contenido. Las dos cosas se resuelven igual: un PNG en gris, casi
 * transparente, que se ve como un sello de agua y no tapa el texto. Necesita
 * <canvas>, así que sólo corre en el navegador; sin él (tests en Node) no hay
 * marca y el documento sale igual.
 */

const LADO = 600
// Cuánto se ve: con más de ~0,1 la marca empieza a ensuciar la fotocopia.
export const OPACIDAD_MARCA = 0.085

function cargar(src) {
  return new Promise((resolve, reject) => {
    const img = new Image()
    img.onload = () => resolve(img)
    img.onerror = reject
    img.src = src
  })
}

/** «data:image/…» del escudo → «data:image/png» en gris y casi transparente, o null. */
export async function aclararParaMarca(dataUrl, opacidad = OPACIDAD_MARCA) {
  if (!dataUrl || typeof document === 'undefined') return null
  try {
    const img = await cargar(dataUrl)
    const lienzo = document.createElement('canvas')
    lienzo.width = LADO
    lienzo.height = LADO
    const ctx = lienzo.getContext('2d')
    if (!ctx) return null
    const escala = Math.min(LADO / img.width, LADO / img.height)
    const w = img.width * escala
    const h = img.height * escala
    ctx.drawImage(img, (LADO - w) / 2, (LADO - h) / 2, w, h)
    const datos = ctx.getImageData(0, 0, LADO, LADO)
    const p = datos.data
    for (let i = 0; i < p.length; i += 4) {
      // Gris por luminancia, y la transparencia propia del escudo se respeta:
      // un escudo subido con fondo blanco no deja un cuadrado gris.
      const gris = 0.299 * p[i] + 0.587 * p[i + 1] + 0.114 * p[i + 2]
      const blancura = gris > 245 ? 0 : 1
      p[i] = p[i + 1] = p[i + 2] = Math.round(gris * 0.55)
      p[i + 3] = Math.round(p[i + 3] * opacidad * blancura)
    }
    ctx.putImageData(datos, 0, 0)
    return lienzo.toDataURL('image/png')
  } catch {
    return null
  }
}

/** Un archivo publicado (el escudo de Bolivia incluido) como data URL, o null. */
export async function dataUrlDe(url) {
  try {
    const r = await fetch(url)
    if (!r.ok) return null
    const blob = await r.blob()
    return await new Promise((resolve, reject) => {
      const lector = new FileReader()
      lector.onload = () => resolve(lector.result)
      lector.onerror = () => reject(lector.error)
      lector.readAsDataURL(blob)
    })
  } catch {
    return null
  }
}
