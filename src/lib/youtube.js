// ─────────────────────────────────────────────────────────────────────────────
// Helpers PUROS de los tutoriales en video (YouTube): sin dependencias del
// navegador ni del cliente de Supabase, para poder probarlos en Node/Vitest.
//
// ⚠️ POR QUÉ VIVEN APARTE: `tutorialesQueries.js` importa `supabase.js`, y ese
// módulo crea el cliente al cargarse. En Node 20 (el que usa el CI según .nvmrc)
// `@supabase/realtime-js` revienta con «Node.js 20 detected without native
// WebSocket support», así que un test que importara las queries fallaba en CI
// aunque pasara en local (Node 24, con WebSocket nativo). Mismo criterio que
// `sieParser.js`.
// ─────────────────────────────────────────────────────────────────────────────

/** Secciones sugeridas para agrupar la lista (el admin puede escribir otra). */
export const SECCIONES_TUTORIAL = [
  { id: 'primeros-pasos', etiqueta: 'Primeros pasos' },
  { id: 'pdc', etiqueta: 'Crear un PDC' },
  { id: 'cuaderno', etiqueta: 'Cuaderno pedagógico' },
  { id: 'evaluacion', etiqueta: 'Evaluación' },
  { id: 'cuenta', etiqueta: 'Cuenta y créditos' },
  { id: 'general', etiqueta: 'General' },
]

export const etiquetaSeccion = (id) =>
  SECCIONES_TUTORIAL.find((s) => s.id === id)?.etiqueta ?? id

/**
 * Extrae el ID de un video de YouTube. Acepta el id pelado o cualquier forma de
 * enlace: watch?v=, youtu.be/, /embed/, /shorts/, /live/ (con o sin parámetros).
 * Devuelve '' si no se reconoce.
 */
export function extraerYoutubeId(entrada) {
  const txt = String(entrada ?? '').trim()
  if (!txt) return ''
  // Id pelado (11 caracteres del alfabeto de YouTube).
  if (/^[\w-]{11}$/.test(txt)) return txt
  const patrones = [
    /[?&]v=([\w-]{11})/,
    /youtu\.be\/([\w-]{11})/,
    /\/embed\/([\w-]{11})/,
    /\/shorts\/([\w-]{11})/,
    /\/live\/([\w-]{11})/,
  ]
  for (const re of patrones) {
    const m = txt.match(re)
    if (m) return m[1]
  }
  return ''
}

/** URL para incrustar en el <iframe> (sin cookies de seguimiento). */
export const urlEmbed = (youtubeId) => `https://www.youtube-nocookie.com/embed/${youtubeId}`

/** Miniatura del video (para la lista, sin cargar el reproductor). */
export const urlMiniatura = (youtubeId) => `https://i.ytimg.com/vi/${youtubeId}/hqdefault.jpg`
