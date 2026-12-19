// Juegos nuevos de la cartilla de 1.° a 3.° de Primaria (dueño, 19-12-2026:
// «continúa hasta tenerlo todo»). Plan: https://claude.ai/artifact/GtR3dzpif5ps1Vo4Zus3ar
//
// Son variantes como las de variantes.js: cada una suma a un aprendizaje
// fundamental del Anexo 1 del MISMO grado (la escalera no cambia) y entra
// también a la rotación del camino. Cuando el tema del texto oficial no tiene
// un aprendizaje propio en el Anexo 1 (ordinales, romanos, suma de 5 cifras en
// 3.°…), va al más cercano y lo dice el comentario.
//
// Hablar, leer en voz alta y escribir NO están aquí: son de la familia
// (Art. 52) y van en vozYLetras.js.
import { mezclar, pick, rnd } from './generadores.js'

const SEP = ' · '
const sinHtml = (s) => String(s).replace(/<[^>]+>/g, '')
const igual = (f) => ({ N: f, P: f, L: f })
const niveles = (f) => ({ N: f('N'), P: f('P'), L: f('L') })

/** Un ejercicio de opciones. */
const mc = (pregunta, ok, malas, pista, extra = {}) => ({
  pregunta,
  correcta: ok,
  ops: mezclar([...new Set([ok, ...malas.filter((m) => String(m) !== String(ok))].map(String))]),
  pista,
  hablar: sinHtml(pregunta),
  ...extra,
})
/** Un ejercicio de ordenar: `buenos` en el orden correcto. */
function ordena(pregunta, buenos, pista) {
  const items = buenos.map(String)
  let mezcla = mezclar(items)
  for (let k = 0; k < 6 && mezcla.join(SEP) === items.join(SEP); k++) mezcla = mezclar(items)
  const correcta = items.join(SEP)
  return {
    tipo: 'ordena',
    pregunta,
    items: mezcla,
    correcta,
    ops: [correcta, [...items].reverse().join(SEP)],
    pista,
    hablar: pregunta,
  }
}
/** k números distintos entre a y b (sin `fuera`). */
function distintos(k, a, b, fuera = []) {
  const s = new Set()
  for (let i = 0; s.size < k && i < 500; i++) {
    const x = rnd(a, b)
    if (!fuera.includes(x)) s.add(x)
  }
  return [...s]
}
const miles = (n) => n.toLocaleString('es-BO').replace(/,/g, '.')
const fila = (e, n) =>
  `<div class="visual">${Array.from({ length: n }, () => `<span>${e}</span>`).join('')}</div>`

// ═══════════════════════════════ 1.° LENGUAJE ═══════════════════════════════
// Las letras y las palabras van a «Uso de mayúsculas, minúsculas y punto»
// (cyl-1-go-f0), el aprendizaje de escribir bien en 1.°.
const VOCAL_INICIAL = [
  ['🦆', 'oca', 'o'],
  ['☀️', 'inti', 'i'],
  ['🌶️', 'ají', 'a'],
  ['🍇', 'uva', 'u'],
  ['🧹', 'escoba', 'e'],
  ['🐻', 'oso', 'o'],
  ['🏝️', 'isla', 'i'],
  ['🐝', 'abeja', 'a'],
  ['🦄', 'unicornio', 'u'],
  ['⭐', 'estrella', 'e'],
  ['👁️', 'ojo', 'o'],
  ['🐘', 'elefante', 'e'],
  ['🥑', 'aguacate', 'a'],
  ['🦎', 'iguana', 'i'],
  ['1️⃣', 'uno', 'u'],
]
const VOCALES = ['a', 'e', 'i', 'o', 'u']
const VOCAL_FALTA = [
  ['🦙', 'll_ma', 'a'],
  ['🌙', 'l_na', 'u'],
  ['🥔', 'p_pa', 'a'],
  ['🍲', 's_pa', 'o'],
  ['🪑', 'm_sa', 'e'],
  ['☝️', 'd_do', 'e'],
  ['🐭', 'rat_n', 'ó'],
  ['🌽', 'choc_o', 'l'],
  ['🏠', 'c_sa', 'a'],
  ['🐄', 'vac_', 'a'],
  ['🥚', 'hu_vo', 'e'],
  ['🌳', 'árb_l', 'o'],
  ['🐟', 'p_z', 'e'],
  ['🍞', 'p_n', 'a'],
  ['🧶', 'l_na', 'a'],
]
const NOMBRES_PROPIOS = [
  'Wara',
  'Inti',
  'Sara',
  'Mateo',
  'Ana',
  'Luis',
  'Rosa',
  'Juan',
  'Lupe',
  'Tito',
]
const COSAS_LETRERO = ['pan', 'leche', 'micro', 'tienda', 'feria', 'papas', 'queso', 'salida']
const SILABAS_COMIDA = [
  ['🍲', ['so', 'pa'], ['ma', 'pe']],
  ['🥔', ['pa', 'pa'], ['po', 'ma']],
  ['🍅', ['to', 'ma', 'te'], ['mo', 'ta']],
  ['🧀', ['que', 'so'], ['sa', 'qui']],
  ['🥛', ['le', 'che'], ['la', 'cho']],
  ['🍌', ['plá', 'ta', 'no'], ['pla', 'te']],
  ['🌽', ['cho', 'clo'], ['cha', 'cla']],
  ['🍞', ['pan'], ['pon', 'pin']],
  ['🍯', ['miel'], ['mal', 'mil']],
  ['🍉', ['san', 'dí', 'a'], ['sin', 'do']],
  ['🍍', ['pi', 'ña'], ['pa', 'ño']],
  ['🥚', ['hue', 'vo'], ['hua', 've']],
]

export const CARTILLA_CYL_1 = {
  'cyl-1-go-f0': [
    {
      clave: 'cazavocales',
      nombre: 'Cazavocales',
      gen: igual(() => {
        const [e, w, v] = pick(VOCAL_INICIAL)
        return mc(
          `<span class="emoji-grande">${e}</span> ¿Con qué vocal empieza <b>${w}</b>?`,
          v,
          VOCALES.filter((x) => x !== v),
          `Dilo despacito: ${w[0]}… ${w}.`,
          { hablar: `¿Con qué vocal empieza ${w}?` },
        )
      }),
    },
    {
      clave: 'vocal-falta',
      nombre: 'La vocal que falta',
      gen: igual(() => {
        const [e, w, v] = pick(VOCAL_FALTA)
        const malas =
          v === 'l'
            ? ['r', 'n']
            : v === 'ó'
              ? ['á', 'é']
              : VOCALES.filter((x) => x !== v).slice(0, 3)
        return mc(
          `<span class="emoji-grande">${e}</span> ¿Qué letra falta? <b>${w.replace('_', '__')}</b>`,
          v,
          malas,
          'Di la palabra en voz alta y escucha qué suena en el hueco.',
          { hablar: '¿Qué letra falta?' },
        )
      }),
    },
    {
      clave: 'nombre-letrero',
      nombre: 'Mi nombre en el letrero',
      gen: igual(() => {
        const n = pick(NOMBRES_PROPIOS)
        const otros = mezclar(COSAS_LETRERO).slice(0, 3)
        return mc(
          `En la feria hay letreros. ¿Cuál es el <b>nombre de una persona</b>?`,
          n,
          otros,
          'El nombre de una persona empieza con mayúscula.',
        )
      }),
    },
    {
      clave: 'mercado-silabas',
      nombre: 'El mercado de sílabas',
      gen: igual(() => {
        const [e, sil, otras] = pick(SILABAS_COMIDA)
        // Con 1 o 2 sílabas se elige la palabra bien escrita; con 3, se arma.
        if (sil.length < 3) {
          const malas =
            sil.length === 1 ? otras : [otras[0] + sil[1], sil[0] + otras[1], otras.join('')]
          return mc(
            `<span class="emoji-grande">${e}</span> ¿Cuál es su nombre?`,
            sil.join(''),
            malas,
            'Léelo despacio y mira el dibujo.',
          )
        }
        return ordena(
          `${e} Arma la palabra: toca las sílabas en orden.`,
          sil,
          'Di la palabra despacito, golpe por golpe.',
        )
      }),
    },
  ],
}

// ═══════════════════════════════ 1.° MATEMÁTICA ═════════════════════════════
const LUGARES = [
  ['arriba', 'abajo', 'El cóndor vuela sobre el cerro. ¿Dónde está el cóndor?', '🦅'],
  ['abajo', 'arriba', 'El gato duerme debajo de la mesa. ¿Dónde está el gato?', '🐱'],
  ['adentro', 'afuera', 'La llama está en el corral, con la puerta cerrada. ¿Dónde está?', '🦙'],
  ['afuera', 'adentro', 'La pelota cayó fuera de la caja. ¿Dónde está la pelota?', '⚽'],
  ['adelante', 'atrás', 'Wara va primera en la fila. ¿Dónde está Wara?', '👧'],
  ['atrás', 'adelante', 'Inti es el último de la fila. ¿Dónde está Inti?', '👦'],
  ['cerca', 'lejos', 'La taza está al lado de la mano. ¿La taza está…?', '☕'],
  ['lejos', 'cerca', 'El Illimani se ve chiquito a lo lejos. ¿El Illimani está…?', '🏔️'],
  ['arriba', 'abajo', 'El sombrero está sobre la cabeza del abuelo. ¿Dónde está?', '🎩'],
  ['adentro', 'afuera', 'Los panes están en la bolsa. ¿Dónde están los panes?', '🥖'],
]
const CONJUNTOS = [
  ['frutas', ['🍎', '🍌', '🍇', '🍐', '🍊', '🍍'], ['🐶', '⚽', '🚗']],
  ['animales', ['🦙', '🐶', '🐱', '🐦', '🐟', '🐮'], ['🍎', '🪀', '🧦']],
  ['juguetes', ['⚽', '🪀', '🧸', '🪁', '🎲', '🚗'], ['🍌', '🐱', '🥔']],
  ['ropa', ['🧦', '👕', '👖', '🧢', '🧣', '👟'], ['🍐', '🐦', '🎲']],
]
const CONTAR = ['🦙', '🌽', '🦜', '🥔', '⭐', '🐑', '🍞']
const ORD = [
  'primero',
  'segundo',
  'tercero',
  'cuarto',
  'quinto',
  'sexto',
  'séptimo',
  'octavo',
  'noveno',
  'décimo',
]
const NINOS_FILA = ['Wara', 'Inti', 'Sara', 'Mateo', 'Ana', 'Luis', 'Rosa', 'Juan', 'Lupe', 'Tito']
const MONEDAS_BO = [
  ['10 centavos', '10¢'],
  ['20 centavos', '20¢'],
  ['50 centavos', '50¢'],
  ['1 boliviano', 'Bs 1'],
  ['2 bolivianos', 'Bs 2'],
  ['5 bolivianos', 'Bs 5'],
]
const moneda = (t) => `<div class="visual"><span class="moneda">${t}</span></div>`

