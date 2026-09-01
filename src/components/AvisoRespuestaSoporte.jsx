import { Link } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { useCarga } from '../hooks/useCarga.js'
import { contarRespuestasSinLeer } from '../lib/sugerenciasQueries.js'

/**
 * «El equipo te respondió» — la mitad que faltaba del buzón.
 *
 * POR QUÉ EXISTE. Un maestro que escribe un problema no vuelve por su cuenta a
 * mirar si le contestaron: se acuerda del problema, no de la pantalla de ayuda.
 * Sin este aviso, responder es hablarle a un cajón, que es exactamente lo que
 * hacía el maestro antes.
 *
 * Aparece en TODAS las pantallas de dentro (va en el Layout) y desaparece solo
 * cuando abre el hilo, que es cuando `marcar_reporte_leido` corre.
 *
 * Usa `useCarga` para no reintroducir un set-state-in-effect: el proyecto los
 * dejó a cero y tiene un trinquete de lint puesto.
 */
export default function AvisoRespuestaSoporte() {
  const { user } = useAuth()
  const { data: sinLeer } = useCarga(user ? `soporte-sin-leer:${user.id}` : null, () =>
    contarRespuestasSinLeer(),
  )

  if (!sinLeer) return null

  return (
    <Link
      to="/ayuda"
      className="mb-4 flex items-center justify-between gap-3 rounded-xl border border-primary/30 bg-primary/5 px-4 py-3 text-sm text-slate-700 transition-colors hover:bg-primary/10"
    >
      <span>
        💬 Respondimos {sinLeer === 1 ? 'tu mensaje' : `${sinLeer} de tus mensajes`}.
      </span>
      <span className="shrink-0 font-semibold text-primary">Ver respuesta →</span>
    </Link>
  )
}
