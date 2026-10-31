// Más juegos de Lenguaje de 1.° a 6.° (dueño, 31-10-2026: «20 juegos por área
// y curso»). Sólo para los TRES aprendizajes que se juegan en el celular:
// comprensión oral (co), comprensión lectora (cl) y ortografía/gramática (go).
// Expresión oral, producción de textos y fluidez siguen «en casa» (Art. 52):
// se hacen hablando, escribiendo y leyendo en voz alta con la familia.
//
// Cada curso suma 6 juegos de co, 6 de cl y 5 de go a los 3 de siempre = 20.
// Los de co y cl salen de los relatos de relatosFamilia.js; los de go, de los
// bancos de abajo. Mismo formato de ejercicio que generadores.js.
import { mezclar, pick } from './generadores.js'
import { bandaDe, escalonesDe, relatosDe } from './relatosFamilia.js'
import { ordena } from './variantesMat.js'

const niveles = (f) => ({ N: f('N'), P: f('P'), L: f('L') })
const deBanco = (banco, g, n) => escalonesDe(g, n).flatMap((k) => banco[k])
const sinHtml = (s) => s.replace(/<[^>]+>/g, '')
const hueco = (s) => s.replace('___', '<b>_____</b>')

/** [pregunta, buena, ...malas] → ejercicio de opciones. */
const preg = ([p, ok, ...malas]) => ({ pregunta: p, correcta: ok, ops: mezclar([ok, ...malas]) })

// ── comprensión oral: el relato se escucha (🔊), no se lee ───────────────────
function juegosOrales(g) {
  const oral = (r, q, pista) => ({ tipo: 'oral', texto: r.t, ...preg(q), pista, hablar: q[0] })
  const chica = bandaDe(g) === 0
  return [
    {
      clave: 'co-ordena',
      nombre: 'Escucha y ordena',
      gen: niveles((n) => () => {
        const r = pick(relatosDe(g, n))
        return {
          ...ordena({
            pregunta: 'Escucha el relato y toca lo que pasó, en orden.',
            buenos: r.orden,
            pista: '¿Qué pasó primero? ¿Y después? Escúchalo otra vez.',
          }),
          relato: true,
          texto: r.t,
        }
      }),
    },
    {
      clave: 'co-datos',
      nombre: 'Detective del relato',
      gen: niveles((n) => () => {
        const r = pick(relatosDe(g, n))
        return oral(r, pick(r.lit), 'La respuesta se dice en el relato: escucha con atención.')
      }),
    },
    {
      clave: 'co-porque',
      nombre: '¿Por qué pasó?',
      gen: niveles((n) => () => {
        const r = pick(relatosDe(g, n))
        return oral(r, r.inf, 'Piensa en lo que pasó antes y en lo que quería el personaje.')
      }),
    },
    {
      clave: 'co-siente',
      nombre: chica ? '¿Cómo se siente?' : 'Sentimientos y valores',
      gen: niveles((n) => () => {
        const r = pick(relatosDe(g, n))
        return oral(r, r.siente, '¿Qué te dice lo que hizo o lo que le pasó?')
      }),
    },
    {
      clave: 'co-dijo',
      nombre: '¿Lo dijo o no?',
      gen: niveles((n) => () => {
        const r = pick(relatosDe(g, n))
        const k = Math.random() < 0.5 ? 0 : 1
        return {
          tipo: 'oral',
          texto: r.t,
          pregunta: `¿El relato dijo esto? «${r.vf[k]}»`,
          correcta: k === 0 ? 'Sí, eso dijo' : 'No, dijo otra cosa',
          ops: ['Sí, eso dijo', 'No, dijo otra cosa'],
          pista: 'Escucha otra vez y compara con lo que dice la frase.',
          hablar: `¿El relato dijo esto? ${r.vf[k]}`,
        }
      }),
    },
    {
      clave: 'co-idea',
      nombre: chica ? 'El mejor título' : 'La idea principal',
      gen: niveles((n) => () => {
        const r = pick(relatosDe(g, n))
        const p = chica ? '¿Qué título le queda mejor?' : '¿Cuál es la idea principal?'
        return oral(r, [p, ...r.idea], '¿De qué se trata TODO el relato, no solo una parte?')
      }),
    },
  ]
}

