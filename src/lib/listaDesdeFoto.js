import { leerLinea } from './listaPegada.js'

/**
 * La lista del curso, leída de una FOTO de la hoja impresa.
 *
 * POR QUÉ. De 24 maestros que abrieron el cuaderno, 20 se fueron sin cargar una
 * lista. Muchos no tienen el Excel ni el PDF del SIE: tienen la hoja impresa
 * que les dio la secretaría. Aquí el celular lee esa foto (Tesseract, en el
 * propio equipo: la foto NO sale del celular) y lo leído va al MISMO cuadro de
 * «pegar la lista», donde el maestro lo revisa antes de agregar. Nunca se
 * agrega un curso directo desde la foto: un OCR confunde letras, y un nombre
 * mal escrito termina en un boletín.
 *
 * Sólo letra de imprenta. Una lista escrita a mano se lee mal y no se promete.
 */

// Dentro de una palabra con letras, el OCR suele cambiar letras por dígitos
// parecidos («MAMAN1», «Q0ISPE»). leerLinea borra los dígitos, así que sin esto
// «MAMAN1» quedaba «MAMAN». Sólo se toca una palabra que ya tiene 2+ letras:
// el N° de fila, el RUDE y el carnet son números enteros y no se tocan.
const PARECIDOS = { 0: 'O', 1: 'I', 5: 'S', 8: 'B', 4: 'A' }

export function arreglarPalabra(palabra) {
  const letras = (palabra.match(/\p{L}/gu) ?? []).length
  const digitos = (palabra.match(/\d/g) ?? []).length
  // Más dígitos que letras es un RUDE o un carnet mal leído, no un apellido.
  if (letras < 2 || !digitos || digitos >= letras) return palabra
  return palabra.replace(/[01548]/g, (d) => PARECIDOS[d])
}

