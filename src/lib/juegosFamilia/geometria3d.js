// Geometría con imágenes 3D (dueño, 18-11-2026: «en figuras podrías usar
// imágenes renderizadas para que se puedan entender y visualizar mejor»).
//
// POR QUÉ. En 5.° y 6.° los ángulos, las rectas y las áreas se dibujaban con
// líneas sueltas: el niño clasificaba un trazo, no algo que conoce. Aquí cada
// pregunta sale de un objeto de su casa o su barrio (el reloj, la tijera, los
// rieles, el huerto, la cancha), renderizado en 3D con el mismo estilo de los
// íconos del Espacio familia. Las escenas se hacen con Blender
// (scripts/geometria-3d/escenas.py) y viven en public/familia/3d/geo/.
//
// Las medidas NO están en la imagen: se escriben encima, en los puntos que el
// script calcula proyectando el borde de cada figura (ANCLAS). Así una misma
// escena sirve para muchos problemas distintos y no se repite el ejercicio.
import { opciones, pick, rnd } from './generadores.js'

const RUTA = '/familia/3d/geo/'

/** Dónde va cada medida, en % del ancho y alto de la imagen (sale del script). */
export const ANCLAS = {
  'g6-huerto': { abajo: [34.6, 70.1], derecha: [86.2, 65.6] },
  'g6-baldosas': { abajo: [38.5, 70.4], derecha: [83.4, 63.1] },
  'g6-cancha': { abajo: [34.1, 70.5], derecha: [92, 68.3] },
  'g6-cuadro': { abajo: [45.0, 83.7], derecha: [84.9, 46.9] },
  'g6-terreno-l': {
    abajo: [37.4, 79.4],
    izquierda: [14.4, 38.5],
    arriba: [45.4, 26.4],
    derecha: [91.2, 75.8],
  },
  'g6-banderin': { base: [49.8, 7.4], altura: [58.4, 56.4] },
}

/** La escena con sus medidas encima: `medidas` = { ancla: 'texto' }. */
export function foto(nombre, alt, medidas = {}) {
  const a = ANCLAS[nombre] ?? {}
  const marcas = Object.entries(medidas)
    .filter(([k]) => a[k])
    .map(([k, t]) => `<span class="medida" style="left:${a[k][0]}%;top:${a[k][1]}%">${t}</span>`)
    .join('')
  return `<figure class="foto3d"><img src="${RUTA}${nombre}.webp" alt="${alt}" width="480" height="360" loading="eager">${marcas}</figure>`
}

const ANG = ['Agudo', 'Recto', 'Obtuso']
const tipoAng = (g) => (g < 90 ? 'Agudo' : g === 90 ? 'Recto' : g === 180 ? 'Llano' : 'Obtuso')
const RECTAS = ['Paralelas', 'Perpendiculares', 'Secantes']

// Cada escena con lo que se pregunta. `g`: los grados del ángulo marcado.
const ESCENAS_ANGULO = [
  ...[1, 2, 3, 4, 5].map((h) => ({
    img: `g5-reloj-${h}`,
    alt: `Reloj que marca las ${h}`,
    p: `Son las ${h} en punto. ¿Qué ángulo forman las agujas (la parte amarilla)?`,
    g: 30 * h,
  })),
  {
    img: 'g5-tijera',
    alt: 'Tijera abierta',
    p: '¿Qué ángulo forman las hojas de la tijera abierta?',
    g: 40,
  },
  {
    img: 'g5-laptop-90',
    alt: 'Computadora abierta',
    p: '¿Qué ángulo forma la pantalla con el teclado?',
    g: 90,
  },
  {
    img: 'g5-laptop-125',
    alt: 'Computadora muy abierta',
    p: '¿Qué ángulo forma la pantalla con el teclado?',
    g: 125,
  },
  {
    img: 'g5-escalera',
    alt: 'Escalera apoyada en la pared',
    p: '¿Qué ángulo forma la escalera con el piso?',
    g: 68,
  },
  {
    img: 'g5-pizza',
    alt: 'Porción de pizza',
    p: '¿Qué ángulo tiene la punta de la porción de pizza?',
    g: 40,
  },
  {
    img: 'g5-techo',
    alt: 'Casa con techo de dos aguas',
    p: '¿Qué ángulo forma el techo arriba, en la punta?',
    g: 110,
  },
  {
    img: 'g5-ventana',
    alt: 'Ventana con marco',
    p: '¿Qué ángulo forman los palos del marco donde se cruzan?',
    g: 90,
  },
  {
    img: 'g5-poste',
    alt: 'Poste de luz en la vereda',
    p: '¿Qué ángulo forma el poste con la vereda?',
    g: 90,
  },
]

