/**
 * Orientación del papel, compartida por los cuatro generadores de .docx.
 *
 * Girar la hoja es EL MISMO documento con otra forma: no cambia el contenido, ni
 * las columnas, ni su proporción — sólo el ancho que cada una tiene para
 * respirar. Muchas direcciones distritales reciben el PDC apaisado.
 *
 * CÓMO se hace sin tocar las dos docenas de funciones que dibujan tablas: cada
 * generador escribe su layout en twips de UNA orientación (su `ANCHO_TABLA`, que
 * es exactamente el ancho útil de esa hoja). Al cambiar de orientación se
 * multiplican TODOS los anchos por el mismo factor, así que el reparto ya
 * revisado se conserva intacto.
 *
 * La escala es estado de módulo porque los anchos están repartidos por muchas
 * funciones y pasarla como parámetro obligaría a tocarlas todas. `conEscala` la
 * fija, ejecuta y la devuelve a 1 en un `finally`: no se puede quedar sucia y
 * contaminar el siguiente documento.
 */

export const PAGINA = {
  vertical: { width: 11906, height: 16838 }, // A4
  horizontal: { width: 16838, height: 11906 }, // A4 girada
}

export const MARGEN_PAGINA = 720

/** La orientación pedida, o la que use ese documento por defecto. */
export const orientacionValidaDocx = (id, porDefecto = 'vertical') =>
  PAGINA[id] ? id : porDefecto

/** Ancho que queda entre márgenes, en twips. */
export const anchoUtil = (orientacion) =>
  PAGINA[orientacionValidaDocx(orientacion)].width - MARGEN_PAGINA * 2

/** Las propiedades de página de la sección, listas para `docx`. */
export const propiedadesPagina = (orientacion) => ({
  size: PAGINA[orientacionValidaDocx(orientacion)],
  margin: {
    top: MARGEN_PAGINA,
    right: MARGEN_PAGINA,
    bottom: MARGEN_PAGINA,
    left: MARGEN_PAGINA,
  },
})

let escala = 1

/** Un ancho del layout, llevado a la orientación en curso. */
export const esc = (n) => Math.round(n * escala)

/** Lo mismo para las rejillas (`columnWidths`). */
export const escLista = (anchos) => anchos.map(esc)

/**
 * Ejecuta `armar` con los anchos escalados a `orientacion`. `anchoBase` es el
 * ancho útil en el que está escrito ese layout: cuando coinciden, la escala vale
 * 1 exacta y el documento sale idéntico a como salía.
 */
export async function conEscala(orientacion, anchoBase, armar) {
  escala = anchoUtil(orientacion) / anchoBase
  try {
    return await armar()
  } finally {
    escala = 1
  }
}
