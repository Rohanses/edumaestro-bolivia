/**
 * Un .zip sin comprimir (método «store»), escrito a mano.
 *
 * POR QUÉ NO UNA LIBRERÍA. Lo único que se empaca son JPEG, que ya vienen
 * comprimidos: comprimir otra vez no ahorra nada. Con «store» basta el CRC-32 y
 * las cabeceras, unas decenas de líneas, en vez de sumar una dependencia más
 * al celular del maestro. El .zip que sale lo abre el administrador de
 * archivos de Android y Windows con sus carpetas.
 */

let tabla = null
function tablaCrc() {
  if (tabla) return tabla
  tabla = new Uint32Array(256)
  for (let n = 0; n < 256; n++) {
    let c = n
    for (let k = 0; k < 8; k++) c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1
    tabla[n] = c >>> 0
  }
  return tabla
}

export function crc32(bytes) {
  const t = tablaCrc()
  let c = 0xffffffff
  for (let i = 0; i < bytes.length; i++) c = t[(c ^ bytes[i]) & 0xff] ^ (c >>> 8)
  return (c ^ 0xffffffff) >>> 0
}

/** Fecha y hora en el formato de MS-DOS que piden las cabeceras. */
function fechaDos(d) {
  return {
    hora: (d.getHours() << 11) | (d.getMinutes() << 5) | Math.floor(d.getSeconds() / 2),
    dia: ((d.getFullYear() - 1980) << 9) | ((d.getMonth() + 1) << 5) | d.getDate(),
  }
}

/**
 * @param archivos [{ nombre: 'carpeta/foto.jpg', datos: Uint8Array }]
 * @returns Uint8Array con el .zip entero
 */
export function crearZip(archivos, ahora = new Date()) {
  const enc = new TextEncoder()
  const { hora, dia } = fechaDos(ahora)
  const locales = []
  const centrales = []
  let desplazamiento = 0

  for (const a of archivos) {
    const nombre = enc.encode(a.nombre)
    const datos = a.datos
    const crc = crc32(datos)
    const local = new DataView(new ArrayBuffer(30))
    local.setUint32(0, 0x04034b50, true)
    local.setUint16(4, 20, true)
    local.setUint16(6, 0x0800, true) // nombres en UTF-8: «Apaza-Ñuflo» llega con su Ñ
    local.setUint16(8, 0, true)
    local.setUint16(10, hora, true)
    local.setUint16(12, dia, true)
    local.setUint32(14, crc, true)
    local.setUint32(18, datos.length, true)
    local.setUint32(22, datos.length, true)
    local.setUint16(26, nombre.length, true)
    local.setUint16(28, 0, true)
    locales.push(new Uint8Array(local.buffer), nombre, datos)

    const central = new DataView(new ArrayBuffer(46))
    central.setUint32(0, 0x02014b50, true)
    central.setUint16(4, 20, true)
    central.setUint16(6, 20, true)
    central.setUint16(8, 0x0800, true)
    central.setUint16(10, 0, true)
    central.setUint16(12, hora, true)
    central.setUint16(14, dia, true)
    central.setUint32(16, crc, true)
    central.setUint32(20, datos.length, true)
    central.setUint32(24, datos.length, true)
    central.setUint16(28, nombre.length, true)
    central.setUint32(42, desplazamiento, true)
    centrales.push(new Uint8Array(central.buffer), nombre)

    desplazamiento += 30 + nombre.length + datos.length
  }

  const tamCentral = centrales.reduce((t, x) => t + x.length, 0)
  const fin = new DataView(new ArrayBuffer(22))
  fin.setUint32(0, 0x06054b50, true)
  fin.setUint16(8, archivos.length, true)
  fin.setUint16(10, archivos.length, true)
  fin.setUint32(12, tamCentral, true)
  fin.setUint32(16, desplazamiento, true)

  const partes = [...locales, ...centrales, new Uint8Array(fin.buffer)]
  const salida = new Uint8Array(partes.reduce((t, x) => t + x.length, 0))
  let i = 0
  for (const p of partes) {
    salida.set(p, i)
    i += p.length
  }
  return salida
}
