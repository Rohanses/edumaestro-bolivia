/**
 * «El sastre y el albañil» (patio de juegos, 2.° a 6.°): medir con la regla,
 * estimar y convertir unidades. Los errores típicos van como respuestas para
 * elegir: leer donde termina el objeto aunque no empiece en el 0, o multiplicar
 * por 10 en vez de por 100 al pasar de metros a centímetros.
 */
import { RETOS, elegir, mezclar, opcionesNum, rnd, veces } from './comun.js'

export const APRENDIZAJE_MEDIDAS = {
  2: 'mat-2-g-f1',
  3: 'mat-3-g-f1',
  4: 'mat-4-g-f1',
  5: 'mat-5-g-f1',
  6: 'mat-6-g-f1',
}

export const modosMedidas = () => [
  {
    k: 'medir',
    nombre: 'El taller de medidas',
    d: 'Mide con la regla, estima y cambia de unidad.',
    ic: '📏',
  },
]

export const COSAS_REGLA = [
  { n: 'el lápiz', e: '✏️', color: '#f2b53a' },
  { n: 'el crayón', e: '🖍️', color: '#e8735a' },
  { n: 'la cinta del aguayo', e: '🧶', color: '#c4552f' },
  { n: 'el palito', e: '🪵', color: '#8a5a33' },
  { n: 'la tiza', e: '🖊️', color: '#9aa7b8' },
]

const ESTIMAR = [
  { q: '¿Cuánto mide de alto una puerta?', ok: '2 m', no: ['2 cm', '20 m', '20 cm'] },
  { q: '¿Cuánto mide un lápiz nuevo?', ok: '18 cm', no: ['18 m', '18 mm', '1 m'] },
  { q: '¿Cuánto mide el ancho de tu cuaderno?', ok: '20 cm', no: ['20 m', '2 cm', '2 m'] },
  {
    q: '¿Cuánto mide una cancha de fútbol de largo?',
    ok: '100 m',
    no: ['100 cm', '10 m', '1000 m'],
  },
  { q: '¿Cuánto mide una hormiga?', ok: '5 mm', no: ['5 cm', '5 m', '50 cm'] },
  { q: '¿Cuánto mide de alto un niño de tu edad?', ok: '1 m 30 cm', no: ['13 cm', '13 m', '3 m'] },
  { q: '¿Cuánto pesa una bolsa de arroz grande?', ok: '5 kg', no: ['5 g', '50 kg', '500 kg'] },
  { q: '¿Cuánto pesa una manzana?', ok: '200 g', no: ['200 kg', '2 kg', '2 g'] },
  { q: '¿Cuánta agua entra en una botella de refresco?', ok: '2 l', no: ['2 ml', '20 l', '200 l'] },
  { q: '¿Cuánta leche entra en una taza?', ok: '250 ml', no: ['250 l', '25 l', '2 ml'] },
  { q: '¿Cuánto hay de La Paz a El Alto?', ok: '12 km', no: ['12 m', '120 km', '12 cm'] },
]

/** Conversiones por dificultad. Cada una: [texto, respuesta, unidad, trampa]. */
function conversion(dificil) {
  const m = rnd(1, 9)
  const c = rnd(10, 95)
  const kg = rnd(1, 9)
  const g = rnd(1, 9) * 100
  const fac = [
    () => [`${m} m = ? cm`, m * 100, 'cm', m * 10],
    () => [`${kg} kg = ? g`, kg * 1000, 'g', kg * 100],
    () => [`${m} km = ? m`, m * 1000, 'm', m * 100],
    () => [`${m} l = ? ml`, m * 1000, 'ml', m * 100],
    () => [`${m * 100} cm = ? m`, m, 'm', m * 10],
  ]
  const dif = [
    () => [`${m} m ${c} cm = ? cm`, m * 100 + c, 'cm', m * 10 + c],
    () => [`${kg} kg ${g} g = ? g`, kg * 1000 + g, 'g', kg * 100 + g],
    () => [`${m * 1000 + g} m = ? km`, `${m},${String(g / 100)}`, 'km', `${m * 10 + g / 100}`],
    () => [`${m * 10 + 5} mm = ? cm`, `${m},5`, 'cm', `${m * 10 + 5}0`],
  ]
  return elegir(dificil ? dif : fac)()
}

function tipoDe(grado, nivel) {
  const k = { N: 0, P: 1, L: 2, OK: 2 }[nivel] ?? 0
  return ({
    2: ['medir', 'medirDesde', 'mm'],
    3: ['medirDesde', 'estimar', 'mm'],
    4: ['estimar', 'mm', 'convertir'],
    5: ['convertir', 'convertir', 'convertirDificil'],
    6: ['convertir', 'convertirDificil', 'convertirDificil'],
  }[Number(grado)] ?? ['medir', 'medirDesde', 'mm'])[k]
}

