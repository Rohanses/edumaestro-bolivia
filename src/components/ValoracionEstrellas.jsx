import { useEffect, useState } from 'react'
import { useAuth } from '../hooks/useAuth.js'
import { fetchMiVoto, votarSecuencia, quitarVoto } from '../lib/valoracionesQueries.js'
import { traducirError } from '../lib/traducirError.js'

/**
 * Componente de valoración con 5 estrellas.
 * - Si el usuario no votó, las estrellas son seleccionables con hover.
 * - Si ya votó, su voto queda destacado y puede cambiarlo o quitarlo.
 * - Si es el creador de la secuencia, solo se muestra como información (read-only).
 *
 * Props:
 *  - secuencia: la secuencia (con id, created_by, estrellas_promedio, total_votos)
 *  - size: 'sm' | 'md' (default md)
 *  - mostrarPromedio: muestra el promedio al lado (default true)
 *  - interactivo: permite votar (default true; se vuelve false si user.id === created_by)
 *  - onCambio(): callback después de votar (para refrescar la card padre)
 */
export default function ValoracionEstrellas({
  secuencia,
  size = 'md',
  mostrarPromedio = true,
  interactivo = true,
  onCambio,
}) {
  const { user } = useAuth()
  const [hover, setHover] = useState(0)
  const [miVoto, setMiVoto] = useState(null)
  const [guardando, setGuardando] = useState(false)
  const [error, setError] = useState('')

  const esCreador = user && user.id === secuencia.created_by
  const puedeVotar = interactivo && user && !esCreador

  useEffect(() => {
    // user?.id (y no user) para que la condición dependa exactamente de lo
    // declarado en las dependencias del efecto.
    if (!secuencia?.id || !user?.id || esCreador) return
    fetchMiVoto(secuencia.id).then((v) => setMiVoto(v))
  }, [secuencia?.id, user?.id, esCreador])

  const onClickEstrella = async (estrellas) => {
    if (!puedeVotar) return
    setError('')
    setGuardando(true)
    try {
      // Toggle: si ya tiene la misma valoración → la quita
      if (miVoto?.estrellas === estrellas) {
        await quitarVoto(secuencia.id)
        setMiVoto(null)
      } else {
        await votarSecuencia(secuencia.id, estrellas)
        setMiVoto({
          estrellas,
          comentario: miVoto?.comentario ?? '',
          updated_at: new Date().toISOString(),
        })
      }
      onCambio?.()
    } catch (e) {
      setError(traducirError(e))
    } finally {
      setGuardando(false)
    }
  }

  const tamanoClase = size === 'sm' ? 'text-base' : 'text-xl'
  const valorVisible = hover || miVoto?.estrellas || 0
  const promedio = secuencia.estrellas_promedio || 0

  return (
    <div className="flex flex-col gap-1">
      <div className="flex items-center gap-1">
        {/* role="group" da semántica al conjunto de estrellas (cada una ya es un
            <button> accesible con su aria-label). onMouseLeave solo limpia el
            resalte del ratón: es decorativo, no cambia el valor guardado, así que
            no requiere equivalente de teclado. */}
        {/* eslint-disable-next-line jsx-a11y/no-noninteractive-element-interactions */}
        <div
          className="flex"
          role="group"
          aria-label="Valorar esta secuencia"
          onMouseLeave={() => setHover(0)}
        >
          {[1, 2, 3, 4, 5].map((n) => {
            const llena = valorVisible >= n
            return (
              <button
                key={n}
                type="button"
                disabled={!puedeVotar || guardando}
                onClick={() => onClickEstrella(n)}
                onMouseEnter={() => puedeVotar && setHover(n)}
                className={`${tamanoClase} leading-none transition-transform
                  ${puedeVotar ? 'hover:scale-110 cursor-pointer' : 'cursor-default'}
                  ${llena ? 'text-amber-400' : 'text-slate-300'}`}
                aria-label={`${n} estrellas`}
              >
                ★
              </button>
            )
          })}
        </div>
        {mostrarPromedio && secuencia.total_votos >= 1 && (
          <span className="text-xs text-slate-600 ml-1.5">
            {promedio.toFixed(1)} · {secuencia.total_votos}{' '}
            {secuencia.total_votos === 1 ? 'voto' : 'votos'}
          </span>
        )}
      </div>

      {puedeVotar && (
        <p className="text-[10px] text-slate-500">
          {miVoto
            ? `Diste ${miVoto.estrellas} ★. Click otra vez para quitar el voto.`
            : 'Toca una estrella para valorar esta secuencia.'}
        </p>
      )}
      {esCreador && (
        <p className="text-[10px] text-slate-500 italic">
          Eres el creador, no puedes valorar tu propia secuencia.
        </p>
      )}
      {error && <p className="text-[10px] text-danger">{error}</p>}
    </div>
  )
}
