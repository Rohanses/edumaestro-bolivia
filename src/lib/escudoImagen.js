/**
 * Arreglar la foto del escudo en el propio celular: enderezar, recortar,
 * centrar, brillo y contraste, quitar el fondo blanco y darle forma.
 *
 * POR QUÉ aquí y no con IA: no cuesta nada por uso, funciona sin señal una vez
 * cargada la foto, y no inventa letras ni cambia símbolos, que es justo lo que
 * no puede pasarle al escudo de un colegio (pedido del usuario, 14-10-2026).
 *
 * La regla de oro: el escudo nunca se estira. Siempre se ENCAJA en un cuadrado
 * (como `object-fit: contain`) y el cuadrado es lo que se guarda, así el Word y
 * el PDF lo pueden dibujar con ancho = alto sin deformarlo.
 */

export const LADO_ESCUDO = 600

export const AJUSTES_INICIALES = {
  giro: 0, // grados, para enderezar una foto torcida
  cuarto: 0, // 0, 90, 180 o 270: la foto salió de costado
  zoom: 1, // 1 = el escudo entero; más = recorta el borde
  dx: 0, // corrimiento en % del lado, para centrar
  dy: 0,
  brillo: 1,
  contraste: 1,
  sinFondo: false,
  forma: 'original', // 'original' | 'circular' | 'sello'
}

export const FORMAS_ESCUDO = [
  { id: 'original', nombre: 'Original' },
  { id: 'circular', nombre: 'Circular' },
  { id: 'sello', nombre: 'Tipo sello' },
]

/** Cuánto se escala la imagen para que entre ENTERA en el cuadrado (contain). */
export function escalaContain(ancho, alto, lado = LADO_ESCUDO, margen = 0.92) {
  if (!ancho || !alto) return 1
  return Math.min(lado / ancho, lado / alto) * margen
}

/**
 * Vuelve transparente el blanco que TOCA EL BORDE, avanzando de vecino en
 * vecino. El blanco de adentro del escudo (letras, franjas) queda, porque no
 * está conectado al borde: un umbral global lo borraba también.
 * Trabaja sobre un ImageData (o algo con { data, width, height }).
 */
export function quitarFondoBlanco(imagen, umbral = 225) {
  const { data, width: w, height: h } = imagen
  const visto = new Uint8Array(w * h)
  const blanco = (i) =>
    data[i * 4 + 3] > 0 &&
    data[i * 4] >= umbral &&
    data[i * 4 + 1] >= umbral &&
    data[i * 4 + 2] >= umbral
  const pila = []
  for (let x = 0; x < w; x++) pila.push(x, (h - 1) * w + x)
  for (let y = 0; y < h; y++) pila.push(y * w, y * w + w - 1)
  let borrados = 0
  while (pila.length) {
    const i = pila.pop()
    if (visto[i]) continue
    visto[i] = 1
    if (!blanco(i)) continue
    data[i * 4 + 3] = 0
    borrados++
    const x = i % w
    if (x > 0) pila.push(i - 1)
    if (x < w - 1) pila.push(i + 1)
    if (i >= w) pila.push(i - w)
    if (i < w * (h - 1)) pila.push(i + w)
  }
  return borrados
}

function arco(ctx, texto, cx, cy, r, arriba, color, tam) {
  const letras = [...texto]
  if (!letras.length) return
  ctx.save()
  ctx.fillStyle = color
  ctx.font = `bold ${tam}px Arial, Helvetica, sans-serif`
  ctx.textAlign = 'center'
  ctx.textBaseline = 'middle'
  // El paso entre letras sale del ancho real de cada una, para que el nombre
  // largo de una unidad educativa no se monte sobre sí mismo.
  const anchos = letras.map((l) => ctx.measureText(l).width + tam * 0.08)
  const total = anchos.reduce((a, b) => a + b, 0) / r
  const maximo = Math.PI * 0.92
  const k = total > maximo ? maximo / total : 1
  if (k < 1) ctx.font = `bold ${Math.max(10, Math.floor(tam * k))}px Arial, Helvetica, sans-serif`
  let a = (arriba ? -Math.PI / 2 : Math.PI / 2) + ((arriba ? -1 : 1) * total * k) / 2
  letras.forEach((l, i) => {
    const paso = (anchos[i] * k) / r
    a += ((arriba ? 1 : -1) * paso) / 2
    ctx.save()
    ctx.translate(cx + r * Math.cos(a), cy + r * Math.sin(a))
    ctx.rotate(arriba ? a + Math.PI / 2 : a - Math.PI / 2)
    ctx.fillText(l, 0, 0)
    ctx.restore()
    a += ((arriba ? 1 : -1) * paso) / 2
  })
  ctx.restore()
}

