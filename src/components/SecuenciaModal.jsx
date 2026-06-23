import { useSecuenciaCompleta } from '../hooks/useCatalogoSEP.js'
import Modal from './ui/Modal.jsx'
import Button from './ui/Button.jsx'
import EnfoqueBadge from './EnfoqueBadge.jsx'
import IndicadoresSecuencia from './IndicadoresSecuencia.jsx'
import ValoracionEstrellas from './ValoracionEstrellas.jsx'
import BotonReporte from './BotonReporte.jsx'

const COLOR_MOMENTO = {
  Práctica: 'border-success bg-success/5',
  Teoría: 'border-primary bg-primary/5',
  Producción: 'border-orange-400 bg-orange-50',
  Valoración: 'border-purple-400 bg-purple-50',
}

const ICONO_MOMENTO = {
  Práctica: '🟢',
  Teoría: '🔵',
  Producción: '🟡',
  Valoración: '🟣',
}

function Momento({ etiqueta, momento }) {
  if (!momento) return null
  return (
    <div
      className={`rounded-xl border-l-4 p-3 ${COLOR_MOMENTO[etiqueta] ?? 'border-slate-300 bg-slate-50'}`}
    >
      <div className="flex items-baseline justify-between mb-1">
        <h4 className="font-semibold text-sm text-slate-900">
          {ICONO_MOMENTO[etiqueta]} {etiqueta}
        </h4>
        {momento.duracion_aprox && (
          <span className="text-xs text-slate-500">{momento.duracion_aprox}</span>
        )}
      </div>
      <p className="text-sm text-slate-700 leading-relaxed whitespace-pre-wrap">{momento.texto}</p>
    </div>
  )
}

/**
 * Modal con el detalle completo de una secuencia didáctica.
 * Carga los 4 momentos, criterios y recursos al abrirse.
 */
export default function SecuenciaModal({ open, secuencia, onClose, onUsar, seleccionada }) {
  const { completa, loading } = useSecuenciaCompleta(open ? secuencia : null)

  if (!open || !secuencia) return null

  return (
    <Modal open={open} onClose={onClose} title={secuencia.titulo}>
      <div className="max-h-[70vh] overflow-y-auto -mx-1 px-1">
        <div className="flex items-center gap-2 mb-3">
          <EnfoqueBadge enfoque={secuencia.enfoque} />
          {secuencia.origen !== 'oficial' && (
            <span className="rounded-full bg-accent/30 px-2 py-0.5 text-[11px] font-medium text-amber-800">
              ✨ Comunidad
            </span>
          )}
        </div>

        {secuencia.descripcion_corta && (
          <p className="text-sm text-slate-600 mb-3 italic">{secuencia.descripcion_corta}</p>
        )}

        {/* Panel de valoración (solo para secuencias de la comunidad) */}
        {secuencia.origen === 'comunidad' && (
          <div className="rounded-xl border border-accent/40 bg-accent/5 p-3 mb-3 flex items-start justify-between gap-3">
            <ValoracionEstrellas secuencia={secuencia} />
            <BotonReporte secuencia={secuencia} />
          </div>
        )}

        <div className="rounded-xl bg-surface p-3 mb-4">
          <IndicadoresSecuencia secuencia={secuencia} />
          {secuencia.requiere_salir_aula && secuencia.fuera_aula_descripcion && (
            <p className="mt-2 text-xs text-slate-600 border-t border-border pt-2">
              <strong>Salida del aula:</strong> {secuencia.fuera_aula_descripcion}
            </p>
          )}
        </div>

        {loading ? (
          <div className="h-40 flex items-center justify-center">
            <div className="h-6 w-6 border-2 border-primary border-t-transparent rounded-full animate-spin" />
          </div>
        ) : (
          <div className="space-y-3">
            <Momento etiqueta="Práctica" momento={completa?.practica} />
            <Momento etiqueta="Teoría" momento={completa?.teoria} />
            <Momento etiqueta="Producción" momento={completa?.produccion} />
            <Momento etiqueta="Valoración" momento={completa?.valoracion} />

            {completa?.criterios?.length > 0 && (
              <div className="rounded-xl border border-border bg-card p-3">
                <h4 className="text-sm font-semibold text-slate-900 mb-2">
                  Criterios de evaluación
                </h4>
                <ul className="space-y-2 text-sm">
                  {completa.criterios.map((c) => (
                    <li key={c.id}>
                      <span className="font-semibold text-primary">{c.dimension}:</span>{' '}
                      <span className="text-slate-700">{c.texto}</span>
                    </li>
                  ))}
                </ul>
              </div>
            )}

            {completa?.recursos?.length > 0 && (
              <div className="rounded-xl border border-border bg-card p-3">
                <h4 className="text-sm font-semibold text-slate-900 mb-2">Recursos didácticos</h4>
                <ul className="space-y-1 text-sm text-slate-700">
                  {completa.recursos.map((r) => (
                    <li key={r.id}>
                      • <strong>{r.titulo}</strong>
                      {r.autor && ` — ${r.autor}${r.anio ? ` (${r.anio})` : ''}`}
                      {r.descripcion && <span className="text-slate-500">: {r.descripcion}</span>}
                    </li>
                  ))}
                </ul>
              </div>
            )}
          </div>
        )}
      </div>

      <div className="flex gap-2 mt-4 pt-3 border-t border-border">
        <Button variant="secondary" className="flex-1" onClick={onClose}>
          Cerrar
        </Button>
        <Button
          className="flex-1"
          onClick={() => {
            onUsar?.()
            onClose?.()
          }}
        >
          {seleccionada ? '✓ Ya elegida' : 'Usar esta secuencia'}
        </Button>
      </div>
    </Modal>
  )
}
