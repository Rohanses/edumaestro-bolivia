import { armarCurso } from './listaPegada.js'

/**
 * Un curso de EJEMPLO para recorrer el cuaderno sin la lista de verdad.
 *
 * POR QUÉ. De 24 maestros que abrieron el cuaderno, sólo 4 cargaron una lista
 * (medido el 07-10-2026): la primera pantalla pedía la nómina del SIE y quien no
 * la tenía a mano se iba sin ver qué hace el cuaderno. Con el ejemplo pasa lista,
 * evalúa y mira el registro antes de buscar su archivo.
 *
 * Los nombres son INVENTADOS (combinaciones de apellidos y nombres comunes),
 * con la forma de la nómina del SIE: APELLIDO APELLIDO NOMBRE. El ejemplo nunca
 * se sube a la cuenta ni cobra créditos (ver CuadernoPedagogico.jsx).
 */
export const NOMBRES_EJEMPLO = [
  'APAZA CONDORI LUCÍA',
  'CHOQUE MAMANI JOSÉ LUIS',
  'COLQUE VARGAS ANA BELÉN',
  'FLORES QUISPE MATEO',
  'GUTIÉRREZ ROJAS VALENTINA',
  'HUANCA TICONA DIEGO',
  'LIMACHI POMA CAMILA',
  'MAMANI CRUZ SANTIAGO',
  'NINA ALANOCA SOFÍA',
  'PÉREZ CHAMBI ADRIÁN',
  'QUISPE LAURA MARÍA JOSÉ',
  'TICONA FLORES BENJAMÍN',
]

const NIVELES = ['Inicial', 'Primaria', 'Secundaria']

/** El nivel y el grado del último PDC del maestro, para que el ejemplo se parezca a su curso. */
function cursoParecido(ultimoPdc) {
  const nivel = NIVELES.find((n) => String(ultimoPdc?.nivel ?? '').startsWith(n)) ?? 'Primaria'
  const grado = String(ultimoPdc?.grado ?? '').match(/\d/)?.[0] ?? (nivel === 'Inicial' ? '2' : '4')
  return { nivel, grado, paralelo: 'A', turno: 'Mañana' }
}

/** Los datos de la lista (la misma forma que una nómina leída), marcados como ejemplo. */
export function cursoDeEjemplo(ultimoPdc) {
  const grupo = armarCurso(
    NOMBRES_EJEMPLO.map((nombre) => ({ nombre })),
    cursoParecido(ultimoPdc),
  )
  return {
    fileName: 'Curso de ejemplo',
    institution: { name: '', code: '' },
    groups: [grupo],
    students: grupo.students,
    warnings: [],
    estructura: [],
    ejemplo: true,
  }
}

export const esCuadernoDeEjemplo = (data) => Boolean(data?.ejemplo)
