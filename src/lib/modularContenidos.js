/**
 * Redacción de contenidos semanales al estilo del PDC MODULAR MULTIGRADO.
 * Módulo PURO (sin supabase) para poder testearlo con vitest.
 */

// ── Contenidos semanales al estilo modular ───────────────────────────────────
// El formato real redacta cada semana como una TRÍADA de enunciados en
// INFINITIVO que replica las dimensiones (actitudinal → Valorar…, conceptual →
// Reconocer…, procedimental → Ejecutar…). Los criterios del catálogo vienen en
// 3ª persona («Valora…»): este diccionario los pasa a infinitivo.
const INFINITIVOS = {
  valora: 'Valorar', reconoce: 'Reconocer', identifica: 'Identificar',
  comprende: 'Comprender', conoce: 'Conocer', ejecuta: 'Ejecutar',
  realiza: 'Realizar', interpreta: 'Interpretar', representa: 'Representar',
  crea: 'Crear', desarrolla: 'Desarrollar', fomenta: 'Fomentar',
  respeta: 'Respetar', promueve: 'Promover', asume: 'Asumir',
  aplica: 'Aplicar', analiza: 'Analizar', elabora: 'Elaborar',
  produce: 'Producir', clasifica: 'Clasificar', diferencia: 'Diferenciar',
  distingue: 'Distinguir', describe: 'Describir', explica: 'Explicar',
  resuelve: 'Resolver', calcula: 'Calcular', construye: 'Construir',
  demuestra: 'Demostrar', participa: 'Participar', practica: 'Practicar',
  utiliza: 'Utilizar', emplea: 'Emplear', escribe: 'Escribir', lee: 'Leer',
  redacta: 'Redactar', investiga: 'Investigar', argumenta: 'Argumentar',
  propone: 'Proponer', disenia: 'Diseñar', 'diseña': 'Diseñar',
  evalua: 'Evaluar', 'evalúa': 'Evaluar', compara: 'Comparar',
  relaciona: 'Relacionar', formula: 'Formular', grafica: 'Graficar',
  opera: 'Operar', define: 'Definir', expresa: 'Expresar',
  comprueba: 'Comprobar', experimenta: 'Experimentar', observa: 'Observar',
  registra: 'Registrar', manipula: 'Manipular', mide: 'Medir',
  cuida: 'Cuidar', protege: 'Proteger', difunde: 'Difundir',
  socializa: 'Socializar', sistematiza: 'Sistematizar', usa: 'Usar',
  determina: 'Determinar', examina: 'Examinar', verifica: 'Verificar',
  contrasta: 'Contrastar', organiza: 'Organizar', selecciona: 'Seleccionar',
}

const capitalizar = (v) => v.charAt(0).toUpperCase() + v.slice(1)

const infinitivoDe = (verbo) => {
  const v = String(verbo ?? '').toLowerCase()
  if (INFINITIVOS[v]) return INFINITIVOS[v]
  // 1ª persona plural (los criterios del catálogo a veces vienen así):
  // «Explicamos»→Explicar · «Comprendemos»→Comprender · «Asumimos»→Asumir.
  if (v.length > 5 && v.endsWith('amos')) return capitalizar(v.slice(0, -4) + 'ar')
  if (v.length > 5 && v.endsWith('emos')) return capitalizar(v.slice(0, -4) + 'er')
  if (v.length > 5 && v.endsWith('imos')) return capitalizar(v.slice(0, -4) + 'ir')
  // Heurística para verbos regulares en 3ª persona fuera del diccionario.
  if (v.endsWith('a')) return capitalizar(v + 'r')
  if (v.endsWith('e')) return capitalizar(v + 'r')
  return null
}

/** «Valora la música como medio…» → «Valorar la música como medio…». Si no se
 * puede convertir con seguridad, devuelve la frase original. */
export const aInfinitivo = (frase) => {
  const t = String(frase ?? '').trim()
  if (!t) return ''
  const [primera, ...resto] = t.split(/\s+/)
  // El verbo puede venir con puntuación pegada («Plantea,»): se separa y repone.
  const m = primera.match(/^(\p{L}+)(.*)$/u)
  const inf = m ? infinitivoDe(m[1]) : null
  if (!inf) return t
  let out = [inf + (m[2] ?? ''), ...resto].join(' ')
  // También el verbo coordinado inmediato («Clasifica y produce…» →
  // «Clasificar y producir…»), solo si está en el diccionario (seguro).
  out = out.replace(/\by (\p{L}+)\b/u, (m, v) => {
    const inf2 = INFINITIVOS[v.toLowerCase()]
    return inf2 ? `y ${inf2.toLowerCase()}` : m
  })
  return out
}

// El catálogo redacta casi todos los criterios SER con «Valora…», lo que vuelve
// repetitivo el enunciado actitudinal semana tras semana. Estos sinónimos son
// intercambiables SIN romper la gramática (verbo transitivo + el mismo
// complemento). El formato real también varía: Valorar, Fomentar, Promover…
const SINONIMOS_ACTITUDINALES = {
  valorar: ['Valorar', 'Apreciar', 'Reconocer el valor de', 'Demostrar interés por'],
  fomentar: ['Fomentar', 'Promover', 'Impulsar'],
  promover: ['Promover', 'Fomentar', 'Impulsar'],
  desarrollar: ['Desarrollar', 'Cultivar', 'Fortalecer'],
}

/** Varía el verbo actitudinal inicial según la rotación (índice de semana/año)
 * para que las semanas no empiecen todas con «Valorar…». Conserva intacto el
 * resto de la frase; con coordinación («Valorar y cuidar…») o complemento
 * personal («Valorar a su familia…») solo usa sinónimos de UNA palabra. */
export const variarActitudinal = (linea, rotacion = 0) => {
  const t = String(linea ?? '').trim()
  if (!t || rotacion <= 0) return t
  const [primera, segunda] = t.split(/\s+/)
  const alternativas = SINONIMOS_ACTITUDINALES[primera?.toLowerCase()]
  if (!alternativas) return t
  const s = (segunda ?? '').toLowerCase()
  const compatibles =
    s === 'y' || s === 'a' || s === 'al'
      ? alternativas.filter((x) => !x.includes(' '))
      : alternativas
  const elegido = compatibles[rotacion % compatibles.length]
  if (!elegido || elegido === primera) return t
  return elegido + t.slice(primera.length)
}

/** Tríada semanal al estilo del formato modular: Ser + Saber + Hacer del tema,
 * en infinitivo, con el verbo actitudinal rotado según la semana/año para
 * evitar la monotonía de «Valorar…». Respaldo: el título si no hay criterios. */
export const triadaSemanal = (secuencia, titulo, rotacion = 0) => {
  const criterios = secuencia?.criterios ?? []
  const primero = (dim) => criterios.find((c) => c.dimension === dim)?.texto
  const ser = primero('SER')
  const lineas = [
    ser ? variarActitudinal(aInfinitivo(ser), rotacion) : null,
    ...[primero('SABER'), primero('HACER')].filter(Boolean).map(aInfinitivo),
  ].filter(Boolean)
  return lineas.length > 0 ? lineas.join('\n') : (titulo ?? '')
}

// Primera oración de un texto largo (las actividades del formato modular son
// líneas cortas, no párrafos de secuencia completa).
export const primeraOracion = (texto) => {
  const t = String(texto ?? '')
    .replace(/\s*\((Práctica|Teoría|Producción|Valoración)\)\s*$/i, '')
    .trim()
  if (!t) return ''
  const punto = t.indexOf('. ')
  return punto > 40 ? `${t.slice(0, punto + 1)}` : t
}
