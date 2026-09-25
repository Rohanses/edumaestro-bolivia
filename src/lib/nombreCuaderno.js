import { slug } from './sieParser.js'

/**
 * Lo que distingue un archivo del cuaderno de otro: el área, los cursos y los
 * trimestres. Antes todos se llamaban «cuaderno-pedagogico-<unidad>-2026» y el
 * celular avisaba que se estaba bajando el mismo archivo aunque fuera el de
 * otro curso u otro trimestre (pedido del usuario, 24-09-2026).
 */
export function nombreCuaderno(
  prefijo,
  { config = {}, grupos = [], periodos = [], ext = 'pdf' } = {},
) {
  const area = slug(abreviarArea(config.area))
  // Con cuadernos de dos unidades educativas, dos «5° A» se llamaban igual.
  const unidad = slug(abreviarUnidad(config.institucion))
  const cursos = grupos.map((g) => slug(`${g.grade}${g.parallel ?? ''}`)).filter(Boolean)
  const listaCursos =
    cursos.length > 4 ? [...cursos.slice(0, 3), `y-${cursos.length - 3}-mas`] : cursos
  const trimestres = periodos.map((p) => `T${String(p.id).match(/\d+/)?.[0] ?? ''}`).join('')
  return `${[prefijo, unidad, area, ...listaCursos, trimestres, config.gestion].filter(Boolean).join('-')}.${ext}`
}

// «Educación Física y Deportes» → «Ed-Fisica»: el área entera alargaba el nombre
// hasta que el celular lo cortaba justo donde estaban los cursos.
function abreviarArea(area) {
  return String(area ?? '')
    .replace(/educaci[oó]n/i, 'Ed')
    .replace(/\b(y|de|del|la|las|los|el)\b/gi, ' ')
    .split(/\s+/)
    .filter(Boolean)
    .slice(0, 2)
    .join(' ')
}

// «U.E. Simón Bolívar B» → «Simon Bolivar»: sin el «U.E.» ni «Unidad
// Educativa», que todas llevan, y a lo sumo dos palabras.
function abreviarUnidad(nombre) {
  return String(nombre ?? '')
    .replace(/^\s*(u\.?\s*e\.?|unidad\s+educativa)\s*/i, '')
    .split(/\s+/)
    .filter(Boolean)
    .slice(0, 2)
    .join(' ')
}
