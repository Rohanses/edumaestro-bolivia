import { useEffect } from 'react'
import { useLocation } from 'react-router-dom'
import { intentarActualizar } from '../lib/versionNueva.js'

/** Aplica la versión nueva que esperaba a que el maestro saliera de su trabajo. */
export default function ActualizarAlCambiarDePantalla() {
  const { pathname } = useLocation()
  useEffect(() => {
    intentarActualizar(pathname)
  }, [pathname])
  return null
}