// ── comprensión lectora: el texto se lee ─────────────────────────────────────
function juegosLectura(g) {
  const lee = (r, q, pista) => ({ tipo: 'lectura', texto: r.t, ...preg(q), pista, hablar: q[0] })
  return [
    {
      clave: 'cl-ordena',
      nombre: 'Ordena el cuento',
      gen: niveles((n) => () => {
        const r = pick(relatosDe(g, n))
        return ordena({
          pregunta: 'Lee las oraciones y tócalas en el orden en que pasaron.',
          buenos: r.orden,
          pista: 'Busca palabras que ayudan: primero, luego, después, al final.',
        })
      }),
    },
    {
      clave: 'cl-busca',
      nombre: 'Busca en el texto',
      gen: niveles((n) => () => {
        const r = pick(relatosDe(g, n))
        return lee(r, pick(r.lit), 'La respuesta está escrita en el texto: búscala con el dedo.')
      }),
    },
    {
      clave: 'cl-entre',
      nombre: 'Lee entre líneas',
      gen: niveles((n) => () => {
        const r = pick(relatosDe(g, n))
        return lee(r, r.inf, 'No está escrito tal cual: junta las pistas del texto.')
      }),
    },
    {
      clave: 'cl-palabra',
      nombre: '¿Qué quiere decir?',
      gen: niveles((n) => () => {
        const r = pick(relatosDe(g, n))
        const [w, ...resto] = r.pal
        return lee(
          r,
          [`En el texto, ¿qué quiere decir «${w}»?`, ...resto],
          'Lee la oración donde está la palabra: lo de alrededor te ayuda.',
        )
      }),
    },
    {
      clave: 'cl-falta',
      nombre: 'La palabra que falta',
      gen: niveles((n) => () => {
        const r = pick(relatosDe(g, n))
        const [f, ok, ...malas] = r.hueco
        return {
          pregunta: `Completa: ${hueco(f)}`,
          correcta: ok,
          ops: mezclar([ok, ...malas]),
          pista: 'Lee la oración con cada palabra: ¿cuál tiene sentido?',
          hablar: f.replace('___', '…'),
        }
      }),
    },
    {
      clave: 'cl-vf',
      nombre: '¿Verdadero o falso?',
      gen: niveles((n) => () => {
        const r = pick(relatosDe(g, n))
        const k = Math.random() < 0.5 ? 0 : 1
        return {
          tipo: 'lectura',
          texto: r.t,
          pregunta: `«${r.vf[k]}» ¿Es verdadero o falso?`,
          correcta: k === 0 ? 'Verdadero' : 'Falso',
          ops: ['Verdadero', 'Falso'],
          pista: 'Busca en el texto la parte que habla de eso y compara.',
          hablar: `${r.vf[k]} ¿Es verdadero o falso?`,
        }
      }),
    },
  ]
}

// ── ortografía y gramática ───────────────────────────────────────────────────
const cap = (s) => s[0].toUpperCase() + s.slice(1)
const unicos = (xs) => [...new Set(xs)]

/** Opciones de «¿cuál está bien escrita?»: la buena y errores reales. */
function malEscritas(s, nivel) {
  const palabras = s.slice(0, -1).split(' ')
  const minInicial = s[0].toLowerCase() + s.slice(1)
  const sinPunto = s.slice(0, -1)
  const nombreMin = palabras.map((w, i) => (i ? w.toLowerCase() : w)).join(' ') + '.'
  const mayDeMas =
    palabras.map((w, i) => (i === 1 && w[0] === w[0].toLowerCase() ? cap(w) : w)).join(' ') + '.'
  const malas =
    nivel === 'N'
      ? [minInicial, sinPunto]
      : nivel === 'P'
        ? [minInicial, sinPunto, mayDeMas]
        : [nombreMin, minInicial, sinPunto]
  return unicos(malas).filter((x) => x !== s)
}

const FRASES12 = {
  N: [
    'Ana come pan.',
    'Mamá compra papas.',
    'El gato duerme.',
    'Mi perro ladra.',
    'Los niños cantan.',
    'Pedro bebe agua.',
    'Sara lee cuentos.',
    'Hoy llueve mucho.',
  ],
  P: [
    'Mi abuela hace api.',
    'La vaca come pasto.',
    'Mi hermano tiene sueño.',
    'El sol está caliente.',
    'Rosa pinta una flor.',
    'Los patos nadan juntos.',
    'Papá cocina una sopa.',
  ],
  L: [
    'Mi perro se llama Toto.',
    'Hoy viajamos a Sucre.',
    'Mi abuela vive en Oruro.',
    'El tren llega a Uyuni.',
    'Mi amiga se llama Wara.',
    'Vamos al lago Titicaca.',
    'Mi tío trabaja en Cobija.',
  ],
}

// p: pregunta, e: emoción, a: algo que contamos. Las preguntas llevan palabra
// de pregunta y las de contar no: sin eso, la entonación decide y es discutible.
const SIGNOS12 = {
  N: [
    ['cómo te llamas', 'p'],
    ['mi casa es azul', 'a'],
    ['dónde está mi gorro', 'p'],
    ['el gato duerme en la cama', 'a'],
    ['cuántos años tienes', 'p'],
    ['mi perro come carne', 'a'],
    ['con quién juegas', 'p'],
    ['ayer fuimos al mercado', 'a'],
  ],
  P: [
    ['qué rico está el api', 'e'],
    ['cuidado con el perro', 'e'],
    ['a qué hora sales', 'p'],
    ['qué frío hace', 'e'],
    ['la abuela teje una chompa', 'a'],
    ['feliz cumpleaños', 'e'],
    ['quién trajo la pelota', 'p'],
    ['mi tía vive en Tarija', 'a'],
  ],
  L: [
    ['ay, me caí', 'e'],
    ['por qué llora el bebé', 'p'],
    ['qué lindo día', 'e'],
    ['el bus llega a las ocho', 'a'],
    ['de quién es esta mochila', 'p'],
    ['bravo, ganamos', 'e'],
    ['me gusta el api con buñuelos', 'a'],
    ['cuál es tu color favorito', 'p'],
  ],
}
const conSignos = (f, t) => (t === 'p' ? `¿${cap(f)}?` : t === 'e' ? `¡${cap(f)}!` : `${cap(f)}.`)

