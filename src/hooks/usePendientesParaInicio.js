import { useEffect, useRef } from 'react'
import { PREFIJO_PENDIENTES, armarPendientes } from '../lib/pendientesInicio.js'

/**
 * Deja los pendientes del Cuaderno donde Inicio los lee (lib/pendientesInicio.js),
 * con las mismas reglas que el resumen de hoy: sólo si el cuaderno se guarda
 * (`activo`), nunca el de ejemplo, y sin nombres de estudiantes. Sólo ESCRIBE al
 * almacenamiento; los avisos se recalculan en cada render, así que se compara
 * por texto para no reescribir lo mismo.
 */
export function usePendientesParaInicio({ userId, activo, avisos, grupos, fecha }) {
  const ultimo = useRef('')
  useEffect(() => {
    if (!userId) return
    const clave = PREFIJO_PENDIENTES + userId
    try {
      if (!activo || !grupos.length) {
        ultimo.current = ''
        localStorage.removeItem(clave)
        return
      }
      const pendientes = JSON.stringify(armarPendientes(avisos, grupos))
      if (pendientes === ultimo.current && localStorage.getItem(clave)) return
      ultimo.current = pendientes
      localStorage.setItem(clave, `{"v":1,"fecha":${JSON.stringify(fecha)},"pendientes":${pendientes}}`)
    } catch {
      /* almacenamiento bloqueado: Inicio simplemente no muestra pendientes */
    }
  }, [userId, activo, avisos, grupos, fecha])
}