export const CARTILLA_MAT_1 = {
  'mat-1-g-f0': [
    {
      clave: 'arriba-abajo',
      nombre: 'Arriba, abajo, adentro',
      gen: igual(() => {
        const [ok, mal, q, e] = pick(LUGARES)
        return mc(
          `<span class="emoji-grande">${e}</span> ${q}`,
          ok,
          [mal],
          'Imagínalo con tu cuerpo.',
        )
      }),
    },
  ],
  'mat-1-e-f0': [
    {
      clave: 'canasta',
      nombre: 'Agrupa en la canasta',
      gen: niveles((n) => () => {
        const [nom, del, otros] = pick(CONJUNTOS)
        if (n === 'N') {
          const intruso = pick(otros)
          const grupo = mezclar([...mezclar(del).slice(0, 3), intruso])
          return mc(
            `En la canasta de <b>${nom}</b>, ¿cuál NO va?`,
            intruso,
            grupo.filter((x) => x !== intruso),
            `Piensa: ¿cuál no es de ${nom}?`,
          )
        }
        const ok = pick(del)
        return mc(
          `¿Cuál va en la canasta de <b>${nom}</b>?`,
          ok,
          mezclar(otros).slice(0, n === 'P' ? 2 : 3),
          `Busca el que es de ${nom}.`,
        )
      }),
    },
  ],
  'mat-1-n-f0': [
    {
      clave: 'cuenta-toca',
      nombre: 'Cuenta y toca',
      gen: niveles((n) => () => {
        const max = n === 'N' ? 10 : n === 'P' ? 15 : 20
        const k = rnd(3, max)
        const e = pick(CONTAR)
        return mc(
          `¿Cuántos hay?`,
          k,
          distintos(3, Math.max(1, k - 3), k + 3, [k]),
          'Toca cada uno con el dedo mientras cuentas.',
          {
            visual: fila(e, k),
          },
        )
      }),
    },
    {
      clave: 'atados',
      nombre: 'Atados de diez',
      gen: niveles((n) => () => {
        const max = n === 'N' ? 3 : n === 'P' ? 6 : 9
        const d = rnd(1, max),
          u = rnd(0, 9)
        const v = d * 10 + u
        const visual = `<div class="visual">${'<span>🪵×10</span>'.repeat(d)}${'<span>🥢</span>'.repeat(u)}</div>`
        return mc(
          `Cada atado tiene 10 palitos. ¿Cuántos palitos hay?`,
          v,
          [u * 10 + d, v + 10, Math.max(1, v - 1)],
          'Cuenta de 10 en 10 los atados y después los sueltos.',
          {
            visual,
          },
        )
      }),
    },
    {
      clave: 'fila-recreo',
      nombre: 'La fila del recreo',
      gen: niveles((n) => () => {
        const largo = n === 'N' ? 5 : n === 'P' ? 7 : 10
        const f = mezclar(NINOS_FILA).slice(0, largo)
        const i = rnd(0, largo - 1)
        return mc(
          `La fila para la merienda: ${f.join(', ')}. ¿En qué puesto está <b>${f[i]}</b>?`,
          ORD[i],
          distintos(3, 0, largo - 1, [i]).map((k) => ORD[k]),
          'Cuenta desde el primero de la fila: primero, segundo, tercero…',
        )
      }),
    },
    {
      clave: 'carrera-llamas',
      nombre: 'La carrera de llamas',
      gen: niveles((n) => () => {
        const k = n === 'N' ? 3 : n === 'P' ? 4 : 5
        const t = mezclar(['🦙 Blanca', '🦙 Café', '🦙 Negra', '🦙 Manchada', '🦙 Chiquita']).slice(
          0,
          k,
        )
        const tiempos = distintos(k, 10, 60).sort((a, b) => a - b)
        const tabla = mezclar(t.map((x, i) => [x, tiempos[i]]))
        return {
          ...ordena(
            `Gana la que tarda MENOS segundos. ${tabla.map(([x, s]) => `${x}: ${s} s`).join(' · ')}. Ordénalas de la primera a la última.`,
            t,
            'La que tardó menos llegó primero.',
          ),
        }
      }),
    },
  ],
  'mat-1-n-f1': [
    {
      clave: 'monedas-bo',
      nombre: 'Monedas de Bolivia',
      gen: niveles((n) => () => {
        if (n === 'N') {
          const [nom, t] = pick(MONEDAS_BO)
          return mc(
            `¿Cuánto vale esta moneda?`,
            nom,
            mezclar(MONEDAS_BO.map(([x]) => x))
              .filter((x) => x !== nom)
              .slice(0, 2),
            'Mira el número de la moneda.',
            {
              visual: moneda(t),
            },
          )
        }
        // Monedas de boliviano: juntar y contar.
        const vals = n === 'P' ? [1, 2] : [1, 2, 5]
        const m = Array.from({ length: rnd(2, 4) }, () => pick(vals))
        const tot = m.reduce((s, x) => s + x, 0)
        return mc(
          `¿Cuántos bolivianos hay?`,
          `Bs ${tot}`,
          distintos(3, Math.max(1, tot - 3), tot + 3, [tot]).map((x) => `Bs ${x}`),
          'Empieza por la moneda más grande y suma las otras.',
          {
            visual: `<div class="visual">${m.map((x) => `<span class="moneda">${x}</span>`).join('')}</div>`,
          },
        )
      }),
    },
  ],
}