function reto(grado, nivel) {
  const tipo = tipoDe(grado, nivel)
  const cosa = elegir(COSAS_REGLA)
  if (tipo === 'medir' || tipo === 'medirDesde') {
    const desde = tipo === 'medir' ? 0 : rnd(1, 4)
    const largo = rnd(3, 14 - desde)
    const fin = desde + largo
    return {
      tipo,
      cosa,
      desde,
      largo,
      mm: 0,
      ok: largo,
      opciones: opcionesNum(largo, { trampas: [fin], min: 1 }),
      unidad: 'cm',
    }
  }
  if (tipo === 'mm') {
    const desde = 0
    const largo = rnd(3, 12)
    const mm = rnd(1, 9)
    const ok = `${largo} cm ${mm} mm`
    const opciones = mezclar(
      [ok, `${largo + 1} cm ${mm} mm`, `${largo} cm ${10 - mm} mm`, `${mm} cm ${largo} mm`].filter(
        (x, i, xs) => xs.indexOf(x) === i,
      ),
    )
    return { tipo, cosa, desde, largo, mm, ok, opciones }
  }
  if (tipo === 'estimar') {
    const e = elegir(ESTIMAR)
    return { tipo, q: e.q, ok: e.ok, opciones: mezclar([e.ok, ...e.no]) }
  }
  const [texto, ok, unidad, trampa] = conversion(tipo === 'convertirDificil')
  const opciones =
    typeof ok === 'number'
      ? opcionesNum(ok, { trampas: [trampa, ok * 10], paso: ok >= 100 ? 10 : 1, min: 1 })
      : mezclar(
          [ok, trampa, ok.replace(',', ''), `${ok.split(',')[0]},0${ok.split(',')[1]}`].filter(
            (x, i, xs) => xs.indexOf(x) === i,
          ),
        )
  return { tipo, texto, ok, unidad, opciones }
}

export const armarMedidas = (grado, nivel) => veces(RETOS, () => reto(grado, nivel))

export function enunciadoMedidas(r) {
  if (r.tipo === 'medir' || r.tipo === 'medirDesde')
    return {
      titulo: `¿Cuánto mide ${r.cosa.n}?`,
      sub: r.desde ? 'Ojo: no empieza en el 0.' : 'Mira dónde empieza y dónde termina.',
    }
  if (r.tipo === 'mm')
    return { titulo: `¿Cuánto mide ${r.cosa.n}?`, sub: 'Entre dos centímetros hay 10 milímetros.' }
  if (r.tipo === 'estimar') return { titulo: r.q, sub: 'Piensa en algo que conoces.' }
  return { titulo: r.texto, sub: 'Elige el número que va en lugar del ?.' }
}

export const etiquetaMedidas = (r) => (o) =>
  r.tipo === 'medir' || r.tipo === 'medirDesde'
    ? `${o} cm`
    : r.tipo.startsWith('convertir')
      ? `${o} ${r.unidad}`
      : o

export function revisarMedidas(r, v) {
  if (v == null) return { ok: false, msg: 'Elige una respuesta.' }
  if (v === r.ok) return { ok: true, msg: `¡Sí! ${explicarMedidas(r)}` }
  if ((r.tipo === 'medirDesde' || r.tipo === 'medir') && v === r.desde + r.largo && r.desde)
    return { ok: false, msg: `${v} es donde termina, pero empieza en el ${r.desde}. Resta.` }
  return { ok: false, msg: 'Esa no. Mira otra vez.' }
}

export function pistaMedidas(r) {
  if (r.tipo === 'medir') return 'Empieza en el 0. Mira el número donde termina.'
  if (r.tipo === 'medirDesde')
    return `Empieza en el ${r.desde}. Cuenta los centímetros desde ahí, o resta: donde termina − ${r.desde}.`
  if (r.tipo === 'mm')
    return `Llega pasando el ${r.largo}. Cuenta las rayitas chicas después del ${r.largo}.`
  if (r.tipo === 'estimar')
    return 'Imagínalo con tu mano: un palmo mide unos 15 cm y tus brazos abiertos más o menos 1 m.'
  return '1 m = 100 cm · 1 km = 1000 m · 1 kg = 1000 g · 1 l = 1000 ml · 1 cm = 10 mm.'
}

export function explicarMedidas(r) {
  if (r.tipo === 'medir' || r.tipo === 'medirDesde')
    return r.desde
      ? `Va del ${r.desde} al ${r.desde + r.largo}: ${r.desde + r.largo} − ${r.desde} = ${r.largo} cm.`
      : `Va del 0 al ${r.largo}: mide ${r.largo} cm.`
  if (r.tipo === 'mm') return `Pasa ${r.mm} rayitas del ${r.largo}: ${r.largo} cm ${r.mm} mm.`
  if (r.tipo === 'estimar') return `Más o menos ${r.ok}.`
  return `${r.texto.replace('?', String(r.ok))}.`
}