const ARTICULOS = [
  ['gato', 'el'],
  ['casa', 'la'],
  ['perros', 'los'],
  ['flores', 'las'],
  ['mesa', 'la'],
  ['libro', 'el'],
  ['llamas', 'las'],
  ['niños', 'los'],
  ['luna', 'la'],
  ['sol', 'el'],
  ['vacas', 'las'],
  ['zapatos', 'los'],
]
const PLURALES = [
  ['flor', 'flores'],
  ['lápiz', 'lápices'],
  ['pez', 'peces'],
  ['casa', 'casas'],
  ['árbol', 'árboles'],
  ['pan', 'panes'],
  ['luz', 'luces'],
  ['tren', 'trenes'],
  ['niña', 'niñas'],
  ['ratón', 'ratones'],
  ['nariz', 'narices'],
  ['papá', 'papás'],
]
const VERBOS12 = [
  ['Los niños ___ en el patio.', 'juegan', 'juega'],
  ['Mi mamá ___ pan.', 'hace', 'hacen'],
  ['Las vacas ___ pasto.', 'comen', 'come'],
  ['El perro ___ fuerte.', 'ladra', 'ladran'],
  ['Tú ___ muy bien.', 'cantas', 'canta'],
  ['Nosotros ___ a la escuela.', 'vamos', 'va'],
  ['Ana y Luis ___ amigos.', 'son', 'es'],
  ['La flor ___ roja.', 'es', 'son'],
]

const ESCRITURA12 = {
  N: [
    ['🧀', 'queso', 'keso', 'qeso'],
    ['🎸', 'guitarra', 'gitarra', 'guitara'],
    ['🦟', 'mosquito', 'moskito', 'mosqito'],
    ['🦅', 'águila', 'ágila', 'águla'],
    ['🧸', 'juguete', 'jugete', 'juguette'],
    ['📦', 'paquete', 'pakete', 'paqete'],
    ['🐍', 'culebra', 'kulebra', 'qulebra'],
    ['🍰', 'queque', 'keke', 'qeqe'],
  ],
  P: [
    ['🐶', 'perro', 'pero', 'perrro'],
    ['🫏', 'burro', 'buro', 'burrro'],
    ['🥁', 'tambor', 'tanbor', 'tamvor'],
    ['🔔', 'campana', 'canpana', 'campanna'],
    ['👒', 'sombrero', 'sonbrero', 'sombrerro'],
    ['🐭', 'ratón', 'rratón', 'ratónn'],
    ['🌍', 'tierra', 'tiera', 'tierrra'],
    ['🐢', 'tortuga', 'tortuja', 'tortugga'],
  ],
  L: [
    ['🔑', 'llave', 'yave', 'llabe'],
    ['🌧️', 'lluvia', 'yuvia', 'llubia'],
    ['🥚', 'huevo', 'uevo', 'guevo'],
    ['🍦', 'helado', 'elado', 'jelado'],
    ['🐄', 'vaca', 'baca', 'vacca'],
    ['🐋', 'ballena', 'vallena', 'bayena'],
    ['🐜', 'hormiga', 'ormiga', 'jormiga'],
    ['🍾', 'botella', 'votella', 'boteya'],
  ],
}

function ortografia12(g) {
  return [
    {
      clave: 'go-bien',
      nombre: '¿Cuál está bien escrita?',
      gen: niveles((n) => () => {
        const s = pick(deBanco(FRASES12, g, n))
        return {
          pregunta: '¿Cuál está bien escrita?',
          correcta: s,
          ops: mezclar([s, ...malEscritas(s, n)]),
          largas: true,
          pista: 'Mayúscula al empezar y en los nombres; punto al terminar.',
          hablar: '¿Cuál está bien escrita?',
        }
      }),
    },
    {
      clave: 'go-signo',
      nombre: '¿Qué signo va?',
      gen: niveles((n) => () => {
        const [f, t] = pick(deBanco(SIGNOS12, g, n))
        return {
          pregunta: '¿Cómo se escribe? Piensa si pregunta, si se emociona o si cuenta algo.',
          contexto: `«${f}»`,
          correcta: conSignos(f, t),
          ops: mezclar(['p', 'e', 'a'].map((x) => conSignos(f, x))),
          largas: true,
          pista: 'Pregunta: ¿ ? Emoción o grito: ¡ ! Contar algo: punto.',
          hablar: f,
        }
      }),
    },
    {
      clave: 'go-arma',
      nombre: 'Arma la oración',
      gen: niveles((n) => () => {
        const s = pick(deBanco(FRASES12, g, n))
        return ordena({
          pregunta: 'Arma la oración: toca las palabras en orden.',
          buenos: s.split(' '),
          pista: 'La palabra con mayúscula va primero; la que tiene punto, al final.',
        })
      }),
    },
    {
      clave: 'go-uno',
      nombre: 'Uno o muchos',
      gen: {
        N: () => {
          const [w, art] = pick(ARTICULOS)
          return {
            pregunta: `¿Cuál va? <b>___ ${w}</b>`,
            correcta: art,
            ops: ['el', 'la', 'los', 'las'],
            pista: '¿Es uno o son muchos? ¿Es «el» o «la»?',
            hablar: `¿Cuál va con ${w}?`,
          }
        },
        P: () => {
          const [w, pl] = pick(PLURALES)
          const malas = unicos([w + 's', w + 'es', w]).filter((x) => x !== pl)
          return {
            pregunta: `Uno: <b>${w}</b>. Muchos: ¿cómo se escribe?`,
            correcta: pl,
            ops: mezclar([pl, ...malas.slice(0, 2)]),
            pista: 'Si termina en z, cambia a «ces»: luz → luces.',
            hablar: `Uno: ${w}. ¿Y muchos?`,
          }
        },
        L: () => {
          const [f, ok, mal] = pick(VERBOS12)
          return {
            pregunta: `Completa: ${hueco(f)}`,
            correcta: ok,
            ops: mezclar([ok, mal]),
            pista: '¿Quién lo hace? ¿Uno o varios?',
            hablar: f.replace('___', '…'),
          }
        },
      },
    },
    {
      clave: 'go-letras',
      nombre: 'Letras amigas',
      gen: niveles((n) => () => {
        const [emo, ok, ...malas] = pick(deBanco(ESCRITURA12, g, n))
        return {
          pregunta: `<span style="font-size:2.2em">${emo}</span> ¿Cómo se escribe?`,
          correcta: ok,
          ops: mezclar([ok, ...malas]),
          pista: 'Dila despacio y fíjate en cada sonido.',
          hablar: `¿Cómo se escribe ${ok}?`,
        }
      }),
    },
  ]
}