// ═══════════════════════════════ 2.° LENGUAJE ═══════════════════════════════
const ARTICULOS_2 = [
  ['llama', 'la'],
  ['cóndor', 'el'],
  ['papas', 'las'],
  ['choclos', 'los'],
  ['casa', 'la'],
  ['río', 'el'],
  ['niñas', 'las'],
  ['perros', 'los'],
  ['mesa', 'la'],
  ['libro', 'el'],
  ['flores', 'las'],
  ['cerros', 'los'],
  ['salteña', 'la'],
  ['árbol', 'el'],
  ['ovejas', 'las'],
  ['panes', 'los'],
]
const PROPIOS = [
  'Sucre',
  'Wara',
  'Titicaca',
  'Illimani',
  'Bolivia',
  'Inti',
  'Potosí',
  'Mamoré',
  'Tarija',
  'Ana',
]
const COMUNES = [
  'llama',
  'río',
  'cerro',
  'lago',
  'ciudad',
  'niña',
  'perro',
  'mesa',
  'escuela',
  'pan',
]
const PALABRAS_ABC = [
  'ají',
  'bufeo',
  'cóndor',
  'durazno',
  'escuela',
  'feria',
  'gato',
  'hormiga',
  'inti',
  'jucumari',
  'llama',
  'mote',
  'nido',
  'oca',
  'paraba',
  'queso',
  'río',
  'salteña',
  'tatú',
  'uva',
  'vicuña',
  'yuca',
  'zorro',
]
const SILABEO = [
  ['sal-te-ña', 3],
  ['ma-ní', 2],
  ['pa-ra-ba', 3],
  ['sol', 1],
  ['ca-sa', 2],
  ['cho-clo', 2],
  ['ma-ri-po-sa', 4],
  ['pan', 1],
  ['cu-ña-pé', 3],
  ['lla-ma', 2],
  ['ji-ra-fa', 3],
  ['te-lé-fo-no', 4],
  ['flor', 1],
  ['tor-ta', 2],
  ['ca-ra-me-lo', 4],
]
const ORACIONES_SP = [
  ['La llama', 'come pasto'],
  ['Mi abuela', 'teje un aguayo'],
  ['El cóndor', 'vuela alto'],
  ['Los niños', 'juegan en el patio'],
  ['Inti', 'lee un cuento'],
  ['Mi mamá', 'vende api'],
  ['El bufeo', 'nada en el río'],
  ['Wara y Sara', 'cantan en la escuela'],
  ['El perro', 'cuida la casa'],
  ['La profesora', 'escribe en la pizarra'],
]
const FAMILIAS = [
  ['pan', ['panadero', 'panadería'], ['pantalón', 'pantera']],
  ['flor', ['florero', 'florista'], ['flaco', 'flota']],
  ['zapato', ['zapatero', 'zapatería'], ['zapallo', 'zanahoria']],
  ['libro', ['librero', 'librería'], ['libre', 'liebre']],
  ['leche', ['lechero', 'lechería'], ['lechuga', 'lejos']],
  ['mar', ['marinero', 'marino'], ['martes', 'mariposa']],
  ['papel', ['papelero', 'papelería'], ['papá', 'papaya']],
  ['carne', ['carnicero', 'carnicería'], ['carnaval', 'carta']],
]
const SINONIMOS = [
  ['contento', 'feliz', ['triste', 'enojado']],
  ['bonito', 'lindo', ['feo', 'sucio']],
  ['rápido', 'veloz', ['lento', 'quieto']],
  ['casa', 'hogar', ['calle', 'cerro']],
  ['niño', 'chico', ['abuelo', 'perro']],
  ['comenzar', 'empezar', ['terminar', 'dormir']],
  ['grande', 'enorme', ['chiquito', 'corto']],
  ['hablar', 'conversar', ['callar', 'correr']],
  ['regalo', 'obsequio', ['tarea', 'juego']],
  ['miedo', 'susto', ['alegría', 'calma']],
]
const ANALOGIAS = [
  ['La llama es al altiplano como el bufeo es al…', 'río', ['cerro', 'desierto']],
  ['El perro ladra como el gato…', 'maúlla', ['vuela', 'nada']],
  ['El pie va en el zapato como la mano va en el…', 'guante', ['sombrero', 'calcetín']],
  ['El pájaro vuela como el pez…', 'nada', ['corre', 'salta']],
  ['El día tiene sol como la noche tiene…', 'luna', ['lluvia', 'nubes']],
  ['El pan es del panadero como la carne es del…', 'carnicero', ['maestro', 'chofer']],
  ['El frío es al invierno como el calor es al…', 'verano', ['lunes', 'mar']],
  ['El ojo sirve para ver como el oído sirve para…', 'oír', ['comer', 'oler']],
]
const RIMAS = [
  ['ratón', 'botón', ['pato', 'mesa']],
  ['luna', 'cuna', ['sol', 'flor']],
  ['gato', 'zapato', ['perro', 'mano']],
  ['flor', 'calor', ['flores', 'hoja']],
  ['llama', 'cama', ['lluvia', 'loma']],
  ['camión', 'corazón', ['casa', 'cielo']],
  ['papa', 'capa', ['pepa', 'pipa']],
  ['estrella', 'botella', ['estrecho', 'estufa']],
  ['pan', 'tucán', ['pez', 'piña']],
  ['canela', 'abuela', ['canasta', 'cama']],
]
const ADJETIVOS = [
  ['🐘', 'grande', ['chiquito', 'delgado']],
  ['🐜', 'pequeña', ['enorme', 'gorda']],
  ['🔥', 'caliente', ['frío', 'mojado']],
  ['🧊', 'frío', ['caliente', 'blando']],
  ['🍋', 'ácido', ['dulce', 'salado']],
  ['🍯', 'dulce', ['amargo', 'salado']],
  ['🐢', 'lenta', ['rápida', 'alta']],
  ['🐆', 'rápido', ['lento', 'dormido']],
  ['🌙', 'brillante', ['oscura', 'mojada']],
  ['🧸', 'suave', ['duro', 'filoso']],
]
const ANTONIMOS = [
  ['alto', 'bajo', ['largo', 'grande']],
  ['frío', 'caliente', ['helado', 'fresco']],
  ['día', 'noche', ['tarde', 'sol']],
  ['abrir', 'cerrar', ['entrar', 'mirar']],
  ['feliz', 'triste', ['alegre', 'contento']],
  ['lleno', 'vacío', ['grande', 'pesado']],
  ['subir', 'bajar', ['saltar', 'correr']],
  ['rápido', 'lento', ['veloz', 'fuerte']],
  ['limpio', 'sucio', ['nuevo', 'lindo']],
  ['encender', 'apagar', ['prender', 'mirar']],
  ['mucho', 'poco', ['bastante', 'todo']],
]
const SILABA_TONICA = [
  ['ca-sa', 'ca'],
  ['pa-pá', 'pá'],
  ['me-sa', 'me'],
  ['ca-fé', 'fé'],
  ['lá-piz', 'lá'],
  ['ra-tón', 'tón'],
  ['pe-lo-ta', 'lo'],
  ['ár-bol', 'ár'],
  ['sa-po', 'sa'],
  ['ca-mión', 'mión'],
  ['to-ma-te', 'ma'],
  ['mú-si-ca', 'mú'],
  ['co-ra-zón', 'zón'],
  ['ven-ta-na', 'ta'],
]
const VERBOS_DIBUJO = [
  ['🏃', 'corre', ['duerme', 'come']],
  ['😴', 'duerme', ['salta', 'canta']],
  ['🍽️', 'come', ['nada', 'lee']],
  ['📖', 'lee', ['baila', 'llora']],
  ['🏊', 'nada', ['escribe', 'come']],
  ['💃', 'baila', ['duerme', 'cocina']],
  ['🎤', 'canta', ['barre', 'nada']],
  ['✍️', 'escribe', ['corre', 'salta']],
  ['🧹', 'barre', ['lee', 'canta']],
  ['😢', 'llora', ['ríe', 'come']],
]
// Conjugación: [infinitivo, yo, él/ella, nosotros]
const CONJ = [
  ['bailar', 'bailo', 'baila', 'bailamos'],
  ['saltar', 'salto', 'salta', 'saltamos'],
  ['cantar', 'canto', 'canta', 'cantamos'],
  ['jugar', 'juego', 'juega', 'jugamos'],
  ['correr', 'corro', 'corre', 'corremos'],
  ['comer', 'como', 'come', 'comemos'],
  ['leer', 'leo', 'lee', 'leemos'],
  ['escribir', 'escribo', 'escribe', 'escribimos'],
  ['tejer', 'tejo', 'teje', 'tejemos'],
  ['vivir', 'vivo', 'vive', 'vivimos'],
]
const PERSONAS = [
  ['Yo', 1],
  ['Wara', 2],
  ['Mi abuelo', 2],
  ['Nosotros', 3],
  ['Inti y yo', 3],
]
const DIALOGOS = [
  {
    t: '— Buenos días, ¿cuánto cuesta el pan? — Un boliviano, casera. — Deme cinco, por favor.',
    q: [
      ['¿Quién dijo «Un boliviano, casera»?', 'La vendedora', ['El niño', 'El chofer']],
      ['¿Quién compró el pan?', 'La persona que dijo «Deme cinco»', ['La vendedora', 'Nadie']],
    ],
  },
  {
    t: '— Profesora, ¿puedo ir al baño? — Sí, Inti, pero vuelve rápido. — Gracias, profesora.',
    q: [
      ['¿Quién pidió permiso?', 'Inti', ['La profesora', 'Wara']],
      ['¿Quién dijo «vuelve rápido»?', 'La profesora', ['Inti', 'La directora']],
    ],
  },
  {
    t: '— Abuela, ¿me cuentas un cuento? — Claro, wawa. Había una vez un zorro… — ¡Me encantan los cuentos del zorro!',
    q: [
      ['¿Quién va a contar el cuento?', 'La abuela', ['La wawa', 'El zorro']],
      ['¿Quién dijo «¡Me encantan los cuentos del zorro!»?', 'La wawa', ['La abuela', 'El zorro']],
    ],
  },
  {
    t: '— Mamá, se me perdió el lápiz. — Búscalo en tu mochila. — ¡Aquí está!',
    q: [
      ['¿Quién perdió el lápiz?', 'El hijo o la hija', ['La mamá', 'El profesor']],
      ['¿Quién dijo «Búscalo en tu mochila»?', 'La mamá', ['El hijo o la hija', 'El lápiz']],
    ],
  },
  {
    t: '— Chofer, ¿esta micro va a la Pérez? — Sí, suba nomás. — ¿Cuánto es el pasaje?',
    q: [
      ['¿Quién dijo «Sí, suba nomás»?', 'El chofer', ['El pasajero', 'La vendedora']],
      ['¿Quién pregunta por el pasaje?', 'El pasajero', ['El chofer', 'Nadie']],
    ],
  },
]

export const CARTILLA_CYL_2 = {
  'cyl-2-go-f0': [
    {
      clave: 'articulos',
      nombre: 'El, la, los, las',
      gen: igual(() => {
        const [w, a] = pick(ARTICULOS_2)
        return mc(
          `¿Cuál va? <b>___ ${w}</b>`,
          a,
          ['el', 'la', 'los', 'las'],
          '¿Es uno o son muchos? ¿Se dice «el» o «la»?',
          {
            hablar: `¿Cuál va con ${w}?`,
          },
        )
      }),
    },
    {
      clave: 'mayuscula',
      nombre: '¿Va con mayúscula?',
      gen: igual(() => {
        const ok = pick(PROPIOS)
        return mc(
          `¿Cuál es un <b>nombre propio</b> y va con mayúscula?`,
          ok,
          mezclar(COMUNES).slice(0, 3),
          'Los nombres de personas, lugares, ríos y lagos van con mayúscula.',
        )
      }),
    },
    {
      clave: 'canasta-nombres',
      nombre: 'La canasta de nombres',
      gen: igual(() => {
        const propio = Math.random() < 0.5
        const w = propio ? pick(PROPIOS) : pick(COMUNES)
        return mc(
          `<b>${w}</b>: ¿a qué canasta va?`,
          propio ? 'Nombre propio' : 'Nombre común',
          [propio ? 'Nombre común' : 'Nombre propio'],
          'Propio: el nombre de UNA persona o lugar. Común: el de cualquiera.',
        )
      }),
    },
    {
      clave: 'abecedario',
      nombre: 'Ordena el abecedario',
      gen: niveles((n) => () => {
        const k = n === 'N' ? 3 : n === 'P' ? 4 : 5
        const ws = mezclar(PALABRAS_ABC).slice(0, k)
        const buenas = [...ws].sort((a, b) => a.localeCompare(b, 'es'))
        return ordena(
          'Ordena las palabras como en el abecedario.',
          buenas,
          'Mira la primera letra de cada palabra: a, b, c, d…',
        )
      }),
    },
    {
      clave: 'silabas',
      nombre: 'Cuenta las sílabas',
      gen: igual(() => {
        const [s, k] = pick(SILABEO)
        return mc(
          `¿Cuántas sílabas tiene <b>${s.replace(/-/g, '')}</b>? Da una palmada por cada una.`,
          k,
          [1, 2, 3, 4],
          `Dilo con palmadas: ${s}.`,
          {
            hablar: `¿Cuántas sílabas tiene ${s.replace(/-/g, '')}?`,
          },
        )
      }),
    },
    {
      clave: 'sujeto-predicado',
      nombre: '¿Quién hace qué?',
      gen: niveles((n) => () => {
        const [s, p] = pick(ORACIONES_SP)
        const otra = pick(ORACIONES_SP.filter(([x]) => x !== s))
        if (n === 'L')
          return mc(
            `«${s} ${p}». ¿Qué <b>hace</b>? (el predicado)`,
            p,
            [s, otra[1]],
            'El predicado dice lo que hace el sujeto.',
          )
        return mc(
          `«${s} ${p}». ¿<b>Quién</b> lo hace? (el sujeto)`,
          s,
          [p, otra[0]],
          'Pregunta: ¿quién ' + p.split(' ')[0] + '?',
        )
      }),
    },
    {
      clave: 'rima',
      nombre: 'Rima con Kusi',
      gen: igual(() => {
        const [w, ok, malas] = pick(RIMAS)
        return mc(
          `¿Qué palabra rima con <b>${w}</b>?`,
          ok,
          malas,
          'Riman cuando terminan con el mismo sonido.',
        )
      }),
    },
    {
      clave: 'adjetivo',
      nombre: '¿Cómo es?',
      gen: igual(() => {
        const [e, ok, malas] = pick(ADJETIVOS)
        return mc(
          `<span class="emoji-grande">${e}</span> ¿Cómo es?`,
          ok,
          malas,
          'El adjetivo dice cómo es algo.',
        )
      }),
    },
    {
      clave: 'contrario',
      nombre: 'Lo contrario',
      gen: igual(() => {
        const [w, ok, malas] = pick(ANTONIMOS)
        return mc(
          `¿Qué es lo contrario de <b>${w}</b>?`,
          ok,
          malas,
          'Lo contrario dice lo opuesto, como día y noche.',
        )
      }),
    },
    {
      clave: 'silaba-fuerte',
      nombre: 'La sílaba fuerte',
      gen: igual(() => {
        const [s, ok] = pick(SILABA_TONICA)
        return mc(
          `<b>${s.replace(/-/g, '')}</b>: ¿qué sílaba suena más fuerte?`,
          ok,
          s.split('-'),
          `Dilo llamándola: ${s}. ¿Dónde levantas la voz?`,
          {
            hablar: `${s.replace(/-/g, '')}. ¿Qué sílaba suena más fuerte?`,
          },
        )
      }),
    },
    {
      clave: 'que-hace',
      nombre: '¿Qué está haciendo?',
      gen: igual(() => {
        const [e, ok, malas] = pick(VERBOS_DIBUJO)
        return mc(
          `<span class="emoji-grande">${e}</span> ¿Qué está haciendo?`,
          ok,
          malas,
          'El verbo es la acción.',
        )
      }),
    },
    {
      clave: 'conjuga',
      nombre: 'Yo bailo, ella baila',
      gen: igual(() => {
        const c = pick(CONJ)
        const [quien, i] = pick(PERSONAS)
        return mc(
          `<b>${quien}</b> ___ (${c[0]}).`,
          c[i],
          c.slice(1).filter((x) => x !== c[i]),
          '¿Quién lo hace? Yo… / ella… / nosotros…',
        )
      }),
    },
  ],
  'cyl-2-cl-f0': [
    {
      clave: 'familia-palabras',
      nombre: 'Familia de palabras',
      gen: igual(() => {
        const [w, fam, malas] = pick(FAMILIAS)
        return mc(
          `¿Cuál es de la familia de <b>${w}</b>?`,
          pick(fam),
          malas,
          `La familia de ${w} tiene a ${w} adentro y habla de lo mismo.`,
        )
      }),
    },
    {
      clave: 'sinonimos',
      nombre: 'Parejas de sinónimos',
      gen: igual(() => {
        const [w, ok, malas] = pick(SINONIMOS)
        return mc(
          `¿Qué palabra quiere decir lo mismo que <b>${w}</b>?`,
          ok,
          malas,
          'Los sinónimos significan lo mismo.',
        )
      }),
    },
    {
      clave: 'analogia',
      nombre: 'Completa la analogía',
      gen: igual(() => {
        const [q, ok, malas] = pick(ANALOGIAS)
        return mc(q, ok, malas, 'Piensa qué tienen en común las dos primeras.')
      }),
    },
    {
      clave: 'quien-dijo',
      nombre: '¿Quién lo dijo?',
      gen: igual(() => {
        const d = pick(DIALOGOS)
        const [q, ok, malas] = pick(d.q)
        return mc(q, ok, malas, 'Cada raya (—) es una persona que habla.', {
          tipo: 'lectura',
          texto: d.t.replace(/ — /g, '<br>— '),
          largas: true,
        })
      }),
    },
  ],
}