/**
 * Dibuja el escudo arreglado en un canvas cuadrado y lo devuelve.
 * `fuente`: una imagen o canvas ya cargados. `textos` sólo los usa el sello.
 */
export function procesarEscudo(
  fuente,
  ajustes = AJUSTES_INICIALES,
  { lado = LADO_ESCUDO, textos = {}, colores = {} } = {},
) {
  const a = { ...AJUSTES_INICIALES, ...ajustes }
  const base = document.createElement('canvas')
  base.width = base.height = lado
  const b = base.getContext('2d')
  b.fillStyle = '#ffffff'
  b.fillRect(0, 0, lado, lado)
  b.filter = `brightness(${a.brillo}) contrast(${a.contraste})`
  const ancho = fuente.naturalWidth || fuente.width
  const alto = fuente.naturalHeight || fuente.height
  const e = escalaContain(ancho, alto, lado) * a.zoom
  b.translate(lado / 2 + (a.dx / 100) * lado, lado / 2 + (a.dy / 100) * lado)
  b.rotate(((a.giro + a.cuarto) * Math.PI) / 180)
  b.drawImage(fuente, (-ancho * e) / 2, (-alto * e) / 2, ancho * e, alto * e)
  b.setTransform(1, 0, 0, 1, 0, 0)
  b.filter = 'none'
  if (a.sinFondo) {
    const img = b.getImageData(0, 0, lado, lado)
    quitarFondoBlanco(img)
    b.putImageData(img, 0, 0)
  }
  if (a.forma === 'original') return base

  const salida = document.createElement('canvas')
  salida.width = salida.height = lado
  const s = salida.getContext('2d')
  const c = lado / 2
  const sello = a.forma === 'sello'
  const r = sello ? lado * 0.34 : lado * 0.47
  const color1 = colores.color1 || '#1e3a8a'
  const color2 = colores.color2 || '#c89b1e'
  s.save()
  s.beginPath()
  s.arc(c, c, r, 0, Math.PI * 2)
  s.clip()
  if (!a.sinFondo) {
    s.fillStyle = '#ffffff'
    s.fill()
  }
  const k = sello ? 0.72 : 1
  s.drawImage(base, c - (lado * k) / 2, c - (lado * k) / 2, lado * k, lado * k)
  s.restore()
  s.lineWidth = lado * 0.013
  s.strokeStyle = color2
  s.beginPath()
  s.arc(c, c, r - s.lineWidth / 2, 0, Math.PI * 2)
  s.stroke()
  if (sello) {
    s.lineWidth = lado * 0.017
    s.strokeStyle = color1
    s.beginPath()
    s.arc(c, c, lado * 0.47, 0, Math.PI * 2)
    s.stroke()
    arco(
      s,
      String(textos.arriba ?? '').toUpperCase(),
      c,
      c,
      lado * 0.41,
      true,
      color1,
      lado * 0.057,
    )
    arco(s, String(textos.abajo ?? '').toUpperCase(), c, c, lado * 0.41, false, color1, lado * 0.05)
  }
  return salida
}

export function canvasABlob(canvas) {
  return new Promise((resolve, reject) =>
    canvas.toBlob(
      (b) => (b ? resolve(b) : reject(new Error('No se pudo preparar la imagen.'))),
      'image/png',
    ),
  )
}

export const FORMATOS_ESCUDO = ['image/png', 'image/jpeg', 'image/webp']
export const ESCUDO_MAXIMO_BYTES = 8 * 1024 * 1024 // una foto de celular entra; se guarda achicada

export function cargarImagen(archivo) {
  return new Promise((resolve, reject) => {
    if (!FORMATOS_ESCUDO.includes(archivo?.type))
      return reject(new Error('Usa una imagen PNG, JPG o WebP.'))
    if (archivo.size > ESCUDO_MAXIMO_BYTES)
      return reject(new Error('La imagen pesa más de 8 MB. Prueba con una foto más liviana.'))
    const url = URL.createObjectURL(archivo)
    const img = new Image()
    img.onload = () => resolve(img)
    img.onerror = () => reject(new Error('No pude abrir esa imagen. Prueba con otra.'))
    img.src = url
  })
}