// Lo que el OCR pone por las líneas de la tabla: barras, guiones bajos, comillas.
const RAYAS_RE = /[|_[\]{}«»"“”~=]+/g

// La cabecera de la hoja impresa («UNIDAD EDUCATIVA…», «LISTA DE ESTUDIANTES»,
// «MAESTRA: …»): tiene dos o más palabras, así que leerLinea la tomaba por un
// estudiante más. Al pegar desde Excel no pasa porque el maestro copia sólo
// las filas; una foto trae la hoja entera.
const CABECERA_RE =
  /(?<![\p{L}])(unidad|educativa|colegio|escuela|lista|n[oó]mina|curso|paralelo|turno|gesti[oó]n|maestr[ao]|profesor[a]?|docente|director[a]?|distrito|nivel|primaria|secundaria|inicial|firma|sello|fecha|p[aá]gina|asignatura|[aá]rea)(?![\p{L}])/iu

/**
 * Del texto que devuelve el OCR a líneas de «pegar la lista». Devuelve
 * { texto, nombres, descartadas }: `texto` va al cuadro, una línea por
 * estudiante, sin títulos ni basura; `nombres` cuántos salieron.
 */
export function listaDesdeTextoOcr(textoOcr) {
  const lineas = String(textoOcr ?? '').split(/\r?\n/)
  const salida = []
  const vistos = new Set()
  let descartadas = 0
  for (const cruda of lineas) {
    const limpia = cruda
      .replace(RAYAS_RE, ' ')
      .split(/\s+/)
      .map(arreglarPalabra)
      .join(' ')
      .trim()
      // El borde izquierdo de la celda leído como letra («L APAZA CHOQUE…»).
      // Ningún apellido es una letra sola seguida de dos palabras más.
      .replace(/^\p{L}\s+(?=\S+\s+\S)/u, '')
    if (!limpia) continue
    const e = CABECERA_RE.test(limpia) ? null : leerLinea(limpia)
    // Dos o más palabras: una sola («CURSO», «PARALELO», un sello) no es un
    // estudiante, y en Bolivia la lista va con apellidos y nombres.
    if (!e || e.nombre.split(' ').filter((p) => p.length > 1).length < 2) {
      descartadas += 1
      continue
    }
    if (vistos.has(e.nombre)) continue
    vistos.add(e.nombre)
    salida.push(e.nombre)
  }
  return { texto: salida.join('\n'), nombres: salida.length, descartadas }
}

// Lado mayor con el que se lee la foto. Una foto de 12 MP tarda el triple y no
// lee mejor. Una foto chica NO se agranda, ni se pasa a gris con más contraste:
// probado con una lista de 18 nombres, la foto tal cual leyó 18 de 18 y
// agrandada 1,5 veces, 0 (el canvas suaviza los bordes de las letras).
export const LADO_MAXIMO = 2000

/** Medidas a las que se achica una foto de ancho × alto antes de leerla. */
export function medidasParaLeer(ancho, alto, maximo = LADO_MAXIMO) {
  const mayor = Math.max(ancho, alto)
  if (!mayor || mayor <= maximo) return { ancho, alto }
  const f = maximo / mayor
  return { ancho: Math.round(ancho * f), alto: Math.round(alto * f) }
}

// Los archivos de Tesseract se sirven desde el propio sitio (los copia el build
// a dist/ocr): la política de seguridad del sitio no deja cargar código de
// otros dominios, y así tampoco depende de un CDN.
export const RUTAS_OCR = {
  workerPath: '/ocr/worker.min.js',
  corePath: '/ocr/core',
  langPath: '/ocr/lang',
}

/** Foto (File) → canvas achicado, con la rotación de la cámara aplicada. */
async function prepararFoto(archivo) {
  const imagen = await createImageBitmap(archivo, { imageOrientation: 'from-image' })
  const { ancho, alto } = medidasParaLeer(imagen.width, imagen.height)
  const canvas = document.createElement('canvas')
  canvas.width = ancho
  canvas.height = alto
  const ctx = canvas.getContext('2d')
  ctx.drawImage(imagen, 0, 0, ancho, alto)
  imagen.close?.()
  return canvas
}

/**
 * Lee la foto en el equipo. alAvanzar(0..1) para la barra. Tesseract (~4 MB la
 * primera vez, luego queda en el caché del navegador) se baja sólo al usarlo.
 */
export async function leerFotoDeLista(archivo, { alAvanzar } = {}) {
  const { createWorker } = await import('tesseract.js')
  const worker = await createWorker('spa', 1, {
    ...RUTAS_OCR,
    workerBlobURL: false,
    logger: (m) => {
      if (!alAvanzar) return
      // La carga del motor y del idioma es la primera mitad de la espera.
      if (m.status === 'recognizing text') alAvanzar(0.5 + m.progress / 2)
      else alAvanzar(Math.min(0.5, (m.progress ?? 0) / 2))
    },
  })
  try {
    // Texto disperso (modo 11) y no «página» (modo 3): en una hoja con la tabla
    // dibujada, el modo página toma la cuadrícula por texto y con la foto un
    // poco girada leía 3 nombres de 18; en modo disperso cada celda es un
    // renglón y salen los 18. El N° y el RUDE caen en renglones aparte, que
    // listaDesdeTextoOcr descarta por no tener letras.
    //
    // Y 300 ppp fijos: una foto no dice su resolución, Tesseract la adivina por
    // el tamaño de las letras y con letras grandes (foto de cerca, de 12 MP) se
    // equivocaba y leía 0 de 18; con 300 fijos, 18 de 18 a cualquier tamaño.
    await worker.setParameters({ tessedit_pageseg_mode: '11', user_defined_dpi: '300' })
    const foto = await prepararFoto(archivo)
    // rotateAuto endereza la foto sacada un poco chueca.
    const { data } = await worker.recognize(foto, { rotateAuto: true })
    return listaDesdeTextoOcr(data?.text ?? '')
  } finally {
    await worker.terminate()
  }
}