// ═══════════════════════════════ 2.° MATEMÁTICA ═════════════════════════════
const columna = (a, b, op) =>
  `<pre class="cuenta-columna">  ${String(a).padStart(4)}\n${op} ${String(b).padStart(4)}\n  ────</pre>`
const SIMETRIA = [
  ['🦋', 'Sí'],
  ['❤️', 'Sí'],
  ['⭐', 'Sí'],
  ['🌙', 'No'],
  ['🎈', 'Sí'],
  ['🐌', 'No'],
  ['🍐', 'Sí'],
  ['🐟', 'No'],
  ['🔺', 'Sí'],
  ['🦶', 'No'],
  ['🏠', 'Sí'],
  ['🐦', 'No'],
]
const CRUCES = [
  ['Los dos rieles del tren', 'Paralelas: nunca se cruzan'],
  ['Las líneas de un cuaderno', 'Paralelas: nunca se cruzan'],
  ['Las orillas de un camino recto', 'Paralelas: nunca se cruzan'],
  ['Las cuerdas de una guitarra', 'Paralelas: nunca se cruzan'],
  ['Una calle que corta a otra en esquina', 'Perpendiculares: se cruzan en esquina'],
  ['El palo y la tabla de una cruz', 'Perpendiculares: se cruzan en esquina'],
  ['El borde de abajo y el de un lado de la puerta', 'Perpendiculares: se cruzan en esquina'],
  ['Las líneas de un signo +', 'Perpendiculares: se cruzan en esquina'],
]
const PROBLEMAS_FERIA = [
  (a, b) => [`Doña Juana tenía ${a} papas y vendió ${b}. ¿Cuántas le quedan?`, a - b],
  (a, b) => [
    `En la panadería hornearon ${a} panes y ya vendieron ${b}. ¿Cuántos faltan vender?`,
    a - b,
  ],
  (a, b) => [
    `Don Pedro llevó ${a} choclos a la feria y le compraron ${b}. ¿Cuántos le sobran?`,
    a - b,
  ],
  (a, b) => [`La escuela tiene ${a} sillas y ${b} están rotas. ¿Cuántas están buenas?`, a - b],
]
const UNIDADES_PUEBLO = [
  ['el largo de una mesa', 'cuartas', ['pasos', 'brazadas']],
  ['el largo del patio de la escuela', 'pasos', ['cuartas', 'dedos']],
  ['el largo de un lápiz', 'dedos', ['pasos', 'brazadas']],
  ['el largo de una soga para la cosecha', 'brazadas', ['dedos', 'cuartas']],
  ['el ancho de un cuaderno', 'cuartas', ['pasos', 'brazadas']],
  ['la distancia de la casa a la tienda', 'pasos', ['dedos', 'cuartas']],
]
const TIEMPO_UNIDAD = [
  ['Hervir un huevo', 'minutos', ['segundos', 'días']],
  ['Un aplauso', 'segundos', ['horas', 'minutos']],
  ['Dormir en la noche', 'horas', ['segundos', 'minutos']],
  ['Lavarse los dientes', 'minutos', ['horas', 'días']],
  ['Las vacaciones de invierno', 'días', ['segundos', 'minutos']],
  ['Parpadear', 'segundos', ['minutos', 'horas']],
  ['El recreo', 'minutos', ['días', 'segundos']],
  ['Cocinar una sopa', 'minutos', ['segundos', 'días']],
]
const BILLETES = [200, 100, 50, 20, 10, 5, 2, 1]
const ROMANOS = [
  [1, 'I'],
  [2, 'II'],
  [3, 'III'],
  [4, 'IV'],
  [5, 'V'],
  [6, 'VI'],
  [7, 'VII'],
  [8, 'VIII'],
  [9, 'IX'],
  [10, 'X'],
  [11, 'XI'],
  [12, 'XII'],
  [14, 'XIV'],
  [15, 'XV'],
  [19, 'XIX'],
  [20, 'XX'],
  [24, 'XXIV'],
  [30, 'XXX'],
  [40, 'XL'],
  [50, 'L'],
]
const ORD_20 = [
  ...ORD,
  'undécimo',
  'duodécimo',
  'decimotercero',
  'decimocuarto',
  'decimoquinto',
  'decimosexto',
  'decimoséptimo',
  'decimoctavo',
  'decimonoveno',
  'vigésimo',
]
const PARTES = [
  [2, 'la mitad', '½'],
  [3, 'un tercio', '⅓'],
  [4, 'un cuarto', '¼'],
]

