/**
 * Cómo se reconoce cada área de Primaria por su nombre en el PDC. Vive aparte
 * porque lo usan el banco de fortalecimiento y la Estrategia desde la materia,
 * y esta última va con el editor: importar el banco arrastraría la Ruta de
 * refuerzo entera al paquete del editor.
 */
const sinTildes = (s) =>
  String(s ?? '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')

const AREAS_PRIMARIA = [
  ['mat', /matematic/],
  ['cyl', /comunicacion|lenguaje/],
  ['cn', /ciencias naturales/],
  ['cs', /ciencias sociales/],
  ['apv', /artes plastic/],
  ['mus', /musical/],
  ['ef', /educacion fisica/],
  ['tec', /tecnica/],
  ['ver', /valores/],
]

/** La clave del área de Primaria (mat, cyl, cn…), o null. */
export function claveAreaPrimaria(area) {
  const a = sinTildes(area)
  // «Lengua originaria» y «extranjera» también dicen «lengua»: no son CyL.
  if (/originaria|extranjera/.test(a)) return null
  return AREAS_PRIMARIA.find(([, re]) => re.test(a))?.[0] ?? null
}
