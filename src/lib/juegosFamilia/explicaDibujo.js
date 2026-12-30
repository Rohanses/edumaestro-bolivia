/**
 * La explicación con dibujo (informe de calidad del 30-12-2026, pedido del
 * dueño «que lo rehaga»). Tres momentos, todos con el MISMO dibujo:
 *
 *   1. «Mírame primero»: 3 cuadros, unos 10 segundos, antes del primer juego
 *      del tema. Una vez por niño y juego; se puede saltar y volver a ver.
 *   2. Desarrollo dibujado: al responder bien, el dibujo muestra cómo se hace
 *      (saltos en la recta para el vuelto, billetes sumados, la torta).
 *   3. Error explicado: al fallar, el búho muestra con el dibujo por qué.
 *
 * Un ejercicio lleva `dibujo: { tipo, … }` y nada más: el componente
 * ExplicaDibujo lo pinta en SVG en línea (sin imágenes ni librerías, liviano
 * para un Android de gama media). Tipos:
 *   recta     { desde, hasta }            saltos de la compra hasta lo pagado
 *   billetes  { partes: [10, 5, 1], precio }   billetes y monedas que se suman
 *   torta     { partes, pintadas }        la torta partida en partes iguales
 *   canasta   { tarjeta, grupo, grupos, ejemplos }  tabla «¿va aquí?» sí/no
 */

/** Los saltos de la recta: de 10 en 10 hasta la decena y de 1 en 1, o al revés. */
export function saltosDeVuelto(desde, hasta) {
  const saltos = []
  let x = desde
  // Hasta la decena que sigue, de uno en uno (son pocos: se cuentan con el dedo).
  while (x < hasta && x % 10 !== 0) {
    saltos.push([x, x + 1])
    x += 1
  }
  while (x + 10 <= hasta) {
    saltos.push([x, x + 10])
    x += 10
  }
  while (x < hasta) {
    saltos.push([x, x + 1])
    x += 1
  }
  return saltos
}

/** Los tres cuadros de «Mírame primero», con un ejemplo fijo que no es del juego. */
export function cuadrosMirame(d) {
  if (d.tipo === 'recta')
    return [
      {
        texto: 'Compras pan por Bs 6 y pagas con Bs 10.',
        dibujo: { tipo: 'recta', desde: 6, hasta: 10, paso: 0 },
      },
      {
        texto: 'Desde lo que cuesta, salta hasta lo que pagaste.',
        dibujo: { tipo: 'recta', desde: 6, hasta: 10, paso: 2 },
      },
      {
        texto: 'Cuenta los saltos: te devuelven Bs 4.',
        dibujo: { tipo: 'recta', desde: 6, hasta: 10 },
      },
    ]
  if (d.tipo === 'billetes')
    return [
      { texto: 'El api cuesta Bs 16.', dibujo: { tipo: 'billetes', partes: [], precio: 16 } },
      {
        texto: 'Pon primero el billete grande que no se pasa: Bs 10.',
        dibujo: { tipo: 'billetes', partes: [10], precio: 16 },
      },
      {
        texto: 'Suma lo que falta: 10 + 5 + 1 = 16. ¡Justo!',
        dibujo: { tipo: 'billetes', partes: [10, 5, 1], precio: 16 },
      },
    ]
  if (d.tipo === 'torta')
    return [
      {
        texto: 'Una torta partida en 4 partes iguales.',
        dibujo: { tipo: 'torta', partes: 4, pintadas: 0 },
      },
      { texto: 'Pintamos 3 partes.', dibujo: { tipo: 'torta', partes: 4, pintadas: 3 } },
      {
        texto: 'Arriba las pintadas, abajo todas: 3/4.',
        dibujo: { tipo: 'torta', partes: 4, pintadas: 3, fraccion: true },
      },
    ]
  if (d.tipo === 'canasta') {
    const [g1, g2] = d.grupos
    const otra = d.grupo === g1 ? g2 : g1
    return [
      { texto: `Mira la tarjeta: «${d.tarjeta}».`, dibujo: { ...d, fase: 'tarjeta' } },
      {
        texto: `Pregúntate: ¿va en «${otra}»? ¿Va en «${d.grupo}»?`,
        dibujo: { ...d, fase: 'pregunta' },
      },
      { texto: `Va en «${d.grupo}». ¡Ahora juega tú!`, dibujo: d },
    ]
  }
  return []
}

const clave = (hijoId, juego) => `familia-mirame:${hijoId}:${juego}`

export function vioMirame(hijoId, juego) {
  try {
    return localStorage.getItem(clave(hijoId, juego)) === '1'
  } catch {
    return true
  }
}

export function marcarMirame(hijoId, juego) {
  try {
    localStorage.setItem(clave(hijoId, juego), '1')
  } catch {
    // sin almacenamiento: volverá a salir, se puede saltar
  }
}
