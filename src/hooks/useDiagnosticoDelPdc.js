import { useMemo } from 'react'
import { useAuth } from './useAuth.js'
import { useCuadernoGuardado } from './useNeeDelCuaderno.js'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'
import { cursosDelPdc } from '../lib/neeCuaderno.js'
import { conDiagnostico, cursosConRefuerzo, juntarResumenes, resumenDelCurso } from '../lib/diagnosticoInicio.js'

/**
 * El diagnóstico de inicio del curso de ESTE PDC, sacado del cuaderno guardado
 * (el del equipo o el de la cuenta, ver useCuadernoGuardado). Un PDC sin
 * paralelo junta todos los paralelos del grado. Devuelve null si el maestro
 * todavía no registró resultados: el PDC sigue como siempre.
 *
 * Sólo se usan conteos por nivel: el PDC no lleva nombres.
 */
export function diagnosticoDelPdc(estado, { nivel, grado, paralelo } = {}) {
  if (!estado) return null
  const todos = cursosConRefuerzo(estado).filter((x) => conDiagnostico(x.curso))
  const delPdc = new Set(cursosDelPdc(todos.map((x) => x.curso), { nivel, grado, paralelo }))
  const resumenes = todos
    .filter((x) => delPdc.has(x.curso))
    .map((x) => resumenDelCurso(x.refuerzo, x.curso, claveEstudiante))
    .filter((r) => r.evaluados > 0)
  return juntarResumenes(resumenes)
}

export function useDiagnosticoDelPdc(datos = {}) {
  const { profile } = useAuth()
  const estado = useCuadernoGuardado(profile?.id)
  const { nivel, grado, paralelo } = datos ?? {}
  return useMemo(() => diagnosticoDelPdc(estado, { nivel, grado, paralelo }), [estado, nivel, grado, paralelo])
}
