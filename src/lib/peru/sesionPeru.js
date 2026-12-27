import { cicloDeGrado } from './cneb.js'
import { situacionPorId } from './contextoAndino.js'

/**
 * La sesión de aprendizaje peruana (Primaria, CNEB). Según las orientaciones del
 * Minedu no hay un formato único obligatorio: se piden los ELEMENTOS. Esta es la
 * plantilla de la prueba (plan «PDCFaster en Perú», 27-12-2026):
 *  1. Datos informativos · 2. Título · 3. Propósitos de aprendizaje (competencia
 *  y capacidades, desempeño precisado, criterios, evidencia, instrumento) ·
 *  4. Enfoque transversal · 5. Preparación · 6. Momentos (inicio, desarrollo,
 *  cierre) · 7. Reflexión del docente · 8. Anexo: lista de cotejo.
 *
 * Sin base de datos: la sesión vive en la pantalla y sale en Word. Guardarla en
 * la cuenta es un paso posterior que necesita su propia migración.
 */

export const REFLEXION_POR_DEFECTO = [
  '¿Qué lograron mis estudiantes en esta sesión?',
  '¿Qué dificultades tuvieron y cómo las atendí?',
  '¿Qué ajustaría para la próxima sesión?',
]

export function sesionVacia() {
  return {
    datos: {
      institucion: '',
      ugel: '',
      grado: '3.º',
      seccion: '',
      area: 'Matemática',
      docente: '',
      fecha: '',
      duracion: '90 minutos',
    },
    titulo: '',
    // Situación significativa: el reto del contexto (Puno, Cusco…). Opcional.
    contexto: { situacionId: '', situacion: '' },
    // Apoyo EIB: lengua ('quechua' | 'aymara' | '') y grupos de palabras.
    eib: { lengua: '', grupos: [] },
    propositos: [
      {
        competencia: '',
        capacidades: [],
        desempeno: '',
        criterios: [''],
        evidencia: '',
        instrumento: 'Lista de cotejo',
      },
    ],
    enfoque: {
      enfoque: 'Enfoque intercultural',
      valor: 'Respeto a la identidad cultural',
      actitud: '',
    },
    preparacion: { antes: '', materiales: '' },
    momentos: {
      inicio: { minutos: 15, actividades: '' },
      desarrollo: { minutos: 60, actividades: '' },
      cierre: { minutos: 15, actividades: '' },
    },
    reflexion: [...REFLEXION_POR_DEFECTO],
  }
}

const limpio = (t) => String(t ?? '').trim()

/** Criterios no vacíos de todos los propósitos: son las columnas de la lista de cotejo. */
export function criteriosDeLaSesion(s) {
  return (s?.propositos ?? []).flatMap((p) => (p.criterios ?? []).map(limpio).filter(Boolean))
}

export function minutosTotales(s) {
  const m = s?.momentos ?? {}
  return ['inicio', 'desarrollo', 'cierre'].reduce((t, k) => t + (Number(m[k]?.minutos) || 0), 0)
}

/**
 * Lo que falta para que la sesión sirva. Devuelve frases para el docente, no
 * códigos: la pantalla las muestra tal cual.
 */
export function faltantes(s) {
  const f = []
  if (!limpio(s?.titulo)) f.push('Escribe el título de la sesión.')
  const p = s?.propositos ?? []
  if (!p.length || !p.some((x) => limpio(x.competencia))) f.push('Elige al menos una competencia.')
  p.forEach((x, i) => {
    if (!limpio(x.competencia)) return
    const n = p.length > 1 ? ` (propósito ${i + 1})` : ''
    if (!limpio(x.desempeno)) f.push(`Escribe el desempeño precisado${n}.`)
    if (!(x.criterios ?? []).some((c) => limpio(c)))
      f.push(`Escribe al menos un criterio de evaluación${n}.`)
    if (!limpio(x.evidencia)) f.push(`Escribe la evidencia${n}.`)
  })
  for (const k of ['inicio', 'desarrollo', 'cierre']) {
    if (!limpio(s?.momentos?.[k]?.actividades)) f.push(`Escribe las actividades del ${k}.`)
  }
  return f
}

export function nombreArchivo(s) {
  const base = [
    'Sesion',
    limpio(s?.datos?.area),
    limpio(s?.datos?.grado).replace(/[^\d]/g, '') + 'grado',
    limpio(s?.titulo).slice(0, 40),
  ]
    .filter(Boolean)
    .join(' ')
  const sinTildes = base.normalize('NFD').replace(/[\u0300-\u036f]/g, '')
  return `${sinTildes.replace(/[^\w ]+/g, '').replace(/\s+/g, '_')}.docx`
}