// ── acentos: sílabas sin tilde + cuál suena fuerte; la tilde sale de la regla ─
const TILDE = { a: 'á', e: 'é', i: 'í', o: 'ó', u: 'ú' }
function tildar(sil) {
  let k = -1
  for (let i = 0; i < sil.length; i++) if ('aeo'.includes(sil[i])) k = i
  if (k < 0) for (let i = 0; i < sil.length; i++) if ('iu'.includes(sil[i])) k = i
  return sil.slice(0, k) + TILDE[sil[k]] + sil.slice(k + 1)
}
const CLASES = ['Aguda', 'Grave', 'Esdrújula', 'Sobresdrújula']
const claseDe = (sils, t) => CLASES[Math.min(3, sils.length - 1 - t)]
function llevaTilde(sils, t) {
  const c = claseDe(sils, t)
  const finVNS = /[aeiouns]$/.test(sils.at(-1))
  return c === 'Aguda' ? finVNS : c === 'Grave' ? !finVNS : true
}
const escribir = (sils, conTildeEn) =>
  sils.map((s, i) => (i === conTildeEn ? tildar(s) : s)).join('')
const bienEscrita = (sils, t) => escribir(sils, llevaTilde(sils, t) ? t : -1)
/** La buena, la del error contrario (sin tilde o con tilde de más) y una tilde en otra sílaba. */
function formasTilde(sils, t) {
  const otra = t > 0 ? t - 1 : t + 1
  return unicos([
    bienEscrita(sils, t),
    escribir(sils, llevaTilde(sils, t) ? -1 : t),
    escribir(sils, otra),
  ])
}

const PAL34 = [
  ['ca', 'mion', 1],
  ['ar', 'bol', 0],
  ['la', 'piz', 0],
  ['re', 'loj', 1],
  ['me', 'sa', 0],
  ['pa', 'ja', 'ro', 0],
  ['can', 'cion', 1],
  ['mu', 'si', 'ca', 0],
  ['pa', 'pa', 1],
  ['so', 'fa', 1],
  ['fa', 'cil', 0],
  ['nu', 'me', 'ro', 0],
  ['ra', 'ton', 1],
  ['a', 'zu', 'car', 1],
  ['te', 'le', 'fo', 'no', 1],
  ['ven', 'ta', 'na', 1],
  ['co', 'ra', 'zon', 2],
  ['ma', 'ri', 'po', 'sa', 2],
  ['to', 'ma', 'te', 1],
  ['ja', 'ba', 'li', 2],
  ['lam', 'pa', 'ra', 0],
  ['pan', 'ta', 'lon', 2],
  ['ces', 'ped', 0],
  ['ca', 'fe', 1],
  ['pe', 'lo', 'ta', 1],
  ['ca', 'ra', 'col', 2],
  ['re', 'lam', 'pa', 'go', 1],
]
const PAL56 = [
  ['ma', 'te', 'ma', 'ti', 'ca', 2],
  ['e', 'lec', 'tri', 'ci', 'dad', 4],
  ['di', 'fi', 'cil', 1],
  ['bru', 'ju', 'la', 0],
  ['mur', 'cie', 'la', 'go', 1],
  ['com', 'pas', 1],
  ['ja', 'mas', 1],
  ['e', 'xa', 'men', 1],
  ['e', 'xa', 'me', 'nes', 1],
  ['ca', 'rac', 'ter', 1],
  ['an', 'gel', 0],
  ['la', 'pi', 'ces', 0],
  ['co', 'ra', 'zo', 'nes', 2],
  ['pe', 'rio', 'di', 'co', 1],
  ['tam', 'bien', 1],
  ['de', 'bil', 0],
  ['ar', 'bo', 'les', 0],
  ['re', 'pu', 'bli', 'ca', 1],
  ['ca', 'mi', 'nar', 2],
  ['li', 'bre', 'ta', 1],
  ['cri', 'sis', 0],
  ['ma', 'ni', 'qui', 2],
]
const SOBRE = [
  ['com', 'pra', 'me', 'lo', 0],
  ['de', 'vuel', 've', 'me', 'lo', 1],
  ['en', 'tre', 'ga', 'se', 'lo', 1],
  ['di', 'ga', 'se', 'lo', 0],
  ['ex', 'pli', 'ca', 'me', 'lo', 1],
  ['cuen', 'ta', 'se', 'lo', 0],
  ['es', 'cri', 'be', 'se', 'lo', 1],
]
const partes = (p) => [p.slice(0, -1), p.at(-1)]

