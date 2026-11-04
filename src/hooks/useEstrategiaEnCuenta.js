import { useEffect, useRef, useState } from 'react'
import { claveEstudiante, codigoDeEstudiante } from '../lib/asistenciaCuaderno.js'
import { aNube, fusionar, metaDelCurso } from '../lib/estrategiaRespaldo.js'
import { guardarEstrategia, leerEstrategia } from '../lib/estrategiaRespaldoQueries.js'

/** clave → resumen y resumen → clave de un curso (el resumen es async). */
async function mapasDelCurso(curso) {
  const pares = await Promise.all(
    (curso?.students ?? []).map(async (s) => [
      claveEstudiante(s, curso),
      await codigoDeEstudiante(s, curso),
    ]),
  )
  return { hashDe: new Map(pares), claveDe: new Map(pares.map(([c, h]) => [h, c])) }
}

/**
 * Guarda la Estrategia de cada curso en la cuenta del maestro sin que tenga que
 * encender nada, y la trae al abrir el Cuaderno en otro equipo (ver
 * lib/estrategiaRespaldo.js). Devuelve el estado para el aviso de la Ruta:
 * 'cuenta' (guardado), 'equipo' (sin tabla o sin red: sigue sólo aquí).
 */
export function useEstrategiaEnCuenta({ userId, cursos, refuerzo, setRefuerzo, area, activo }) {
  const [estado, setEstado] = useState('equipo')
  const [traido, setTraido] = useState(false)
  const subido = useRef(new Map())

  // Al abrir: traer lo de la cuenta y llenar lo que falte en el equipo.
  useEffect(() => {
    if (!activo || !userId || traido || !cursos?.length) return undefined
    let vivo = true
    ;(async () => {
      try {
        const filas = await leerEstrategia()
        const porCurso = new Map(filas.map((f) => [f.curso_id, f.datos]))
        const mapas = await Promise.all(
          cursos.filter((c) => porCurso.has(c.id)).map(async (c) => [c.id, await mapasDelCurso(c)]),
        )
        if (!vivo) return
        setRefuerzo((antes) =>
          mapas.reduce((r, [id, m]) => fusionar(r, id, porCurso.get(id), m.claveDe), antes),
        )
        // Lo que ya estaba en la nube no se vuelve a subir igual.
        for (const f of filas) subido.current.set(f.curso_id, JSON.stringify(f.datos))
        if (filas.length) setEstado('cuenta')
      } catch {
        // sin red: se queda lo del equipo y se intenta subir igual
      } finally {
        if (vivo) setTraido(true)
      }
    })()
    return () => {
      vivo = false
    }
  }, [activo, userId, traido, cursos, setRefuerzo])

  // Al cambiar algo: subir sólo los cursos que cambiaron, con un respiro para
  // no mandar una fila por cada toque de marca.
  useEffect(() => {
    if (!activo || !userId || !traido || !cursos?.length) return undefined
    const id = setTimeout(async () => {
      for (const curso of cursos) {
        try {
          const { hashDe } = await mapasDelCurso(curso)
          const datos = aNube(refuerzo, curso.id, hashDe)
          if (!datos) continue
          const firma = JSON.stringify(datos)
          if (subido.current.get(curso.id) === firma) continue
          const ok = await guardarEstrategia(curso.id, datos, metaDelCurso(curso, area))
          if (!ok) {
            setEstado('equipo')
            return
          }
          subido.current.set(curso.id, firma)
          setEstado('cuenta')
        } catch {
          setEstado('equipo')
        }
      }
    }, 3000)
    return () => clearTimeout(id)
  }, [activo, userId, traido, cursos, refuerzo, area])

  return estado
}
