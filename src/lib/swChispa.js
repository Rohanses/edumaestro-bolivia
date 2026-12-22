// Qué guarda al instalarse el service worker de CHISPA (sw-chispa.js, lo arma
// vite.config.js). Aquí, sin dependencias, para poder probarlo.

// Las pantallas que existen en chispa.pdcfaster.com (RutasChispa en App.jsx).
const PANTALLAS_CHISPA = [
  'pages/Familia.jsx',
  'pages/FamiliaEntrar.jsx',
  'pages/RestablecerPassword.jsx',
  'pages/Terminos.jsx',
  'pages/Privacidad.jsx',
]

/**
 * Los trozos que CHISPA guarda al instalarse: la entrada y cada pantalla de
 * CHISPA con lo que cargan de una. Lo que se abre después (los juegos de
 * Primaria o los de Secundaria, los datos de cada grado, el PDF del informe)
 * NO: se baja la primera vez que ese niño lo usa y queda guardado ('trozos').
 * Así una familia de Primaria nunca baja los juegos de Secundaria.
 */
export function archivosDeChispa(grafo) {
  const porArchivo = new Map(grafo.map((c) => [c.file, c]))
  const elegidos = new Set()
  const agregar = (file) => {
    if (elegidos.has(file) || !porArchivo.has(file)) return
    elegidos.add(file)
    for (const i of porArchivo.get(file).imports) agregar(i)
  }
  for (const c of grafo) if (c.entrada) agregar(c.file)
  for (const c of grafo)
    if (c.modulos.some((m) => PANTALLAS_CHISPA.some((p) => m.endsWith('/src/' + p))))
      agregar(c.file)
  const css = [...elegidos].flatMap((f) => porArchivo.get(f).css)
  return [...elegidos, ...css].sort()
}
