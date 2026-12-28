/**
 * «Que el celular escuche» en el cronómetro lector (propuesta 1 de nuevas
 * tecnologías, dueño 28-12-2026). El reconocimiento de voz del navegador
 * (Web Speech API) escucha al niño mientras lee y propone qué palabras leyó
 * bien. Las que no oyó quedan marcadas como trabas, y la mamá o el papá las
 * puede desmarcar: el adulto sigue teniendo la última palabra, porque el
 * reconocimiento se equivoca más con voces de niños y con ruido.
 *
 * Aquí sólo va la parte que se puede probar sin micrófono: comparar el texto
 * con lo que el celular entendió.
 */

/** «¡Qué» → «que», «Pelusa,» → «pelusa»: sin tildes, signos ni mayúsculas. */
export function normalizar(palabra) {
  return String(palabra ?? '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-z0-9ñ]/g, '')
}

/** Lo que entendió el celular, en palabras normalizadas. */
export const palabrasOidas = (transcripcion) =>
  String(transcripcion ?? '')
    .split(/\s+/)
    .map(normalizar)
    .filter(Boolean)

function distancia(a, b) {
  if (a === b) return 0
  const fila = Array.from({ length: b.length + 1 }, (_, j) => j)
  for (let i = 1; i <= a.length; i++) {
    let diag = fila[0]
    fila[0] = i
    for (let j = 1; j <= b.length; j++) {
      const arriba = fila[j]
      fila[j] = Math.min(fila[j] + 1, fila[j - 1] + 1, diag + (a[i - 1] === b[j - 1] ? 0 : 1))
      diag = arriba
    }
  }
  return fila[b.length]
}

/**
 * ¿Es la misma palabra? El reconocimiento escribe «vé» por «ve» o «haba» por
 * «aba»: en palabras de 5 letras o más se perdona una letra. Las cortas tienen
 * que coincidir, porque «el» y «al» son palabras distintas.
 */
export function parecidas(texto, oida) {
  if (!texto || !oida) return false
  if (texto === oida) return true
  // Los números: el celular escribe «3» y el texto dice «tres».
  if (NUMEROS[texto] === oida || NUMEROS[oida] === texto) return true
  if (texto.length < 5) return false
  return distancia(texto, oida) <= 1
}

const NUMEROS = {
  uno: '1',
  una: '1',
  dos: '2',
  tres: '3',
  cuatro: '4',
  cinco: '5',
  seis: '6',
  siete: '7',
  ocho: '8',
  nueve: '9',
  diez: '10',
  once: '11',
  doce: '12',
  veinte: '20',
  cien: '100',
  mil: '1000',
}

/**
 * Qué palabras del texto se oyeron, en orden (alineación por la subsecuencia
 * común más larga). Devuelve sus posiciones. Así una palabra repetida en el
 * texto no se da por leída sólo porque se oyó una vez en otro lugar.
 */
export function palabrasLeidas(palabrasTexto, transcripcion) {
  const t = palabrasTexto.map(normalizar)
  const o = palabrasOidas(transcripcion)
  const n = t.length
  const m = o.length
  if (!n || !m) return []
  // dp[i][j]: cuántas coinciden entre t[i..] y o[j..].
  const dp = Array.from({ length: n + 1 }, () => new Uint16Array(m + 1))
  for (let i = n - 1; i >= 0; i--) {
    for (let j = m - 1; j >= 0; j--) {
      dp[i][j] = parecidas(t[i], o[j]) ? dp[i + 1][j + 1] + 1 : Math.max(dp[i + 1][j], dp[i][j + 1])
    }
  }
  const leidas = []
  let i = 0
  let j = 0
  while (i < n && j < m) {
    if (parecidas(t[i], o[j]) && dp[i][j] === dp[i + 1][j + 1] + 1) {
      leidas.push(i)
      i++
      j++
    } else if (dp[i + 1][j] >= dp[i][j + 1]) i++
    else j++
  }
  return leidas
}

/**
 * Las trabas que propone el celular: las palabras que no oyó. Una palabra
 * vacía tras normalizar (un «—» suelto) nunca es traba.
 */
export function trabasPropuestas(palabrasTexto, transcripcion) {
  const leidas = new Set(palabrasLeidas(palabrasTexto, transcripcion))
  return palabrasTexto
    .map((p, k) => k)
    .filter((k) => !leidas.has(k) && normalizar(palabrasTexto[k]))
}

/** Hasta dónde va leyendo: la última palabra que se oyó (−1 si ninguna). */
export function hastaDonde(palabrasTexto, transcripcion) {
  const leidas = palabrasLeidas(palabrasTexto, transcripcion)
  return leidas.length ? leidas[leidas.length - 1] : -1
}

/**
 * ¿Ya terminó? Se oyó la última palabra (o la penúltima, porque el final de
 * una frase a veces se pierde) y al menos la mitad del texto. Así el reloj
 * para solo y no cuenta los segundos que tarda el adulto en tocar «Terminó».
 */
export function terminoDeLeer(palabrasTexto, transcripcion) {
  const n = palabrasTexto.length
  if (!n) return false
  const leidas = palabrasLeidas(palabrasTexto, transcripcion)
  const ultima = leidas[leidas.length - 1] ?? -1
  return ultima >= n - 2 && leidas.length >= n / 2
}

/** El reconocimiento de voz de este navegador, o null si no lo tiene. */
export function reconocedor(win = typeof window === 'undefined' ? undefined : window) {
  return win?.SpeechRecognition ?? win?.webkitSpeechRecognition ?? null
}