function silabaFuerte() {
  const [sils, t] = partes(pick(PAL34))
  const conT = llevaTilde(sils, t) ? t : -1
  const vistas = sils.map((s, i) => (i === conT ? tildar(s) : s))
  return {
    pregunta: `En <b>${vistas.join('')}</b>, ¿qué sílaba suena más fuerte?`,
    correcta: vistas[t],
    ops: vistas,
    pista: 'Dila como llamando a alguien de lejos: la sílaba que estiras es la fuerte.',
    hablar: `${vistas.join('')}. ¿Qué sílaba suena más fuerte?`,
  }
}
function clasifica(banco, cuatro) {
  const [sils, t] = partes(pick(banco))
  const w = bienEscrita(sils, t)
  return {
    pregunta: `<b>${w}</b> es una palabra…`,
    correcta: claseDe(sils, t),
    ops: cuatro ? CLASES : CLASES.slice(0, 3),
    pista:
      'Cuenta desde el final: fuerte la última = aguda; la penúltima = grave; la antepenúltima = esdrújula.',
    hablar: `${w}. ¿Aguda, grave o esdrújula?`,
  }
}
function tilde(banco) {
  const [sils, t] = partes(pick(banco))
  const w = bienEscrita(sils, t)
  return {
    pregunta: '¿Cuál está bien escrita?',
    contexto: `Se dice: «${sils.join('-')}», fuerte en «${sils[t]}».`,
    correcta: w,
    ops: mezclar(formasTilde(sils, t)),
    pista: 'Aguda lleva tilde si termina en vocal, n o s. Grave, si NO. Esdrújula, siempre.',
    hablar: '¿Cuál está bien escrita?',
  }
}

