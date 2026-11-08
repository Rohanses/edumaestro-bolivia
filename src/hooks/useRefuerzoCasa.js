import { useCallback, useEffect, useMemo, useState } from 'react'
import { useAuth } from './useAuth.js'
import { codigoDeEstudiante } from '../lib/asistenciaCuaderno.js'
import { filasDeCodigos } from '../lib/familia.js'
import { familiasDelCurso, guardarCodigos, recorridoDelCurso } from '../lib/familiaQueries.js'

/**
 * Los códigos del curso, quién entró y el avance en casa. Las claves de los
 * estudiantes llevan su RUDE: a la base va sólo su resumen (el del QR).
 */
export function useRefuerzoCasa({ curso, areaClave, maestro }) {
  const { identidad } = useAuth()
  const [datos, setDatos] = useState(null)
  const [recorrido, setRecorrido] = useState(null)
  const [estado, setEstado] = useState('cargando')
  const [hashes, setHashes] = useState(() => new Map())
  const [guardando, setGuardando] = useState(false)
  const [error, setError] = useState('')

  const cargar = useCallback(async () => {
    try {
      setDatos(await familiasDelCurso(curso.id))
      setEstado('ok')
    } catch (err) {
      setEstado(err.sinActivar ? 'sinActivar' : 'error')
      return
    }
    // El avance de casa necesita la función de la base: sin ella, el informe
    // lo dice y lo demás funciona igual.
    try {
      setRecorrido(await recorridoDelCurso(curso.id))
    } catch (err) {
      setRecorrido(err.sinActivar ? 'sinActivar' : 'error')
    }
  }, [curso.id])

  useEffect(() => {
    let vivo = true
    Promise.resolve().then(cargar)
    Promise.all(
      (curso.students ?? []).map(async (s) => [s, await codigoDeEstudiante(s, curso)]),
    ).then((pares) => vivo && setHashes(new Map(pares)))
    return () => {
      vivo = false
    }
  }, [curso, cargar])

  const porHash = useMemo(
    () => new Map((datos?.codigos ?? []).map((c) => [c.clave, c])),
    [datos],
  )
  const filaDe = (s) => porHash.get(hashes.get(s))

  const enviar = async (aprendizaje) => {
    setGuardando(true)
    setError('')
    try {
      const filas = filasDeCodigos({
        curso,
        estudiantes: (curso.students ?? []).filter((s) => hashes.has(s)),
        claves: hashes,
        areaClave,
        // El aprendizaje del Anexo 1 va donde antes iba el indicador: la
        // familia lo abre en su camino, empezando por la prueba de inicio.
        indicador: { id: aprendizaje.id, texto: aprendizaje.texto },
        nivelDe: () => null,
        existentes: datos?.codigos ?? [],
        docenteNombre: maestro,
        unidadEducativa: identidad?.unidad_educativa ?? '',
      })
      await guardarCodigos(filas)
      await cargar()
    } catch (err) {
      setError(
        err.sinActivar
          ? 'El Espacio familia todavía no está activado.'
          : 'No se pudieron guardar los códigos. Revisa tu conexión.',
      )
    } finally {
      setGuardando(false)
    }
  }

  return { datos, recorrido, estado, guardando, error, enviar, filaDe, recargar: cargar }
}

