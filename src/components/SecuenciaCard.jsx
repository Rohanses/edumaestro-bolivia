import EnfoqueBadge from './EnfoqueBadge.jsx'
import IndicadoresSecuencia from './IndicadoresSecuencia.jsx'
import { ORIGEN_LABEL } from '../constants/enfoques.js'

/**
 * Card de UNA secuencia didáctica para el selector.
 * Props:
 *  - secuencia: objeto con los campos de cat_secuencias_didacticas
 *  - seleccionada: bool — marca visual cuando el docente la eligió
 *  - onVerCompleta(): abre el modal con los 4 momentos
 *  - onUsar(): la marca como elegida
 */
export default function SecuenciaCard({ secuencia, seleccionada, onVerCompleta, onUsar }) {
  const origenMeta = ORIGEN_LABEL[secuencia.origen]
  const estrellasTexto = secuencia.total_votos >= 3 ? secuencia.estrellas_promedio.toFixed(1) : null

  return (
    <div
      className={`rounded-2xl border-2 bg-card p-4 transition-all hover:shadow-md flex flex-col gap-3
        ${seleccionada ? 'border-primary shadow-md ring-2 ring-primary/20' : 'border-border'}`}
    >
      <div className="flex items-start justify-between gap-2">
        <h3 className="font-semibold text-slate-900 leading-snug">{secuencia.titulo}</h3>
        <EnfoqueBadge enfoque={secuencia.enfoque} size="sm" />
      </div>

      {secuencia.origen !== 'oficial' && (
        <span
          className={`inline-flex w-fit rounded-full px-2 py-0.5 text-[11px] font-medium ${origenMeta.color}`}
        >
          {origenMeta.texto}
        </span>
      )}

      {secuencia.descripcion_corta && (
        <p className="text-sm text-slate-600 leading-snug">{secuencia.descripcion_corta}</p>
      )}

      <IndicadoresSecuencia secuencia={secuencia} compacto />

      {(estrellasTexto || secuencia.uso_count > 0) && (
        <div className="flex items-center gap-3 text-xs text-slate-500 border-t border-border pt-2">
          {estrellasTexto && (
            <span className="flex items-center gap-1">
              <span className="text-amber-500">★</span>
              <span>
                {estrellasTexto} · {secuencia.total_votos}{' '}
                {secuencia.total_votos === 1 ? 'voto' : 'votos'}
              </span>
            </span>
          )}
          {secuencia.uso_count > 0 && (
            <span>
              👍 Usada {secuencia.uso_count} {secuencia.uso_count === 1 ? 'vez' : 'veces'}
            </span>
          )}
        </div>
      )}

      <div className="flex gap-2 mt-auto pt-2">
        <button
          type="button"
          onClick={onVerCompleta}
          className="flex-1 rounded-xl border border-border bg-card px-3 py-2 text-xs font-medium text-slate-700 hover:bg-surface"
        >
          Ver completa
        </button>
        <button
          type="button"
          onClick={onUsar}
          className={`flex-1 rounded-xl px-3 py-2 text-xs font-medium transition-colors
            ${
              seleccionada ? 'bg-success text-white' : 'bg-primary text-white hover:bg-primary-dark'
            }`}
        >
          {seleccionada ? '✓ Elegida' : 'Usar esta'}
        </button>
      </div>
    </div>
  )
}