export const CARTILLA_MAT_2 = {
  'mat-2-n-f0': [
    {
      clave: 'caiman',
      nombre: 'Mayor, menor o igual',
      gen: niveles((n) => () => {
        const max = n === 'N' ? 100 : n === 'P' ? 500 : 1000
        const a = rnd(1, max)
        const b = Math.random() < 0.15 ? a : rnd(1, max)
        const ok = a > b ? '>' : a < b ? '<' : '='
        return mc(
          `🐊 El caimán abre la boca hacia el número MAYOR. <b>${a} ___ ${b}</b>`,
          ok,
          ['>', '<', '='],
          'Compara primero las centenas, después las decenas y al final las unidades.',
          {
            hablar: `¿${a} es mayor, menor o igual que ${b}?`,
          },
        )
      }),
    },
    {
      clave: 'billetes-100',
      nombre: 'Billetes de 100, monedas de 10 y de 1',
      gen: niveles((n) => () => {
        const c = n === 'N' ? 0 : rnd(1, 9),
          d = rnd(1, 9),
          u = rnd(0, 9)
        const v = c * 100 + d * 10 + u
        const vis = `<div class="visual">${'<span class="moneda">100</span>'.repeat(c)}${'<span class="moneda">10</span>'.repeat(d)}${'<span class="moneda">1</span>'.repeat(u)}</div>`
        return mc(
          `¿Cuánto dinero hay?`,
          `Bs ${v}`,
          [v + 10, Math.max(1, v - 10), c * 100 + u * 10 + d, v + 100].map((x) => `Bs ${x}`),
          'Cuenta primero los de 100, después los de 10 y al final los de 1.',
          {
            visual: vis,
          },
        )
      }),
    },
    {
      clave: 'pares',
      nombre: 'Pares e impares',
      gen: niveles((n) => () => {
        const k = n === 'N' ? rnd(2, 12) : n === 'P' ? rnd(10, 99) : rnd(100, 999)
        const ok = k % 2 ? 'Impar: sobra una' : 'Par: no sobra ninguna'
        return mc(
          n === 'N'
            ? `Hay ${k} medias. Si las juntamos de a dos, ¿sobra una?`
            : `¿El número <b>${k}</b> es par o impar?`,
          ok,
          ['Impar: sobra una', 'Par: no sobra ninguna'],
          'Mira la última cifra: 0, 2, 4, 6, 8 es par.',
          n === 'N' ? { visual: fila('🧦', k) } : {},
        )
      }),
    },
    {
      clave: 'suma-columna',
      nombre: 'Suma en columna',
      gen: niveles((n) => () => {
        const [a, b] =
          n === 'N'
            ? [rnd(10, 60), rnd(10, 39)]
            : n === 'P'
              ? [rnd(100, 499), rnd(100, 399)]
              : [rnd(200, 599), rnd(150, 399)]
        const s = a + b
        return mc(
          `Resuelve en columna:`,
          s,
          [s + 10, s - 10, s + 1, s - 100].filter((x) => x > 0),
          'Empieza por las unidades. Si pasa de 9, llevas 1 a las decenas.',
          {
            visual: columna(a, b, '+'),
            hablar: `¿Cuánto es ${a} más ${b}?`,
          },
        )
      }),
    },
    {
      clave: 'resta-columna',
      nombre: 'Resta en columna',
      gen: niveles((n) => () => {
        const [a, b] =
          n === 'N'
            ? [rnd(40, 99), rnd(10, 39)]
            : n === 'P'
              ? [rnd(300, 699), rnd(100, 299)]
              : [rnd(500, 999), rnd(150, 499)]
        const r = a - b
        return mc(
          `Resuelve en columna:`,
          r,
          [r + 10, r - 10, r + 1, r + 100].filter((x) => x > 0),
          'Empieza por las unidades. Si arriba hay menos, pide prestado 1 decena.',
          {
            visual: columna(a, b, '−'),
            hablar: `¿Cuánto es ${a} menos ${b}?`,
          },
        )
      }),
    },
    {
      clave: 'feria',
      nombre: 'Problemas de la feria',
      gen: niveles((n) => () => {
        const a = n === 'N' ? rnd(20, 60) : n === 'P' ? rnd(100, 300) : rnd(300, 900)
        const b = rnd(5, Math.floor(a * 0.7))
        const [q, r] = pick(PROBLEMAS_FERIA)(a, b)
        return mc(q, r, [a + b, r + 10, Math.max(1, r - 1)], 'Si quitan o venden, se resta.')
      }),
    },
    {
      clave: 'paga-justo',
      nombre: 'Paga justo',
      gen: niveles((n) => () => {
        const precio = n === 'N' ? rnd(3, 20) : n === 'P' ? rnd(15, 60) : rnd(50, 200)
        // Billetes y monedas que suman el precio (codicioso), y dos maneras malas.
        const partes = []
        let r = precio
        for (const b of BILLETES)
          while (r >= b) {
            partes.push(b)
            r -= b
          }
        const ok = partes.map((x) => `Bs ${x}`).join(' + ')
        const m1 = [...partes.slice(0, -1), partes.at(-1) === 1 ? 2 : partes.at(-1) - 1]
          .map((x) => `Bs ${x}`)
          .join(' + ')
        const m2 = [...partes, 1].map((x) => `Bs ${x}`).join(' + ')
        return mc(
          `Una bolsa de api cuesta <b>Bs ${precio}</b>. ¿Con cuáles pagas justo, sin vuelto?`,
          ok,
          [m1, m2],
          'Suma lo que das y compáralo con el precio.',
          { largas: true },
        )
      }),
    },
    {
      clave: 'vuelto',
      nombre: 'El vuelto exacto',
      gen: niveles((n) => () => {
        const pago = n === 'N' ? pick([10, 20]) : n === 'P' ? pick([20, 50]) : pick([50, 100, 200])
        const precio = rnd(Math.ceil(pago / 4), pago - 1)
        const v = pago - precio
        return mc(
          `Compras pan por <b>Bs ${precio}</b> y pagas con <b>Bs ${pago}</b>. ¿Cuánto te devuelven?`,
          `Bs ${v}`,
          [v + 1, Math.max(1, v - 1), v + 10].map((x) => `Bs ${x}`),
          `Cuenta desde ${precio} hasta ${pago}.`,
        )
      }),
    },
  ],
  'mat-2-g-f0': [
    {
      clave: 'espejo',
      nombre: 'Completa el espejo',
      gen: igual(() => {
        const [e, ok] = pick(SIMETRIA)
        return mc(
          `<span class="emoji-grande">${e}</span> Si lo doblas por la mitad, ¿las dos partes quedan iguales?`,
          ok,
          ['Sí', 'No'],
          'Imagina una línea al medio: ¿un lado es el espejo del otro?',
        )
      }),
    },
    {
      clave: 'se-cruzan',
      nombre: '¿Se cruzan o no?',
      gen: igual(() => {
        const [q, ok] = pick(CRUCES)
        return mc(
          `<b>${q}</b>: ¿cómo son?`,
          ok,
          ['Paralelas: nunca se cruzan', 'Perpendiculares: se cruzan en esquina'],
          'Paralelas van siempre a la misma distancia. Perpendiculares forman una esquina.',
          { largas: true },
        )
      }),
    },
  ],
  'mat-2-g-f1': [
    {
      clave: 'cuartas',
      nombre: 'Cuartas y pasos',
      gen: igual(() => {
        const [q, ok, malas] = pick(UNIDADES_PUEBLO)
        return mc(
          `Para medir <b>${q}</b>, ¿qué usarías?`,
          ok,
          malas,
          'Lo corto con dedos o cuartas; lo largo con pasos o brazadas.',
        )
      }),
    },
    {
      clave: 'reloj-abuela',
      nombre: 'El reloj de la abuela',
      gen: niveles((n) => () => {
        if (n === 'L') {
          const m = rnd(1, 10)
          return mc(
            `¿Cuántos segundos hay en <b>${m} ${m === 1 ? 'minuto' : 'minutos'}</b>?`,
            m * 60,
            [m * 100, m * 10, m * 60 + 10],
            'Un minuto tiene 60 segundos.',
          )
        }
        const [q, ok, malas] = pick(TIEMPO_UNIDAD)
        return mc(
          `<b>${q}</b>: ¿cuánto tarda más o menos? ¿Segundos, minutos, horas o días?`,
          ok,
          malas,
          'Piensa si dura un ratito, un rato o mucho tiempo.',
        )
      }),
    },
  ],
  'mat-2-n-f1': [
    // Fracciones en 2.°: el texto oficial las nombra; en el Anexo 1 de 2.° el
    // aprendizaje más cercano es repartir en partes iguales.
    {
      clave: 'tiras2',
      nombre: 'Fracciones con tiras',
      gen: igual(() => {
        const [k] = pick(PARTES)
        const pintadas = rnd(1, k - 1)
        const tira = `<div class="visual tira-fr">${Array.from({ length: k }, (_, i) => `<span style="display:inline-block;width:${Math.floor(240 / k)}px;height:28px;border:2px solid var(--fam-deep);background:${i < pintadas ? 'var(--sun)' : 'transparent'}"></span>`).join('')}</div>`
        return mc(
          `La tira está partida en ${k} partes iguales. ¿Qué parte está pintada?`,
          `${pintadas}/${k}`,
          [`${k}/${pintadas}`, `${pintadas}/${k + 1}`, `${k - pintadas}/${k}`, `1/${k + 1}`],
          'Cuenta en cuántas partes iguales está partida.',
          { visual: tira },
        )
      }),
    },
    {
      clave: 'torta2',
      nombre: 'La torta en familia',
      gen: niveles((n) => () => {
        const [k, nom] = pick(PARTES)
        const personas = n === 'N' ? k : k * pick([1, 2])
        const comida = pick(['una torta', 'una pizza', 'una sandía', 'una marraqueta', 'un queque'])
        if (n === 'N')
          return mc(
            `Tenemos ${comida} para <b>${k}</b> personas, en partes iguales. ¿Cuánto le toca a cada una?`,
            nom,
            PARTES.filter(([x]) => x !== k).map(([, x]) => x),
            'Si son 2, la mitad; si son 3, un tercio; si son 4, un cuarto.',
          )
        const porciones = personas
        return mc(
          `Partimos ${personas === k ? 'una torta' : 'dos tortas'} en ${nom === 'la mitad' ? 'mitades' : nom === 'un tercio' ? 'tercios' : 'cuartos'}. ¿Cuántos pedazos hay?`,
          porciones,
          [porciones + 1, Math.max(1, porciones - 1), porciones * 2],
          'Cada torta da tantos pedazos como partes.',
        )
      }),
    },
  ],
  'mat-2-e-f0': [
    // Ordinales y romanos: series de números con otro nombre. En el Anexo 1
    // de 2.° van con las secuencias numéricas.
    {
      clave: 'fila-20',
      nombre: 'La fila del recreo',
      gen: niveles((n) => () => {
        const hasta = n === 'N' ? 10 : n === 'P' ? 15 : 20
        const i = rnd(0, hasta - 1)
        return mc(
          `En la fila hay ${hasta} niños. Lupe está en el puesto <b>${i + 1}</b>. ¿Cómo se dice?`,
          ORD_20[i],
          distintos(3, 0, hasta - 1, [i]).map((k) => ORD_20[k]),
          'Primero, segundo, tercero… décimo, undécimo, duodécimo… vigésimo.',
        )
      }),
    },
    {
      clave: 'romanos',
      nombre: 'Capítulos romanos',
      gen: niveles((n) => () => {
        const lista = ROMANOS.filter(([v]) => v <= (n === 'N' ? 10 : n === 'P' ? 20 : 50))
        const [v, r] = pick(lista)
        return mc(
          `El libro dice «Capítulo <b>${r}</b>». ¿Qué número es?`,
          v,
          distintos(3, 1, n === 'L' ? 50 : n === 'P' ? 20 : 10, [v]),
          'I = 1, V = 5, X = 10, L = 50. Si uno chico va antes de uno grande, se resta: IV = 4.',
        )
      }),
    },
  ],
}