const ESCENAS_RECTAS = [
  {
    img: 'g5-rieles',
    alt: 'Rieles de tren',
    p: 'Los dos rieles del tren, ¿cómo son?',
    ok: 'Paralelas',
    pista: 'El tren pasa porque los rieles nunca se juntan.',
  },
  {
    img: 'g5-rieles',
    alt: 'Rieles de tren',
    p: 'Un riel y una madera de abajo (durmiente), ¿cómo son?',
    ok: 'Perpendiculares',
    pista: 'Se cruzan y forman una esquina como la de un cuaderno.',
  },
  {
    img: 'g5-calles-90',
    alt: 'Dos calles que se cruzan',
    p: 'Estas dos calles, ¿cómo son?',
    ok: 'Perpendiculares',
    pista: 'Mira la esquina: es recta, de 90°.',
  },
  {
    img: 'g5-calles-50',
    alt: 'Dos calles que se cruzan inclinadas',
    p: 'Estas dos calles, ¿cómo son?',
    ok: 'Secantes',
    pista: 'Se cruzan, pero la esquina no es recta.',
  },
  {
    img: 'g5-poste',
    alt: 'Poste de luz',
    p: 'El poste y el borde de la vereda, ¿cómo son?',
    ok: 'Perpendiculares',
    pista: 'El poste está bien parado: forma 90° con el piso.',
  },
  {
    img: 'g5-teleferico',
    alt: 'Teleférico',
    p: 'Los dos cables del teleférico, ¿cómo son?',
    ok: 'Paralelas',
    pista: 'Van juntos y a la misma distancia todo el camino.',
  },
  {
    img: 'g5-escalera',
    alt: 'Escalera',
    p: 'Los peldaños (palitos) de la escalera, entre ellos, ¿cómo son?',
    ok: 'Paralelas',
    pista: 'Uno arriba del otro, sin juntarse nunca.',
  },
  {
    img: 'g5-ventana',
    alt: 'Ventana',
    p: 'El palo de arriba y el de abajo del marco, ¿cómo son?',
    ok: 'Paralelas',
    pista: 'Imagina que siguen y siguen: ¿se juntan alguna vez?',
  },
  {
    img: 'g5-ventana',
    alt: 'Ventana',
    p: 'El palo del medio parado y el palo del medio acostado, ¿cómo son?',
    ok: 'Perpendiculares',
    pista: 'Se cruzan formando cuatro esquinas rectas.',
  },
  {
    img: 'g5-tijera',
    alt: 'Tijera abierta',
    p: 'Las dos hojas de la tijera, ¿cómo son?',
    ok: 'Secantes',
    pista: 'Se cruzan en el tornillo, pero no forman una esquina recta.',
  },
]

