import { useCallback, useMemo, useState } from 'react'
import { useCarga } from './useCarga.js'
import { estudiantesDeLaUnidad } from '../lib/direccion/consultas.js'
import { nombreCurso } from '../lib/direccion/reglas.js'

/** Estudiantes + cursos de la UE, compartido por Hoy, Estudiantes y Reportes. */
export function useEstudiantesDireccion(ue, config) {
  const [version, setVersion] = useState(0)
  const { data, error } = useCarga(`direccion-estudiantes:${ue.id}|${version}`, () =>
    estudiantesDeLaUnidad(ue.id),
  )
  const recargar = useCallback(() => setVersion((v) => v + 1), [])
  const cursoPorId = useMemo(() => new Map(config.cursos.map((c) => [c.id, c])), [config.cursos])
  const turnoDe = useCallback(
    (e) => {
      const c = cursoPorId.get(e.curso_id)
      return config.turnos.find((t) => t.id === c?.turno_id) ?? config.turnos[0]
    },
    [cursoPorId, config.turnos],
  )
  const cursoDe = useCallback((e) => nombreCurso(cursoPorId.get(e.curso_id)) || null, [cursoPorId])
  const estudiantes = useMemo(() => data ?? [], [data])
  return {
    estudiantes,
    cargando: !data && !error,
    error: error?.message ?? '',
    recargar,
    cursoDe,
    turnoDe,
  }
}