/** «3.º grado · ciclo IV» para los datos informativos. */
export function gradoConCiclo(grado) {
  const c = cicloDeGrado(grado)
  return c ? `${grado} grado de Primaria (ciclo ${c})` : `${grado} grado de Primaria`
}

/**
 * Las tres sesiones de muestra del plan (Puno y Cusco). Las palabras en quechua
 * y aymara son de apoyo y deben revisarse con un hablante nativo antes de
 * mostrarse a docentes. El desempeño de la sesión 3 está precisado desde el
 * estándar del ciclo III y debe ajustarse al texto oficial de 2.º grado.
 */
export const EJEMPLOS = [
  {
    id: 'feria-puno',
    etiqueta: '3.º grado · Matemática · Puno (zona aymara)',
    sesion: {
      datos: {
        institucion: '',
        ugel: 'UGEL Puno',
        grado: '3.º',
        seccion: '',
        area: 'Matemática',
        docente: '',
        fecha: '',
        duracion: '90 minutos',
      },
      titulo: 'Contamos lo que vendemos en la feria',
      contexto: { situacionId: 'feria-semanal', situacion: '' },
      eib: { lengua: 'aymara', grupos: ['saludos', 'numeros'] },
      propositos: [
        {
          competencia: 'datos',
          capacidades: [
            'Representa datos con gráficos y medidas estadísticas o probabilísticas',
            'Usa estrategias y procedimientos para recopilar y procesar datos',
          ],
          desempeno:
            'Representa en un pictograma (un símbolo = 2 unidades) y en barras con escala de 2 en 2 los productos que venden las familias en la feria.',
          criterios: [
            'Registra los datos en una tabla de conteo',
            'Usa bien la equivalencia del pictograma (1 símbolo = 2)',
            'Dibuja barras con escala de 2 en 2',
            'Dice qué producto se vende más y cuál menos',
          ],
          evidencia: 'Tabla, pictograma y gráfico de barras en papelote',
          instrumento: 'Lista de cotejo',
        },
      ],
      enfoque: {
        enfoque: 'Enfoque intercultural',
        valor: 'Respeto a la identidad cultural',
        actitud: 'Los estudiantes valoran lo que saben y producen sus familias.',
      },
      preparacion: {
        antes: 'Pedir el día anterior que pregunten en casa qué llevan a vender a la feria.',
        materiales:
          'Papelotes, plumones, fichas con dibujos de papa, chuño, quinua, habas y queso.',
      },
      momentos: {
        inicio: {
          minutos: 15,
          actividades:
            'Saludo en aymara (Kamisaki) y conversación sobre la feria del pueblo.\nPregunta retadora: ¿qué producto llevan más familias de nuestra aula?\nSe comunica el propósito y los criterios.',
        },
        desarrollo: {
          minutos: 60,
          actividades:
            'En grupos, juntan las respuestas traídas de casa y hacen una tabla de conteo.\nAcuerdan que cada dibujo vale 2 familias y arman el pictograma.\nPasan los datos a barras en una cuadrícula con escala de 2 en 2.\nEl docente acompaña con preguntas: ¿cómo dibujamos 7 si cada símbolo vale 2?\nCada grupo presenta y compara sus gráficos.',
        },
        cierre: {
          minutos: 15,
          actividades:
            'Responden qué producto se vende más y cuál menos, y qué podría decidir la escuela con esos datos.\nMetacognición: ¿qué fue lo más difícil del gráfico?',
        },
      },
      reflexion: [...REFLEXION_POR_DEFECTO],
    },
  },
  {
    id: 'tejidos-cusco',
    etiqueta: '5.º grado · Matemática · Cusco (zona quechua)',
    sesion: {
      datos: {
        institucion: '',
        ugel: 'UGEL Urubamba',
        grado: '5.º',
        seccion: '',
        area: 'Matemática',
        docente: '',
        fecha: '',
        duracion: '90 minutos',
      },
      titulo: 'Los patrones de los tejidos de Chinchero',
      contexto: { situacionId: 'tejidos-chinchero', situacion: '' },
      eib: { lengua: 'quechua', grupos: ['saludos', 'consignas', 'numeros'] },
      propositos: [
        {
          competencia: 'regularidad',
          capacidades: [
            'Traduce datos y condiciones a expresiones algebraicas y gráficas',
            'Argumenta afirmaciones sobre relaciones de cambio y equivalencia',
          ],
          desempeno:
            'Reconoce el patrón de traslación de un diseño (pallay) de tejido, lo continúa en cuadrícula y expresa la regla del patrón numérico que forman las figuras.',
          criterios: [
            'Identifica la figura que se repite y cómo se traslada',
            'Continúa el patrón 3 veces',
            'Completa una tabla con el número de figuras',
            'Escribe la regla con sus palabras o con letras y la comprueba',
          ],
          evidencia: 'Franja dibujada en cuadrícula y tabla con la regla escrita',
          instrumento: 'Lista de cotejo',
        },
      ],
      enfoque: {
        enfoque: 'Enfoque intercultural',
        valor: 'Diálogo intercultural',
        actitud: 'Los estudiantes reconocen la matemática presente en el arte textil andino.',
      },
      preparacion: {
        antes: 'Conseguir fotos o un tejido real de Chinchero.',
        materiales: 'Hojas cuadriculadas y colores.',
      },
      momentos: {
        inicio: {
          minutos: 15,
          actividades:
            'Se muestra un tejido y se pregunta qué figuras se repiten.\nPalabras de apoyo en quechua: awana (telar) y pallay (diseño tejido).\nSe comunica el propósito y los criterios.',
        },
        desarrollo: {
          minutos: 60,
          actividades:
            'En pares, marcan la figura que se repite y describen cómo se mueve (traslación).\nCopian 3 repeticiones en cuadrícula y continúan otras 3.\nCuentan cuántos rombos hay en 1, 2, 3 y 4 repeticiones y llenan una tabla.\nBuscan la regla: ¿cuántos rombos habrá en 10 repeticiones? ¿Cómo lo saben sin dibujar?\nComparten reglas y comprueban con la tabla.',
        },
        cierre: {
          minutos: 15,
          actividades:
            'Cada par explica su regla.\nSe reflexiona sobre cómo las tejedoras usan patrones sin escribir números.',
        },
      },
      reflexion: [...REFLEXION_POR_DEFECTO],
    },
  },
  {
    id: 'invitacion-puno',
    etiqueta: '2.º grado · Comunicación · Puno',
    sesion: {
      datos: {
        institucion: '',
        ugel: 'UGEL Puno',
        grado: '2.º',
        seccion: '',
        area: 'Comunicación',
        docente: '',
        fecha: '',
        duracion: '90 minutos',
      },
      titulo: 'Escribimos una invitación para la feria de la papa nativa',
      contexto: { situacionId: '', situacion: '' },
      eib: { lengua: 'aymara', grupos: ['saludos', 'consignas'] },
      propositos: [
        {
          competencia: 'escribe',
          capacidades: [
            'Adecúa el texto a la situación comunicativa',
            'Organiza y desarrolla las ideas de forma coherente y cohesionada',
            'Utiliza convenciones del lenguaje escrito de forma pertinente',
          ],
          desempeno:
            'Escribe una invitación breve para sus familias, diciendo qué, cuándo, dónde y quién invita, con mayúscula al inicio y punto final.',
          criterios: [
            'Escribe para quién es la invitación',
            'Incluye qué, cuándo y dónde',
            'Ordena sus ideas',
            'Usa mayúscula al inicio y punto final',
          ],
          evidencia: 'Invitación escrita a mano',
          instrumento: 'Lista de cotejo',
        },
      ],
      enfoque: {
        enfoque: 'Enfoque orientación al bien común',
        valor: 'Solidaridad',
        actitud: 'Los estudiantes participan en una actividad que reúne a la comunidad.',
      },
      preparacion: {
        antes: 'Traer dos invitaciones reales (de una fiesta o reunión) como modelo.',
        materiales: 'Tarjetas de cartulina y lápices.',
      },
      momentos: {
        inicio: {
          minutos: 15,
          actividades:
            'Se lee una invitación modelo y se pregunta para qué sirve y qué datos tiene.\nSe comunica el propósito y los criterios.',
        },
        desarrollo: {
          minutos: 60,
          actividades:
            'Entre todos, completan un cuadro: ¿qué?, ¿cuándo?, ¿dónde?, ¿quién invita?\nCada niño planifica su invitación con dibujos o palabras clave.\nEscribe un primer borrador.\nRevisa con un compañero usando los criterios.\nPasa la versión final a la tarjeta y la decora.',
        },
        cierre: {
          minutos: 15,
          actividades:
            'Algunos leen su invitación en voz alta.\nMetacognición: ¿qué revisé y corregí en mi borrador?',
        },
      },
      reflexion: [...REFLEXION_POR_DEFECTO],
    },
  },
]

/** Copia profunda de un ejemplo, para que editarlo no toque el original. */
export function cargarEjemplo(id) {
  const e = EJEMPLOS.find((x) => x.id === id)
  if (!e) return null
  const s = { ...sesionVacia(), ...structuredClone(e.sesion) }
  const sit = situacionPorId(s.contexto.situacionId)
  if (sit && !s.contexto.situacion) s.contexto.situacion = sit.situacion
  return s
}