// ═══════════════════════════════ 3.° LENGUAJE ═══════════════════════════════
const SENALES = [
  ['🚸', 'Cuidado: niños cruzando', ['Prohibido jugar', 'Zona de comida']],
  ['🚭', 'Prohibido fumar', ['Aquí se fuma', 'Baño']],
  ['♿', 'Lugar para personas en silla de ruedas', ['Zona de bicicletas', 'Salida']],
  ['🚻', 'Baños', ['Cocina', 'Dirección']],
  ['🔇', 'Silencio, sin sonido', ['Música fuerte', 'Teléfono']],
  ['♻️', 'Reciclar la basura', ['Basura para quemar', 'Peligro']],
  ['🚫', 'Prohibido', ['Permitido', 'Salida']],
  ['⚠️', 'Peligro, cuidado', ['Lugar tranquilo', 'Tienda']],
  ['🤫', 'Pide silencio', ['Pide comida', 'Saluda']],
  ['👍', 'Está bien, de acuerdo', ['Está mal', 'No sé']],
  ['🆘', 'Pide ayuda urgente', ['Está todo bien', 'Hora de comer']],
]
const SERIES_INTRUSA = [
  [['llama', 'alpaca', 'vicuña'], 'bufeo'],
  [['lunes', 'martes', 'jueves'], 'enero'],
  [['rojo', 'verde', 'amarillo'], 'cuadrado'],
  [['papa', 'oca', 'yuca'], 'manzana'],
  [['La Paz', 'Oruro', 'Potosí'], 'Perú'],
  [['charango', 'quena', 'zampoña'], 'pelota'],
  [['salteña', 'cuñapé', 'api'], 'mesa'],
  [['cóndor', 'paraba', 'tucán'], 'jaguar'],
  [['mesa', 'silla', 'cama'], 'pera'],
  [['río', 'lago', 'mar'], 'cerro'],
]
const MISMA_LETRA = [
  ['cama', 'casa', 'cebolla', 'cielo', 'cóndor', 'cuna'],
  ['pato', 'pera', 'piña', 'pozo', 'puma', 'pan'],
  ['mamá', 'mesa', 'mico', 'mono', 'mula', 'maíz'],
  ['saco', 'sello', 'silla', 'sopa', 'sur', 'sal'],
  ['tapa', 'tela', 'tío', 'torta', 'tuna', 'tatú'],
  ['llama', 'llave', 'lleno', 'llorar', 'lluvia', 'llano'],
]
const DIMINUTIVOS = [
  ['perro', 'perrito', 'perrazo'],
  ['casa', 'casita', 'casota'],
  ['wawa', 'wawita', 'wawota'],
  ['gato', 'gatito', 'gatazo'],
  ['zapato', 'zapatito', 'zapatote'],
  ['mesa', 'mesita', 'mesota'],
  ['libro', 'librito', 'librote'],
  ['llama', 'llamita', 'llamota'],
  ['árbol', 'arbolito', 'arbolote'],
  ['pan', 'pancito', 'panote'],
]
const SILABEO_3 = [
  ['ma-ri-po-sa', 4],
  ['cu-ña-pé', 3],
  ['cho-co-la-te', 4],
  ['te-lé-fo-no', 4],
  ['es-cue-la', 3],
  ['bi-ci-cle-ta', 4],
  ['ca-mi-se-ta', 4],
  ['to-ma-te', 3],
  ['pa-ra-guas', 3],
  ['ca-ra-col', 3],
  ['hi-po-pó-ta-mo', 5],
  ['di-no-sau-rio', 4],
]
const MP_MB = [
  ['ca_po', 'm', 'campo'],
  ['ta_bor', 'm', 'tambor'],
  ['i_vierno', 'n', 'invierno'],
  ['e_vase', 'n', 'envase'],
  ['ho_bro', 'm', 'hombro'],
  ['li_pio', 'm', 'limpio'],
  ['co_vento', 'n', 'convento'],
  ['ca_bio', 'm', 'cambio'],
  ['i_flar', 'n', 'inflar'],
  ['e_fermo', 'n', 'enfermo'],
  ['so_bra', 'm', 'sombra'],
  ['tie_po', 'm', 'tiempo'],
  ['e_viar', 'n', 'enviar'],
  ['co_fite', 'n', 'confite'],
]
const PRONOMBRES = [
  ['<b>Wara</b> canta.', 'Ella', ['Él', 'Nosotros']],
  ['<b>Inti</b> corre.', 'Él', ['Ella', 'Ellas']],
  ['<b>Ana y Rosa</b> juegan.', 'Ellas', ['Ellos', 'Él']],
  ['<b>Luis y Juan</b> leen.', 'Ellos', ['Ellas', 'Ella']],
  ['<b>Mi hermano y yo</b> cocinamos.', 'Nosotros', ['Ellos', 'Ustedes']],
  ['<b>La abuela</b> teje.', 'Ella', ['Él', 'Ellos']],
  ['<b>El cóndor</b> vuela.', 'Él', ['Ella', 'Nosotros']],
  ['<b>Las llamas</b> comen.', 'Ellas', ['Ellos', 'Él']],
  ['<b>Los niños</b> saltan.', 'Ellos', ['Ellas', 'Ella']],
]
const TIEMPOS = [
  ['Ayer', 'jugué', ['juego', 'jugaré']],
  ['Hoy', 'juego', ['jugué', 'jugaré']],
  ['Mañana', 'jugaré', ['jugué', 'juego']],
  ['Ayer', 'comí', ['como', 'comeré']],
  ['Hoy', 'como', ['comí', 'comeré']],
  ['Mañana', 'comeré', ['comí', 'como']],
  ['Ayer', 'bailé', ['bailo', 'bailaré']],
  ['Mañana', 'viajaré', ['viajé', 'viajo']],
  ['Ayer', 'escribí', ['escribo', 'escribiré']],
  ['Hoy', 'leo', ['leí', 'leeré']],
]
const ADIVINAS = [
  [
    'Tengo plumas rojas, azules y amarillas, un pico muy fuerte y vivo en el oriente. ¿Quién soy?',
    'La paraba',
    ['El cóndor', 'La llama'],
  ],
  [
    'Soy el ave más grande de los Andes, vuelo muy alto y estoy en el escudo de Bolivia. ¿Quién soy?',
    'El cóndor',
    ['El picaflor', 'La paraba'],
  ],
  [
    'Soy un delfín rosado y vivo en los ríos de la Amazonía. ¿Quién soy?',
    'El bufeo',
    ['El caimán', 'La trucha'],
  ],
  [
    'Soy un lago muy grande y alto, entre Bolivia y Perú, con islas y totoras. ¿Qué soy?',
    'El lago Titicaca',
    ['El río Mamoré', 'El salar de Uyuni'],
  ],
  [
    'Soy blanco, inmenso y de sal, y en lluvias parezco un espejo. ¿Qué soy?',
    'El salar de Uyuni',
    ['El Illimani', 'El Titicaca'],
  ],
  [
    'Soy un nevado que cuida a la ciudad de La Paz. ¿Qué soy?',
    'El Illimani',
    ['El Sajama', 'El Huayna Potosí'],
  ],
  [
    'Tengo cuello largo, lana suave y llevo carga por el altiplano. ¿Quién soy?',
    'La llama',
    ['El jaguar', 'El tatú'],
  ],
  [
    'Soy un oso de pelo negro con manchas claras en la cara, y vivo en los Yungas. ¿Quién soy?',
    'El jucumari',
    ['El puma', 'El zorro'],
  ],
]
const BUFEO = {
  t: 'El bufeo es un delfín de agua dulce. Vive en los ríos de la Amazonía boliviana, como el Mamoré y el Iténez. Su piel es rosada o gris. Come peces y respira aire, por eso sube a la superficie. En Bolivia está protegido por ley: es Patrimonio Natural del país.',
  q: [
    ['¿Dónde vive el bufeo?', 'En los ríos de la Amazonía', ['En el mar', 'En el lago Titicaca']],
    ['¿De qué color es su piel?', 'Rosada o gris', ['Verde', 'Amarilla']],
    ['¿Qué come el bufeo?', 'Peces', ['Pasto', 'Frutas']],
    ['¿Por qué sube a la superficie?', 'Porque respira aire', ['Porque tiene frío', 'Para dormir']],
    ['¿Qué dice la ley de Bolivia?', 'Que está protegido', ['Que se puede cazar', 'Que es un pez']],
    ['¿Qué es el bufeo?', 'Un delfín de agua dulce', ['Un pez de mar', 'Una tortuga']],
    ['Nombra un río donde vive.', 'El Mamoré', ['El Pilcomayo', 'El Desaguadero']],
  ],
}
const MITO_DATO = [
  ['La lluvia cae cuando las nubes están cargadas de agua.', 'Dato real'],
  ['La abuela Grillo trae la lluvia con su canto.', 'Lo cuenta el mito'],
  ['Las plantas necesitan agua para crecer.', 'Dato real'],
  ['Un grillo gigante guarda toda el agua del mundo.', 'Lo cuenta el mito'],
  ['El agua de los ríos baja de los cerros.', 'Dato real'],
  ['El sol se esconde en el lago para dormir.', 'Lo cuenta el mito'],
  ['En la época de lluvias crecen los ríos.', 'Dato real'],
  ['Las nubes son el aliento de un dios del cerro.', 'Lo cuenta el mito'],
  ['El agua se evapora con el calor del sol.', 'Dato real'],
  ['Los truenos son el enojo de un gigante.', 'Lo cuenta el mito'],
]
const PARRAFOS = [
  {
    t: 'La quinua es un grano andino muy nutritivo. Se cultiva en el altiplano. Con ella se hacen sopas, pitos y galletas. A mi hermano le gusta con leche.',
    idea: 'La quinua es un grano andino muy nutritivo.',
    resumen: 'La quinua es un grano nutritivo del altiplano con el que se hacen muchas comidas.',
    malos: ['A mi hermano le gusta la quinua con leche.', 'Las galletas son ricas.'],
    mapa: ['quinua', 'altiplano', 'sopas'],
  },
  {
    t: 'El cóndor es el ave más grande de los Andes. Puede volar muy alto sin mover las alas. Vive en los cerros y está en el escudo de Bolivia. Ayer vi uno en la tele.',
    idea: 'El cóndor es el ave más grande de los Andes.',
    resumen: 'El cóndor es la gran ave de los Andes, vuela alto y está en el escudo de Bolivia.',
    malos: ['Ayer vi un cóndor en la tele.', 'Los cerros son altos.'],
    mapa: ['cóndor', 'Andes', 'escudo'],
  },
  {
    t: 'Lavarse las manos nos protege de enfermedades. El jabón quita los microbios. Hay que lavarse antes de comer y después de ir al baño. El jabón de mi casa es verde.',
    idea: 'Lavarse las manos nos protege de enfermedades.',
    resumen: 'Lavarse las manos con jabón antes de comer y después del baño nos protege.',
    malos: ['El jabón de mi casa es verde.', 'Las manos tienen dedos.'],
    mapa: ['manos', 'jabón', 'microbios'],
  },
  {
    t: 'El salar de Uyuni es el desierto de sal más grande del mundo. Está en Potosí. En época de lluvia parece un espejo gigante. Mi tío fue en flota.',
    idea: 'El salar de Uyuni es el desierto de sal más grande del mundo.',
    resumen:
      'El salar de Uyuni, en Potosí, es el desierto de sal más grande y en lluvias parece un espejo.',
    malos: ['Mi tío fue al salar en flota.', 'La sal es blanca.'],
    mapa: ['salar', 'Potosí', 'espejo'],
  },
  {
    t: 'Las abejas hacen la miel en sus panales. Vuelan de flor en flor y llevan el polen. Así ayudan a que nazcan frutas. Una vez una abeja me picó.',
    idea: 'Las abejas hacen la miel y ayudan a que nazcan frutas.',
    resumen: 'Las abejas hacen miel y, al llevar polen de flor en flor, ayudan a que haya frutas.',
    malos: ['Una vez una abeja me picó.', 'Las flores son bonitas.'],
    mapa: ['abejas', 'miel', 'polen'],
  },
  {
    t: 'El charango es un instrumento de cuerdas de los Andes. Antes se hacía con el caparazón del quirquincho; hoy se hace de madera. Tiene diez cuerdas. Mi primo toca en la banda.',
    idea: 'El charango es un instrumento de cuerdas de los Andes.',
    resumen: 'El charango es un instrumento andino de diez cuerdas que hoy se hace de madera.',
    malos: ['Mi primo toca en la banda.', 'La madera es dura.'],
    mapa: ['charango', 'cuerdas', 'madera'],
  },
  {
    t: 'Los árboles nos dan sombra, frutas y aire limpio. También son la casa de muchos animales. Por eso hay que cuidarlos y no talarlos. En mi patio hay un molle.',
    idea: 'Los árboles nos dan sombra, frutas y aire limpio, por eso hay que cuidarlos.',
    resumen:
      'Los árboles dan sombra, frutas, aire limpio y casa a los animales: hay que cuidarlos.',
    malos: ['En mi patio hay un molle.', 'Los animales corren.'],
    mapa: ['árboles', 'sombra', 'cuidar'],
  },
]
const CLASES_ORACION = [
  ['¿Dónde está mi lápiz?', 'Pregunta'],
  ['¡Qué lindo día!', 'Exclamación'],
  ['Hoy llueve en Oruro.', 'Afirmación'],
  ['No quiero sopa.', 'Negación'],
  ['¿Vienes a la feria?', 'Pregunta'],
  ['¡Cuidado con el perro!', 'Exclamación'],
  ['Mi abuela vive en Sucre.', 'Afirmación'],
  ['No hay clases el sábado.', 'Negación'],
  ['¿Cuántos años tienes?', 'Pregunta'],
  ['¡Ganamos el partido!', 'Exclamación'],
]