const angulo5 = {
  N: () => {
    const e = pick(ESCENAS_ANGULO)
    return {
      pregunta: e.p,
      visual: foto(e.img, e.alt),
      correcta: tipoAng(e.g),
      ops: ANG,
      pista:
        'Compáralo con la esquina de tu cuaderno: igual es recto, más cerrado es agudo, más abierto es obtuso.',
      hablar: e.p,
    }
  },
  P: () => {
    const e = pick(ESCENAS_RECTAS)
    return {
      pregunta: e.p,
      visual: foto(e.img, e.alt),
      correcta: e.ok,
      ops: RECTAS,
      pista: e.pista,
      hablar: e.p,
    }
  },
  L: () => {
    const k = rnd(0, 2)
    if (k === 0) {
      const h = rnd(1, 6)
      const g = 30 * h
      return {
        pregunta: `A las ${h} en punto, ¿cuántos grados mide el ángulo de las agujas?`,
        visual: foto(`g5-reloj-${h}`, `Reloj que marca las ${h}`),
        correcta: `${g}°`,
        ops: opciones(`${g}°`, [`${g + 30}°`, `${g - 30 || 15}°`, `${h * 10}°`, `${g + 60}°`]),
        pista: 'Entre dos números del reloj hay 30°. Cuenta los espacios y multiplica.',
        hablar: `A las ${h}, ¿cuántos grados?`,
      }
    }
    if (k === 1) {
      const g = pick([40, 50, 55, 60, 65, 70])
      return {
        pregunta: `Las calles se cruzan y una esquina mide ${g}°. ¿Cuánto mide la esquina de al lado?`,
        visual: foto('g5-calles-50', 'Dos calles que se cruzan inclinadas'),
        correcta: `${180 - g}°`,
        ops: opciones(`${180 - g}°`, [`${90 - g}°`, `${g}°`, `${360 - g}°`]),
        pista: 'Las dos esquinas de un mismo lado de la calle forman un ángulo llano: 180°.',
        hablar: '¿Cuánto mide la esquina de al lado?',
      }
    }
    const g = pick([60, 65, 68, 70, 75])
    return {
      pregunta: `La escalera forma ${g}° con el piso y la pared forma 90° con el piso. ¿Qué ángulo forma la escalera con la pared?`,
      visual: foto('g5-escalera', 'Escalera apoyada en la pared'),
      correcta: `${90 - g}°`,
      ops: opciones(`${90 - g}°`, [`${180 - g}°`, `${g}°`, `${90 - g + 10}°`]),
      pista: 'Los tres ángulos del triángulo que forman suman 180°: 180 − 90 − el de la escalera.',
      hablar: '¿Qué ángulo forma con la pared?',
    }
  },
}

// ── 6.°: perímetros y áreas ──────────────────────────────────────────────────
const LUGAR = {
  huerto: { img: 'g6-huerto', alt: 'Huerto con cerca', u: 'm', a: [6, 14], b: [3, 9] },
  cancha: { img: 'g6-cancha', alt: 'Cancha de fútbol', u: 'm', a: [20, 40], b: [12, 22] },
  cuadro: { img: 'g6-cuadro', alt: 'Cuadro con marco', u: 'cm', a: [30, 60], b: [20, 40] },
}
function medidas(l) {
  const a = rnd(...l.a)
  let b = rnd(...l.b)
  if (b >= a) b = a - rnd(1, 3)
  return [a, b]
}
const pregPer = {
  huerto: 'Hay que cercar todo el huerto. ¿Cuántos metros de cerca se necesitan?',
  cancha: 'Ana corre una vuelta completa alrededor de la cancha. ¿Cuántos metros corre?',
  cuadro: '¿Cuántos centímetros de madera tiene el marco alrededor del cuadro?',
}
const pregArea = {
  huerto: '¿Cuántos metros cuadrados de tierra tiene el huerto para sembrar?',
  cancha: '¿Cuántos metros cuadrados de pasto sintético cubren la cancha?',
  cuadro: '¿Cuántos centímetros cuadrados de vidrio necesita el cuadro?',
}