const CONECTORES34 = {
  N: [
    ['Quería salir a jugar, ___ estaba lloviendo.', 'pero', 'porque', 'entonces'],
    ['Me abrigué ___ hacía mucho frío.', 'porque', 'pero', 'entonces'],
    ['Compré pan ___ leche.', 'y', 'porque', 'pero'],
    ['No fui a la fiesta ___ estaba enfermo.', 'porque', 'y', 'entonces'],
    ['Juego fútbol ___ básquet.', 'y', 'porque', 'entonces'],
    ['Llegaste tarde ___ el bus se demoró.', 'porque', 'pero', 'y'],
    ['Corrí rápido, ___ no alcancé el bus.', 'pero', 'porque', 'entonces'],
  ],
  P: [
    ['Terminé la tarea, ___ salí a jugar.', 'luego', 'porque', 'pero'],
    ['Tenía sed, ___ tomé agua.', 'entonces', 'pero', 'porque'],
    ['Estudié mucho; ___ saqué buena nota.', 'por eso', 'pero', 'porque'],
    ['El río estaba crecido; ___ no pudimos cruzar.', 'por eso', 'pero', 'porque'],
    ['Primero lavamos las papas; ___ las pelamos.', 'después', 'porque', 'pero'],
    ['Se acabó el pan, ___ fui a la tienda.', 'entonces', 'pero', 'porque'],
    ['Hizo frío toda la noche; ___ el agua se congeló.', 'por eso', 'pero', 'aunque'],
  ],
  L: [
    ['Seguimos jugando ___ llovía.', 'aunque', 'porque', 'entonces'],
    ['Mamá cocinaba ___ yo ponía la mesa.', 'mientras', 'aunque', 'porque'],
    ['Saldremos al recreo ___ suene el timbre.', 'cuando', 'aunque', 'pero'],
    ['Fue a la escuela ___ tenía tos.', 'aunque', 'entonces', 'por eso'],
    ['Leí un cuento ___ esperaba el bus.', 'mientras', 'pero', 'aunque'],
    ['Me puse feliz ___ vi a mi abuela.', 'cuando', 'aunque', 'pero'],
    ['No me compraron helado ___ me porté bien.', 'aunque', 'porque', 'cuando'],
  ],
}
const LETRAS34 = {
  N: [
    ['🐄', 'vaca', 'baca'],
    ['👢', 'bota', 'vota'],
    ['🌳', 'árbol', 'árvol'],
    ['☁️', 'nube', 'nuve'],
    ['🕯️', 'vela', 'bela'],
    ['🍇', 'uva', 'uba'],
    ['🐺', 'lobo', 'lovo'],
    ['🌋', 'volcán', 'bolcán'],
    ['👶', 'bebé', 'vebé'],
    ['🚲', 'bicicleta', 'vicicleta'],
  ],
  P: [
    ['👞', 'zapato', 'sapato', 'capato'],
    ['🍒', 'cereza', 'sereza', 'zeresa'],
    ['🦊', 'zorro', 'sorro', 'corro'],
    ['🐟', 'pez', 'pes', 'pec'],
    ['🍳', 'cocina', 'cosina', 'cozina'],
    ['✏️', 'lápiz', 'lápis', 'lápic'],
    ['🧅', 'cebolla', 'sebolla', 'zebolla'],
    ['🪑', 'silla', 'cilla', 'zilla'],
    ['🧦', 'calcetín', 'calsetín', 'calzetín'],
  ],
  L: [
    ['🦒', 'jirafa', 'girafa'],
    ['👥', 'gente', 'jente'],
    ['👁️', 'ojo', 'ogo'],
    ['✂️', 'tijera', 'tigera'],
    ['🌻', 'girasol', 'jirasol'],
    ['🧃', 'jugo', 'gugo'],
    ['🍮', 'gelatina', 'jelatina'],
    ['🐆', 'jaguar', 'gaguar'],
  ],
}
const CONCORD34 = {
  N: [
    ['Las niñas ___ la ronda.', 'bailan', 'baila'],
    ['Yo ___ mi cuarto.', 'ordeno', 'ordena', 'ordenamos'],
    ['Mis amigos ___ al fútbol.', 'juegan', 'juega', 'jugamos'],
    ['Tú y yo ___ primos.', 'somos', 'son', 'es'],
    ['La maestra ___ un cuento.', 'lee', 'leen'],
    ['Ustedes ___ temprano.', 'llegaron', 'llegó', 'llegamos'],
    ['Mi hermano y yo ___ la mesa.', 'ponemos', 'pone', 'ponen'],
  ],
  P: [
    ['Las flores son ___.', 'rojas', 'rojo', 'roja'],
    ['Tengo un perro ___.', 'pequeño', 'pequeña', 'pequeños'],
    ['Vimos unas casas ___.', 'altas', 'alta', 'altos'],
    ['El agua está ___.', 'fría', 'frío', 'fríos'],
    ['Los cuadernos son ___.', 'nuevos', 'nueva', 'nuevo'],
    ['Mis zapatos están ___.', 'sucios', 'sucias', 'sucio'],
    ['La sopa está muy ___.', 'rica', 'rico', 'ricas'],
  ],
  L: [
    ['Ayer ___ al mercado.', 'fui', 'voy', 'iré'],
    ['Mañana ___ a mi abuela.', 'visitaré', 'visité', 'visito'],
    ['Ahora ___ la tarea.', 'hago', 'hice', 'haré'],
    ['El año pasado ___ en Potosí.', 'vivíamos', 'viviremos', 'vivirán'],
    ['La semana que viene ___ las vacaciones.', 'empiezan', 'empezaron', 'empezaban'],
    ['Anoche ___ mucho.', 'llovió', 'lloverá', 'llueve'],
    ['El próximo lunes ___ examen.', 'tendremos', 'tuvimos', 'teníamos'],
  ],
}
const ORDENA34 = {
  N: [
    'El cóndor vuela muy alto.',
    'Mi hermana toca la zampoña.',
    'Los estudiantes limpian el huerto.',
    'Mi abuela teje una chompa.',
    'Juan riega las plantas.',
    'La llama come pasto verde.',
    'El tren cruza el altiplano.',
  ],
  P: [
    'Los niños juegan fútbol en la cancha.',
    'Mi tía prepara las salteñas.',
    'El río Pilcomayo cruza el Chaco.',
    'Nosotros visitamos el lago Titicaca.',
    'Mi perro duerme bajo la mesa.',
    'La maestra nos leyó un cuento.',
    'Ana dibuja montañas con lápices de colores.',
  ],
  L: [
    'En vacaciones visitamos a mis abuelos.',
    'Mi hermano mayor estudia enfermería en la universidad.',
    'Los estudiantes del curso organizaron una feria científica.',
    'Ayer cayó una granizada muy fuerte.',
    'Mi mamá compra frutas en el mercado Rodríguez.',
    'El cóndor andino vuela sobre las montañas más altas.',
    'Durante el invierno, las noches del altiplano son muy frías.',
  ],
}

const completa = (banco, g, n, pista) => {
  const [f, ok, ...malas] = pick(deBanco(banco, g, n))
  return {
    pregunta: `Completa: ${hueco(f)}`,
    correcta: ok,
    ops: mezclar([ok, ...malas]),
    pista,
    hablar: f.replace('___', '…'),
  }
}
const conDibujo = (banco, g, n, pista) => {
  const [emo, ok, ...malas] = pick(deBanco(banco, g, n))
  return {
    pregunta: `<span style="font-size:2.2em">${emo}</span> ¿Cuál está bien escrita?`,
    correcta: ok,
    ops: mezclar([ok, ...malas]),
    pista,
    hablar: `¿Cómo se escribe ${ok}?`,
  }
}
const armar = (banco, g, n) =>
  ordena({
    pregunta: 'Arma la oración: toca las palabras en orden.',
    buenos: pick(deBanco(banco, g, n)).split(' '),
    pista: 'Busca primero quién hace la acción y qué hace. La mayúscula va al inicio.',
  })

function ortografia34(g) {
  return [
    {
      clave: 'go-conector',
      nombre: 'Une con el conector',
      gen: niveles(
        (n) => () =>
          completa(
            CONECTORES34,
            g,
            n,
            '«Porque» da la razón; «pero» y «aunque», algo contrario; «entonces», lo que sigue.',
          ),
      ),
    },
    {
      clave: 'go-letra',
      nombre: '¿Con qué letra?',
      gen: niveles(
        (n) => () =>
          conDibujo(LETRAS34, g, n, 'Si dudas, piensa en otra palabra de la misma familia.'),
      ),
    },
    {
      clave: 'go-acento',
      nombre: 'Acento y tilde',
      gen: { N: silabaFuerte, P: () => clasifica(PAL34, false), L: () => tilde(PAL34) },
    },
    {
      clave: 'go-concord',
      nombre: 'Concordancia',
      gen: niveles(
        (n) => () =>
          completa(
            CONCORD34,
            g,
            n,
            'Todo tiene que «ir junto»: uno con uno, muchos con muchos, ayer con pasado.',
          ),
      ),
    },
    {
      clave: 'go-arma',
      nombre: 'Arma la oración',
      gen: niveles((n) => () => armar(ORDENA34, g, n)),
    },
  ]
}