export const CARTILLA_CYL_3 = {
  'cyl-3-cl-f0': [
    {
      clave: 'senales',
      nombre: 'Señales que hablan',
      gen: igual(() => {
        const [e, ok, malas] = pick(SENALES)
        return mc(
          `<span class="emoji-grande">${e}</span> ¿Qué quiere decir esta señal?`,
          ok,
          malas,
          'Las señales hablan sin palabras: ¿dónde la viste?',
          { largas: true },
        )
      }),
    },
    {
      clave: 'intrusa',
      nombre: 'La palabra intrusa',
      gen: igual(() => {
        const [serie, intrusa] = pick(SERIES_INTRUSA)
        return mc(
          `¿Qué palabra NO es de la serie?`,
          intrusa,
          serie,
          'Busca qué tienen en común casi todas.',
        )
      }),
    },
    {
      clave: 'adivina',
      nombre: 'Adivina qué es',
      gen: igual(() => {
        const [q, ok, malas] = pick(ADIVINAS)
        return mc(q, ok, malas, 'Lee cada pista y piensa qué cumple con todas.', { largas: true })
      }),
    },
    {
      clave: 'bufeo',
      nombre: 'Datos del bufeo',
      gen: igual(() => {
        const [q, ok, malas] = pick(BUFEO.q)
        return mc(q, ok, malas, 'La respuesta está en el texto: búscala.', {
          tipo: 'lectura',
          texto: BUFEO.t,
          largas: true,
        })
      }),
    },
    {
      clave: 'mito-dato',
      nombre: '¿Mito o dato real?',
      gen: igual(() => {
        const [t, ok] = pick(MITO_DATO)
        return mc(
          `«${t}»`,
          ok,
          ['Dato real', 'Lo cuenta el mito'],
          'Un dato real se puede comprobar en la naturaleza. El mito explica las cosas con personajes mágicos.',
          { largas: true },
        )
      }),
    },
    {
      clave: 'subraya',
      nombre: 'Subraya lo importante',
      gen: igual(() => {
        const p = pick(PARRAFOS)
        return mc(
          `¿Qué frase subrayarías por ser la más importante?`,
          p.idea,
          p.malos,
          'La más importante es la que habla de todo el párrafo.',
          { tipo: 'lectura', texto: p.t, largas: true },
        )
      }),
    },
    {
      clave: 'resumen',
      nombre: 'El mejor resumen',
      gen: igual(() => {
        const p = pick(PARRAFOS)
        return mc(
          `¿Cuál es el mejor resumen?`,
          p.resumen,
          p.malos,
          'Un buen resumen dice lo importante en pocas palabras, sin detalles sueltos.',
          { tipo: 'lectura', texto: p.t, largas: true },
        )
      }),
    },
    {
      clave: 'mapa',
      nombre: 'Arma el mapa',
      gen: igual(() => {
        const p = pick(PARRAFOS)
        const otro = pick(PARRAFOS.filter((x) => x !== p))
        return mc(
          `¿Qué palabra va en el <b>centro</b> del mapa semántico?`,
          p.mapa[0],
          [p.mapa[1], otro.mapa[0], p.mapa[2]],
          'En el centro va el tema del que habla todo el texto.',
          { tipo: 'lectura', texto: p.t },
        )
      }),
    },
    {
      clave: 'diccionario',
      nombre: 'El diccionario de Kusi',
      gen: niveles((n) => () => {
        const grupo = pick(MISMA_LETRA)
        const k = n === 'N' ? 3 : n === 'P' ? 4 : 5
        const ws = mezclar(grupo).slice(0, k)
        return ordena(
          'Todas empiezan igual. Ordénalas como en el diccionario.',
          [...ws].sort((a, b) => a.localeCompare(b, 'es')),
          'Si la primera letra es igual, mira la segunda.',
        )
      }),
    },
    {
      clave: 'busca-dicc',
      nombre: 'Busca en el diccionario',
      gen: igual(() => {
        // Ni la primera ni la última: siempre queda «entre» dos vecinas.
        const i = rnd(1, PALABRAS_ABC.length - 2)
        const w = PALABRAS_ABC[i]
        const entre = (j) => `Entre «${PALABRAS_ABC[j - 1]}» y «${PALABRAS_ABC[j + 1]}»`
        const ok = entre(i)
        const lejos = (d) => 1 + ((i - 1 + d) % (PALABRAS_ABC.length - 2))
        const malas = [entre(lejos(4)), entre(lejos(8)), `Antes de «${PALABRAS_ABC[0]}»`]
        return mc(
          `¿Dónde encuentras <b>${w}</b> en el diccionario?`,
          ok,
          malas,
          'El diccionario va en el orden del abecedario.',
          { largas: true },
        )
      }),
    },
  ],
  'cyl-3-go-f0': [
    {
      clave: 'chiquito-grandote',
      nombre: 'Chiquito y grandote',
      gen: igual(() => {
        const [w, dim, aum] = pick(DIMINUTIVOS)
        const chico = Math.random() < 0.5
        return mc(
          chico
            ? `¿Cuál es el <b>diminutivo</b> (en chiquito) de <b>${w}</b>?`
            : `¿Cuál es el <b>aumentativo</b> (en grandote) de <b>${w}</b>?`,
          chico ? dim : aum,
          [chico ? aum : dim, w],
          'Diminutivo: -ito, -ita. Aumentativo: -ote, -azo.',
        )
      }),
    },
    {
      clave: 'silabas3',
      nombre: 'Cuenta las sílabas',
      gen: igual(() => {
        const [s, k] = pick(SILABEO_3)
        const w = s.replace(/-/g, '')
        const nom = { 2: 'bisílaba', 3: 'trisílaba', 4: 'tetrasílaba', 5: 'pentasílaba' }
        return mc(
          `<b>${w}</b>: ¿cuántas sílabas tiene?`,
          `${k} (${nom[k]})`,
          [2, 3, 4, 5].filter((x) => x !== k).map((x) => `${x} (${nom[x]})`),
          `Sepárala con palmadas: ${s}.`,
          { hablar: `${w}. ¿Cuántas sílabas tiene?` },
        )
      }),
    },
    {
      clave: 'mp-mb',
      nombre: 'Antes de p y b va m',
      gen: igual(() => {
        const [w, ok] = pick(MP_MB)
        return mc(
          `¿Qué letra va? <b>${w.replace('_', '__')}</b>`,
          ok,
          [ok === 'm' ? 'n' : 'm'],
          'Antes de p y b se escribe m. Antes de v y f se escribe n.',
        )
      }),
    },
    {
      clave: 'pronombres',
      nombre: 'Yo, tú, nosotros',
      gen: igual(() => {
        const [o, ok, malas] = pick(PRONOMBRES)
        return mc(
          `${o} ¿Con qué pronombre cambias lo resaltado?`,
          ok,
          malas,
          '¿Es una persona o varias? ¿Hombres, mujeres o con «yo»?',
        )
      }),
    },
    {
      clave: 'tiempos',
      nombre: 'Ayer, hoy, mañana',
      gen: igual(() => {
        const [cuando, ok, malas] = pick(TIEMPOS)
        return mc(
          `<b>${cuando}</b> yo ___ .`,
          ok,
          malas,
          'Ayer = pasado, hoy = presente, mañana = futuro.',
        )
      }),
    },
    {
      clave: 'clases-oracion',
      nombre: '¿Pregunta o exclamación?',
      gen: igual(() => {
        const [o, ok] = pick(CLASES_ORACION)
        return mc(
          `«${o}» ¿Qué clase de oración es?`,
          ok,
          ['Pregunta', 'Exclamación', 'Afirmación', 'Negación'],
          'Mira los signos: ¿ ? pregunta, ¡ ! exclamación.',
        )
      }),
    },
  ],
}