const terreno6 = {
  N: () => {
    const k = pick(Object.keys(LUGAR))
    const l = LUGAR[k]
    const [a, b] = medidas(l)
    const ok = 2 * (a + b)
    return {
      pregunta: pregPer[k],
      visual: foto(l.img, l.alt, { abajo: `${a} ${l.u}`, derecha: `${b} ${l.u}` }),
      correcta: `${ok} ${l.u}`,
      ops: opciones(`${ok} ${l.u}`, [`${a + b} ${l.u}`, `${a * b} ${l.u}`, `${2 * a + b} ${l.u}`]),
      pista: `El perímetro es dar toda la vuelta: ${a} + ${b} + ${a} + ${b}.`,
      hablar: pregPer[k],
    }
  },
  P: () => {
    const k = rnd(0, 3)
    if (k === 0) {
      // Baldosas: se pueden contar en la imagen (6 × 4) y el lado cambia.
      const lado = pick([1, 2, 3])
      const a = 6 * lado,
        b = 4 * lado
      const ok = a * b
      return {
        pregunta: `Cada baldosa cuadrada mide ${lado} m de lado. ¿Cuánto mide el área del piso?`,
        visual: foto('g6-baldosas', 'Piso con baldosas', { abajo: `${a} m`, derecha: `${b} m` }),
        correcta: `${ok} m²`,
        ops: opciones(`${ok} m²`, [`${2 * (a + b)} m²`, `24 m²`, `${a + b} m²`, `${ok * 2} m²`]),
        pista: `Largo por ancho: ${a} × ${b}. O cuenta las baldosas y multiplica por lo que mide cada una.`,
        hablar: '¿Cuánto mide el área del piso?',
      }
    }
    const lugar = pick(Object.keys(LUGAR))
    const l = LUGAR[lugar]
    const [a, b] = medidas(l)
    const ok = a * b
    return {
      pregunta: pregArea[lugar],
      visual: foto(l.img, l.alt, { abajo: `${a} ${l.u}`, derecha: `${b} ${l.u}` }),
      correcta: `${ok} ${l.u}²`,
      ops: opciones(`${ok} ${l.u}²`, [
        `${2 * (a + b)} ${l.u}²`,
        `${a + b} ${l.u}²`,
        `${ok + a} ${l.u}²`,
      ]),
      pista: `El área es lo de adentro: largo × ancho = ${a} × ${b}.`,
      hablar: pregArea[lugar],
    }
  },
  L: () => {
    const k = rnd(0, 2)
    if (k === 0) {
      // Terreno en L: el rectángulo grande menos el rincón que falta.
      const A = pick([8, 10, 12, 14]),
        B = pick([6, 8, 10])
      const C = A / 2,
        D = B / 2
      const ok = A * B - (A - C) * (B - D)
      return {
        pregunta: 'Don Pedro tiene este terreno en forma de L. ¿Cuántos metros cuadrados mide?',
        visual: foto('g6-terreno-l', 'Terreno en forma de L', {
          abajo: `${A} m`,
          izquierda: `${B} m`,
          arriba: `${C} m`,
          derecha: `${D} m`,
        }),
        correcta: `${ok} m²`,
        ops: opciones(`${ok} m²`, [`${A * B} m²`, `${2 * (A + B)} m²`, `${A * D + C * D} m²`]),
        pista: `Haz el rectángulo grande (${A} × ${B}) y quítale el rincón vacío (${A - C} × ${B - D}).`,
        hablar: '¿Cuántos metros cuadrados mide el terreno?',
      }
    }
    if (k === 1) {
      const base = pick([20, 30, 40, 50]),
        alt = pick([30, 40, 50, 60])
      const ok = (base * alt) / 2
      return {
        pregunta: '¿Cuánta tela roja tiene el banderín? (área del triángulo)',
        visual: foto('g6-banderin', 'Banderín triangular', {
          base: `${base} cm`,
          altura: `${alt} cm`,
        }),
        correcta: `${ok} cm²`,
        ops: opciones(`${ok} cm²`, [
          `${base * alt} cm²`,
          `${base + alt} cm²`,
          `${2 * (base + alt)} cm²`,
        ]),
        pista: `Un triángulo es la mitad de un rectángulo: ${base} × ${alt} ÷ 2.`,
        hablar: '¿Cuánta tela tiene el banderín?',
      }
    }
    const [a, b] = medidas(LUGAR.huerto)
    const precio = pick([5, 8, 10, 12, 15])
    const ok = 2 * (a + b) * precio
    return {
      pregunta: `El metro de cerca cuesta Bs ${precio}. ¿Cuánto cuesta cercar todo el huerto?`,
      visual: foto('g6-huerto', 'Huerto con cerca', { abajo: `${a} m`, derecha: `${b} m` }),
      correcta: `Bs ${ok}`,
      ops: opciones(`Bs ${ok}`, [
        `Bs ${a * b * precio}`,
        `Bs ${(a + b) * precio}`,
        `Bs ${2 * (a + b) + precio}`,
      ]),
      pista: `Primero el perímetro (${a} + ${b} + ${a} + ${b}) y después por Bs ${precio}.`,
      hablar: '¿Cuánto cuesta cercar el huerto?',
    }
  },
}

export const GEOMETRIA_3D = {
  'mat-5-g-f0': [{ clave: 'foto5', nombre: 'Ángulos y rectas a tu alrededor', gen: angulo5 }],
  'mat-6-g-f0': [{ clave: 'terreno6', nombre: 'Mide el terreno', gen: terreno6 }],
}

/** Todas las imágenes, para las pruebas (que existan en public/). */
export const IMAGENES_GEO = [
  ...new Set([...ESCENAS_ANGULO, ...ESCENAS_RECTAS].map((e) => e.img)),
  'g5-reloj-6',
  'g5-calles-50',
  ...Object.keys(ANCLAS),
]
