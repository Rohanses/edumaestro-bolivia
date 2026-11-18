// Aldea navideña de papel (dueño, 17-11-2026): 20 figuras para imprimir y armar.
// Regla elegida por el dueño: para TODAS las familias, la casa gratis y cada
// figura siguiente se abre con más monedas del niño, como el álbum. Las
// monedas no se gastan: es la misma cuenta que llena el álbum.
// 18-11-2026 (dueño): bajó de 20 a 15 monedas por figura (285 la colección) para que,
// con el tiempo extra navideño, la completen en unos 5 días antes de Navidad.
export const MONEDAS_POR_FIGURA = 15

// El hosting sirve /aldea con caché «immutable» de un año: si una figura se rehace, su
// número de versión cambia la dirección y así el celular no se queda con la vieja.
// v2 (18-11-2026): iglesia, taller, panadería, ayuntamiento y estación con forma propia.
// v3 del ayuntamiento: el cuadro «Torre» de la azotea estaba 2 cm corrido respecto de la torre.
// v2 de los rieles: decía «2 rectos por lado» y ese óvalo (73 cm) no cabe en la base de 60.
const VERSION = { 2: 2, 3: 2, 4: 2, 5: 3, 6: 2, 20: 2 }
const v = (n) => (VERSION[n] ? `?v=${VERSION[n]}` : '')

const f = (n, nombre, archivo, hojas, armado) => ({
  n,
  nombre,
  pdf: `/aldea/${String(n).padStart(2, '0')}-${archivo}.pdf${v(n)}`,
  // Las mismas piezas, a la misma escala, acomodadas en una hoja A4 (dueño, 17-11-2026).
  pdfA4: `/aldea/a4/${String(n).padStart(2, '0')}-${archivo}.pdf${v(n)}`,
  img: `/aldea/fig-${String(n).padStart(2, '0')}.webp${v(n)}`,
  hojas,
  armado,
})

export const ALDEA = [
  f(1, 'Casa navideña', 'casa-navidena', 3, 'recortar y doblar'),
  f(2, 'Iglesia', 'iglesia', 6, 'recortar y doblar'),
  f(3, 'Taller de Santa', 'taller-de-santa', 6, 'recortar y doblar'),
  f(4, 'Panadería', 'panaderia', 4, 'recortar y doblar'),
  f(5, 'Ayuntamiento', 'ayuntamiento', 6, 'recortar y doblar'),
  f(6, 'Estación de tren', 'estacion-de-tren', 5, 'recortar y doblar'),
  f(7, 'Locomotora', 'locomotora', 4, 'recortar y doblar'),
  f(8, 'Vagones', 'vagones', 3, 'recortar y doblar'),
  f(9, 'Árbol de Navidad', 'arbol-de-navidad', 5, 'recortar y doblar'),
  f(10, 'Faroles y señales', 'faroles-y-senales', 3, 'piezas chicas'),
  f(11, 'Papá Noel', 'papa-noel', 1, 'figura de pie'),
  f(12, 'Reno', 'reno', 2, 'figura de pie'),
  f(13, 'Muñeco de nieve', 'muneco-de-nieve', 4, 'recortar y doblar'),
  f(14, 'Trineo', 'trineo', 3, 'recortar y doblar'),
  f(15, 'Regalos', 'regalos', 4, 'cajitas'),
  f(16, 'Pinos', 'pinos', 3, 'recortar y doblar'),
  f(17, 'Vallas y bancos', 'vallas-y-bancos', 3, 'recortar y doblar'),
  f(18, 'Caminos y plaza', 'caminos-y-plaza', 3, 'piezas planas'),
  f(19, 'Base del terreno', 'base-del-terreno', 13, 'papel normal'),
  f(20, 'Rieles', 'rieles', 6, 'piezas planas'),
]

/** Monedas que hacen falta para abrir la figura n (la 1 es gratis). */
export const monedasPara = (n) => (n - 1) * MONEDAS_POR_FIGURA

/** Qué figuras tiene abiertas un niño con `total` monedas y cuánto le falta para la próxima. */
export function aldeaDe(total = 0) {
  const t = Math.max(0, Math.floor(total || 0))
  const abiertas = Math.min(ALDEA.length, 1 + Math.floor(t / MONEDAS_POR_FIGURA))
  const completa = abiertas >= ALDEA.length
  return {
    abiertas,
    completa,
    proxima: completa ? null : ALDEA[abiertas],
    faltan: completa ? 0 : monedasPara(abiertas + 1) - t,
  }
}

/** La figura que se abrió al pasar de `antes` a `despues` monedas, o null. */
export function figuraNuevaDeAldea(antes = 0, despues = 0) {
  const a = aldeaDe(antes).abiertas
  const d = aldeaDe(despues).abiertas
  return d > a ? ALDEA[d - 1] : null
}

/** Los dos tamaños de hoja en que viene cada figura. */
export const PAPELES = [
  { id: 'carta', nombre: 'Carta' },
  { id: 'a4', nombre: 'A4' },
]

/** El PDF de la figura en el tamaño de hoja elegido (Carta si no se eligió). */
export const pdfDe = (fig, papel = 'carta') => (papel === 'a4' ? fig.pdfA4 : fig.pdf)

/**
 * Nombre con el que se guarda el PDF: «Aldea navidena - 01 Casa navidena (Carta).pdf».
 * Sin tildes ni eñes a propósito: con ellas, Chromium cambia el nombre por un
 * «download» sin extensión y en el celular no se sabe qué archivo es. Lleva el
 * tamaño de hoja para que no se imprima el A4 en una hoja Carta.
 */
export const nombreDescarga = (fig, papel = 'carta') =>
  `Aldea navidena - ${String(fig.n).padStart(2, '0')} ${fig.nombre} (${papel === 'a4' ? 'A4' : 'Carta'}).pdf`
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