// ═══════════════════════════════ 3.° MATEMÁTICA ═════════════════════════════
// En el Anexo 1 de 3.° no hay un aprendizaje de suma y resta ni de números
// grandes: van a «Multiplicación y división exacta» (mat-3-n-f0), el de
// operaciones con números naturales del grado.
const ANGULOS = [
  ['3:00', 'Recto (como una esquina)'],
  ['9:00', 'Recto (como una esquina)'],
  ['1:00', 'Agudo (más cerrado)'],
  ['2:00', 'Agudo (más cerrado)'],
  ['11:00', 'Agudo (más cerrado)'],
  ['4:00', 'Obtuso (más abierto)'],
  ['5:00', 'Obtuso (más abierto)'],
  ['8:00', 'Obtuso (más abierto)'],
  ['10:00', 'Agudo (más cerrado)'],
  ['7:00', 'Obtuso (más abierto)'],
]
const CIRCULO = [
  ['Una moneda entera', 'Círculo'],
  ['Un aro de hula hula', 'Circunferencia'],
  ['Una tortilla', 'Círculo'],
  ['El borde de un vaso', 'Circunferencia'],
  ['Un anillo', 'Circunferencia'],
  ['Una galleta redonda', 'Círculo'],
  ['La llanta de la bici (solo el borde)', 'Circunferencia'],
  ['Un plato lleno de comida', 'Círculo'],
  ['La línea de la cancha en el centro', 'Circunferencia'],
  ['Un botón', 'Círculo'],
]
const MEDIDAS_FERIA = [
  ['¿Cuántas libras tiene una arroba?', '25 libras', ['10 libras', '100 libras']],
  [
    '¿Cuántos kilos tiene una arroba, más o menos?',
    'Unos 11 kilos y medio',
    ['1 kilo', '50 kilos'],
  ],
  ['¿Cuántos gramos tiene un kilo?', '1.000 gramos', ['100 gramos', '10 gramos']],
  ['¿Cuántas arrobas tiene un quintal?', '4 arrobas', ['2 arrobas', '10 arrobas']],
  ['¿Qué pesa más: 1 arroba o 1 kilo?', '1 arroba', ['1 kilo', 'Pesan igual']],
  ['¿Cuántos medios kilos hacen 1 kilo?', '2', ['4', '10']],
  ['¿Cuántas libras son 2 arrobas?', '50 libras', ['25 libras', '100 libras']],
  [
    'Para comprar papa para todo el mes, ¿qué conviene pedir?',
    'Una arroba',
    ['Un gramo', 'Una cucharita'],
  ],
]

export const CARTILLA_MAT_3 = {
  'mat-3-n-f0': [
    {
      clave: 'caiman3',
      nombre: 'Mayor, menor o igual',
      gen: niveles((n) => () => {
        const max = n === 'N' ? 9999 : 99999
        const a = rnd(1000, max)
        const b =
          n === 'L'
            ? a + pick([-1, 1]) * pick([1, 10, 100, 1000])
            : Math.random() < 0.1
              ? a
              : rnd(1000, max)
        const ok = a > b ? '>' : a < b ? '<' : '='
        return mc(
          `🐊 <b>${miles(a)} ___ ${miles(b)}</b>`,
          ok,
          ['>', '<', '='],
          'Compara cifra por cifra desde la izquierda.',
          { hablar: `¿${a} es mayor, menor o igual que ${b}?` },
        )
      }),
    },
    {
      clave: 'suma-columna3',
      nombre: 'Suma en columna',
      gen: niveles((n) => () => {
        const [a, b] =
          n === 'N' ? [rnd(100, 899), rnd(100, 899)] : [rnd(1000, 49999), rnd(1000, 49999)]
        const s = a + b
        return mc(
          `Resuelve en columna:`,
          miles(s),
          [s + 10, s - 10, s + 100, s + 1000].map(miles),
          'Unidades con unidades, decenas con decenas… Si pasa de 9, llevas.',
          {
            visual: `<pre class="cuenta-columna">  ${String(a).padStart(6)}\n+ ${String(b).padStart(6)}\n  ──────</pre>`,
            hablar: `¿Cuánto es ${a} más ${b}?`,
          },
        )
      }),
    },
    {
      clave: 'resta-columna3',
      nombre: 'Resta en columna',
      gen: niveles((n) => () => {
        const a = n === 'N' ? rnd(500, 999) : rnd(10000, 99999)
        const b = rnd(Math.floor(a / 5), Math.floor(a * 0.8))
        const r = a - b
        return mc(
          `Resuelve en columna:`,
          miles(r),
          [r + 10, r - 10, r + 100, r + 1000].map(miles),
          'Si arriba hay menos, pide prestado a la cifra de al lado.',
          {
            visual: `<pre class="cuenta-columna">  ${String(a).padStart(6)}\n− ${String(b).padStart(6)}\n  ──────</pre>`,
            hablar: `¿Cuánto es ${a} menos ${b}?`,
          },
        )
      }),
    },
    {
      clave: 'mercado3',
      nombre: 'Problemas del mercado',
      gen: niveles((n) => () => {
        const p1 = rnd(n === 'N' ? 5 : 20, n === 'N' ? 30 : 150),
          p2 = rnd(n === 'N' ? 5 : 20, n === 'N' ? 30 : 150)
        const pago = Math.ceil((p1 + p2 + 1) / 50) * 50
        if (n === 'L') {
          const v = pago - p1 - p2
          return mc(
            `Compras queso por Bs ${p1} y fruta por Bs ${p2}. Pagas con Bs ${pago}. ¿Cuánto te devuelven?`,
            `Bs ${v}`,
            [v + 10, Math.max(1, v - 10), p1 + p2].map((x) => `Bs ${x}`),
            'Primero suma lo que compraste; después resta del billete.',
          )
        }
        return mc(
          `En la feria compras papa por Bs ${p1} y cebolla por Bs ${p2}. ¿Cuánto gastas en total?`,
          `Bs ${p1 + p2}`,
          [p1 + p2 + 10, Math.abs(p1 - p2) || 1, p1 + p2 - 1].map((x) => `Bs ${x}`),
          'Juntar lo que gastas es sumar.',
        )
      }),
    },
    {
      clave: 'castana',
      nombre: 'Reparte la castaña',
      gen: niveles((n) => () => {
        const d = n === 'N' ? rnd(2, 5) : rnd(3, 9)
        const q = n === 'N' ? rnd(4, 15) : n === 'P' ? rnd(10, 40) : rnd(20, 99)
        const t = d * q
        return mc(
          `Hay <b>${t}</b> castañas para repartir en partes iguales entre <b>${d}</b> bolsas. ¿Cuántas van en cada bolsa?`,
          q,
          [q + 1, Math.max(1, q - 1), q * 2, t - d].filter((x) => x > 0),
          `Piensa: ¿qué número por ${d} da ${t}?`,
        )
      }),
    },
    {
      clave: 'combinadas',
      nombre: '¿Qué va primero?',
      gen: niveles((n) => () => {
        const a = rnd(2, 9),
          b = rnd(2, 9),
          c = rnd(2, n === 'N' ? 5 : 9)
        const forma = pick(n === 'N' ? [0, 1] : [0, 1, 2])
        const [txt, r, mal] =
          forma === 0
            ? [`${a} + ${b} × ${c}`, a + b * c, (a + b) * c]
            : forma === 1
              ? [`${a * c} ÷ ${c} + ${b}`, a + b, (a * c) / (c + b)]
              : [`(${a} + ${b}) × ${c}`, (a + b) * c, a + b * c]
        return mc(
          `¿Cuánto es <b>${txt}</b>?`,
          r,
          [Number.isInteger(mal) ? mal : r + 2, r + 1, Math.max(1, r - 1)],
          'Primero lo de los paréntesis; después × y ÷; al final + y −.',
        )
      }),
    },
  ],
  'mat-3-g-f0': [
    {
      clave: 'angulos',
      nombre: 'Ángulos del reloj',
      gen: igual(() => {
        const [h, ok] = pick(ANGULOS)
        return mc(
          `🕐 A las <b>${h}</b>, ¿qué ángulo forman las agujas del reloj?`,
          ok,
          ['Recto (como una esquina)', 'Agudo (más cerrado)', 'Obtuso (más abierto)'],
          'A las 3 forman una esquina: es recto. Menos abierto, agudo; más abierto, obtuso.',
          { largas: true },
        )
      }),
    },
    {
      clave: 'circulo',
      nombre: '¿Círculo o circunferencia?',
      gen: igual(() => {
        const [q, ok] = pick(CIRCULO)
        return mc(
          `<b>${q}</b>: ¿es círculo o circunferencia?`,
          ok,
          ['Círculo', 'Circunferencia'],
          'El círculo está lleno; la circunferencia es sólo el borde.',
        )
      }),
    },
  ],
  'mat-3-g-f1': [
    {
      clave: 'arroba',
      nombre: 'La arroba y el kilo',
      gen: igual(() => {
        const [q, ok, malas] = pick(MEDIDAS_FERIA)
        return mc(q, ok, malas, 'Una arroba son 25 libras, más o menos 11 kilos y medio.', {
          largas: true,
        })
      }),
    },
  ],
}

export const VARIANTES_CARTILLA = [
  CARTILLA_CYL_1,
  CARTILLA_MAT_1,
  CARTILLA_CYL_2,
  CARTILLA_MAT_2,
  CARTILLA_CYL_3,
  CARTILLA_MAT_3,
].reduce((acc, bloque) => {
  for (const [id, lista] of Object.entries(bloque)) acc[id] = [...(acc[id] ?? []), ...lista]
  return acc
}, {})