const DIACRIT = {
  N: [
    ['¿___ vienes a la fiesta?', 'Tú', 'Tu'],
    ['___ cuaderno está en la mesa.', 'Tu', 'Tú'],
    ['___ llegó temprano.', 'Él', 'El'],
    ['___ libro es nuevo.', 'El', 'Él'],
    ['Este regalo es para ___.', 'mí', 'mi'],
    ['___ casa queda lejos.', 'Mi', 'Mí'],
  ],
  P: [
    ['Quiero ___ jugo, por favor.', 'más', 'mas'],
    ['No ___ la respuesta.', 'sé', 'se'],
    ['Ella ___ peina sola.', 'se', 'sé'],
    ['Me gusta el ___ con limón.', 'té', 'te'],
    ['___ invito a mi casa.', 'Te', 'Té'],
    ['Dijo que ___ vendría.', 'sí', 'si'],
    ['___ llueve, no salimos.', 'Si', 'Sí'],
  ],
  L: [
    ['¿___ hora es?', 'Qué', 'Que'],
    ['Dijo ___ vendría mañana.', 'que', 'qué'],
    ['¿___ te llamas?', 'Cómo', 'Como'],
    ['Hazlo ___ te enseñé.', 'como', 'cómo'],
    ['¿___ es tu nombre?', 'Cuál', 'Cual'],
    ['¿___ llegaste?', 'Cuándo', 'Cuando'],
    ['Te llamo ___ llegue.', 'cuando', 'cuándo'],
  ],
}
const HOMOF = {
  N: [
    ['Mañana ___ examen.', 'hay', 'ahí', 'ay'],
    ['Deja la mochila ___.', 'ahí', 'hay', 'ay'],
    ['¡___, me pisaste!', 'Ay', 'Hay', 'Ahí'],
    ['Vamos ___ jugar.', 'a', 'ha'],
    ['Ella ___ terminado.', 'ha', 'a'],
    ['En el mar hay una gran ___.', 'ola', 'hola'],
    ['¡___! ¿Cómo estás?', 'Hola', 'Ola'],
  ],
  P: [
    ['Vamos ___ qué pasó.', 'a ver', 'haber'],
    ['Debe ___ más sillas.', 'haber', 'a ver'],
    ['El agua pasa por el ___.', 'tubo', 'tuvo'],
    ['Ayer ___ fiebre.', 'tuvo', 'tubo'],
    ['Ya está ___ la tarea.', 'hecha', 'echa'],
    ['Papá ___ sal a la sopa.', 'echa', 'hecha'],
    ['Los adultos van a ___ en las elecciones.', 'votar', 'botar'],
    ['No hay que ___ basura en la calle.', 'botar', 'votar'],
  ],
  L: [
    ['El cazador salió de ___.', 'caza', 'casa'],
    ['Vivimos en una ___ de adobe.', 'casa', 'caza'],
    ['Te lo dije una ___.', 'vez', 'ves'],
    ['¿___ el cerro desde aquí?', 'Ves', 'Vez'],
    ['El vaso se ___ al piso.', 'cayó', 'calló'],
    ['Cuando entró la maestra, todos se ___.', 'callaron', 'cayeron'],
    ['El ___ es un animal del bosque.', 'ciervo', 'siervo'],
  ],
}
const CLASESP = {
  N: [
    ['El <b>perro</b> ladra.', 'Sustantivo'],
    ['Mi casa es <b>grande</b>.', 'Adjetivo'],
    ['Los niños <b>corren</b>.', 'Verbo'],
    ['La <b>montaña</b> está nevada.', 'Sustantivo'],
    ['El agua está <b>fría</b>.', 'Adjetivo'],
    ['Ana <b>escribe</b> una carta.', 'Verbo'],
    ['Compré una <b>pelota</b>.', 'Sustantivo'],
    ['Tiene ojos <b>negros</b>.', 'Adjetivo'],
    ['Yo <b>canto</b> en el coro.', 'Verbo'],
  ],
  P: [
    ['La <b>alegría</b> llenó la casa.', 'Sustantivo'],
    ['Fue un día <b>tranquilo</b>.', 'Adjetivo'],
    ['Los cóndores <b>planean</b> sobre el valle.', 'Verbo'],
    ['Su <b>valentía</b> salvó al perro.', 'Sustantivo'],
    ['Escuchamos una música <b>alegre</b>.', 'Adjetivo'],
    ['Ellos <b>sembraron</b> quinua.', 'Verbo'],
    ['La <b>amistad</b> es valiosa.', 'Sustantivo'],
    ['La noche estaba <b>oscura</b>.', 'Adjetivo'],
  ],
  L: [
    ['Llegó <b>temprano</b> a clases.', 'Adverbio'],
    ['Habla muy <b>despacio</b>.', 'Adverbio'],
    ['Viajaremos <b>mañana</b>.', 'Adverbio'],
    ['Estudia <b>mucho</b> para el examen.', 'Adverbio'],
    ['La <b>libertad</b> es un derecho.', 'Sustantivo'],
    ['Fue un examen <b>difícil</b>.', 'Adjetivo'],
    ['Ellos <b>discutieron</b> el tema.', 'Verbo'],
    ['Su <b>esfuerzo</b> dio frutos.', 'Sustantivo'],
  ],
}
const CONECT56 = {
  N: [
    [
      'Primero leímos el texto; ___, respondimos las preguntas.',
      'luego',
      'sin embargo',
      'por ejemplo',
    ],
    [
      'En el valle hay muchas frutas; ___, durazno y uva.',
      'por ejemplo',
      'sin embargo',
      'por lo tanto',
    ],
    ['Estudió mucho; ___, aprobó el examen.', 'por lo tanto', 'sin embargo', 'por ejemplo'],
    ['Quería ir al cine; ___, no tenía dinero.', 'sin embargo', 'por lo tanto', 'además'],
    ['El agua es vital; ___, debemos cuidarla.', 'por eso', 'en cambio', 'por ejemplo'],
    ['Leí el libro; ___, vi la película.', 'además', 'sin embargo', 'por ejemplo'],
  ],
  P: [
    ['Mi hermano es tranquilo; yo, ___, soy inquieto.', 'en cambio', 'por lo tanto', 'además'],
    ['___, quiero agradecer a todos por venir.', 'Finalmente', 'Sin embargo', 'Por ejemplo'],
    ['No vino a clases ___ estaba enfermo.', 'ya que', 'sin embargo', 'además'],
    ['Llovió toda la noche; ___, el río creció.', 'en consecuencia', 'en cambio', 'por ejemplo'],
    ['Es muy inteligente; ___, a veces se distrae.', 'no obstante', 'por lo tanto', 'además'],
    ['La quinua es nutritiva; ___, es fácil de cocinar.', 'además', 'en cambio', 'sin embargo'],
  ],
  L: [
    ['___, el reciclaje nos ayuda a todos.', 'En conclusión', 'Por ejemplo', 'Sin embargo'],
    [
      'Algunos creen que el celular distrae; ___, otros piensan que ayuda a aprender.',
      'por otro lado',
      'por lo tanto',
      'en conclusión',
    ],
    ['___ el mal tiempo, el partido se jugó.', 'A pesar de', 'Gracias a', 'Por eso'],
    ['Se suspendió el paseo ___ la lluvia.', 'debido a', 'a pesar de', 'además de'],
    ['Ganamos ___ esfuerzo de todos.', 'gracias al', 'a pesar del', 'sin embargo'],
    ['Es caro; ___, vale la pena.', 'aun así', 'por lo tanto', 'por ejemplo'],
  ],
}

