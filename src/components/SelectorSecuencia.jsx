import { useState } from 'react'
import { useSecuencias } from '../hooks/useCatalogoSEP.js'
import SecuenciaCard from './SecuenciaCard.jsx'
import SecuenciaModal from './SecuenciaModal.jsx'
import CrearSecuenciaCard from './CrearSecuenciaCard.jsx'

/**
 * Componente principal del selector de secuencias didácticas.
 * Props:
 *  - contenido: el contenido seleccionado (con id, titulo, descripcion)
 *  - seleccionadaId: id de la secuencia ya elegida por el docente (opcional)
 *  - onElegir(secuencia): callback cuando el docente elige una
 *  - onCrearPersonal(): callback cuando el docente quiere crear la suya
 */
export default function SelectorSecuencia({
  contenido,
  seleccionadaId,
  onElegir,
  onCrearPersonal,
}) {
  const { secuencias, loading } = useSecuencias(contenido?.id)
  const [verCompleta, setVerCompleta] = useState(null)

  if (!contenido) return null

  return (
    <div className="space-y-3">
      <div className="rounded-xl bg-primary/5 border border-primary/20 p-3">
        <p className="text-xs uppercase tracking-wide text-primary font-semibold mb-1">
          Contenido seleccionado
        </p>
        <h3 className="font-semibold text-slate-900">{contenido.titulo}</h3>
        {contenido.descripcion && (
          <p className="text-sm text-slate-600 mt-1 leading-snug">{contenido.descripcion}</p>
        )}
      </div>

      <div>
        <h4 className="text-sm font-semibold text-slate-700 mb-2">
          Elige una secuencia didáctica:
        </h4>

        {loading ? (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-3">
            {[1, 2, 3, 4].map((i) => (
              <div key={i} className="h-44 rounded-2xl bg-slate-100 animate-pulse" />
            ))}
          </div>
        ) : (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-3">
            {secuencias.map((s) => (
              <SecuenciaCard
                key={s.id}
                secuencia={s}
                seleccionada={s.id === seleccionadaId}
                onVerCompleta={() => setVerCompleta(s)}
                onUsar={() => onElegir?.(s)}
              />
            ))}
            <CrearSecuenciaCard onCrear={onCrearPersonal} />
          </div>
        )}

        {!loading && secuencias.length === 0 && (
          <div className="rounded-xl border-2 border-dashed border-border bg-surface p-6 text-center">
            <p className="text-sm text-slate-600">
              Aún no hay secuencias publicadas para este contenido.
            </p>
            <p className="text-xs text-slate-500 mt-1">
              Puedes ser el primero en crearla y aportar a la comunidad.
            </p>
          </div>
        )}
      </div>

      <SecuenciaModal
        open={!!verCompleta}
        secuencia={verCompleta}
        seleccionada={verCompleta?.id === seleccionadaId}
        onClose={() => setVerCompleta(null)}
        onUsar={() => onElegir?.(verCompleta)}
      />
    </div>
  )
}
