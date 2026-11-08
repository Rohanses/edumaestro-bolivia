import { claveEstudiante } from './asistenciaCuaderno.js'
import { recorridoDe } from './refuerzoCasa.js'
import { indicadoresDe, marcaDe } from './rutaRefuerzo.js'

/** El recorrido de cada estudiante del curso, listo para mostrar y para el PDF. */
export function filasDelInforme({ curso, periodo, areaClave, esp, encargoId, refuerzo }) {
  const vinculosPor = new Map()
  for (const v of esp.datos?.vinculos ?? []) vinculosPor.set(v.codigo, (vinculosPor.get(v.codigo) ?? 0) + 1)
  const hijosPor = new Map()
  for (const h of Array.isArray(esp.recorrido) ? esp.recorrido : [])
    hijosPor.set(h.codigo, [...(hijosPor.get(h.codigo) ?? []), h])
  // Las marcas de «Marcar en clase» del mismo dominio, para los niños sin celular.
  const dom = String(encargoId ?? '').split('-')[2]
  const indicadores = indicadoresDe(areaClave, curso.grade).filter((i) => i.dominioId === dom)
  return (curso.students ?? []).map((s) => {
    const fila = esp.filaDe(s)
    const codigo = fila?.codigo
    const recorrido = recorridoDe({
      encargoId,
      hijos: codigo ? (hijosPor.get(codigo) ?? []) : [],
      registrosCodigo: codigo
        ? (esp.datos?.registros ?? []).filter((r) => r.codigo === codigo)
        : [],
      vinculos: codigo ? (vinculosPor.get(codigo) ?? 0) : 0,
    })
    let clase = null
    const clave = claveEstudiante(s, curso)
    for (const i of indicadores) {
      const base = { cursoId: curso.id, periodoId: periodo.id, clave, indId: i.id }
      const d = marcaDe(refuerzo, { ...base, momento: 'd' })
      const c = marcaDe(refuerzo, { ...base, momento: 'c' })
      if (d || c) {
        clase = { d, c }
        break
      }
    }
    return { estudiante: s, fila, codigo, recorrido, clase, cuentas: vinculosPor.get(codigo) ?? 0 }
  })
}