function ortografia56(g) {
  return [
    {
      clave: 'go-diacritica',
      nombre: 'La tilde que cambia',
      gen: niveles(
        (n) => () =>
          completa(
            DIACRIT,
            g,
            n,
            'Tú, él, mí, sé, té, sí, más llevan tilde cuando son otra palabra: «tú» es la persona; «tu», de quién es.',
          ),
      ),
    },
    {
      clave: 'go-homofono',
      nombre: 'Suena igual, se escribe distinto',
      gen: niveles(
        (n) => () => completa(HOMOF, g, n, 'Piensa qué quiere decir la oración, no cómo suena.'),
      ),
    },
    {
      clave: 'go-clase',
      nombre: 'Clases de palabras',
      gen: niveles((n) => () => {
        const [f, ok] = pick(deBanco(CLASESP, g, n))
        const conAdv = deBanco(CLASESP, g, n).some((x) => x[1] === 'Adverbio')
        return {
          pregunta: `${f} ¿Qué clase de palabra es la marcada?`,
          correcta: ok,
          ops: conAdv
            ? ['Sustantivo', 'Adjetivo', 'Verbo', 'Adverbio']
            : ['Sustantivo', 'Adjetivo', 'Verbo'],
          pista:
            'Sustantivo: nombra. Adjetivo: dice cómo es. Verbo: la acción. Adverbio: cómo, cuándo o cuánto.',
          hablar: `${sinHtml(f)} ¿Qué clase de palabra es?`,
        }
      }),
    },
    {
      clave: 'go-conector',
      nombre: 'Conectores',
      gen: niveles(
        (n) => () =>
          completa(
            CONECT56,
            g,
            n,
            '¿La idea siguiente suma, se opone, da un ejemplo o es una consecuencia?',
          ),
      ),
    },
    {
      clave: 'go-acento',
      nombre: 'Agudas, graves y esdrújulas',
      gen: {
        N: () => clasifica(PAL56, false),
        P: () => tilde(PAL56),
        L: () => clasifica([...PAL56, ...SOBRE], true),
      },
    },
  ]
}

const ORTO = [ortografia12, ortografia34, ortografia56]

export const VARIANTES_LENG = Object.fromEntries(
  [1, 2, 3, 4, 5, 6].flatMap((g) => [
    [`cyl-${g}-co-f0`, juegosOrales(g)],
    [`cyl-${g}-cl-f0`, juegosLectura(g)],
    [`cyl-${g}-go-f0`, ORTO[bandaDe(g)](g)],
  ]),
)

// Para las pruebas.
export const _ACENTOS = { tildar, bienEscrita, claseDe, PAL34, PAL56, SOBRE }
