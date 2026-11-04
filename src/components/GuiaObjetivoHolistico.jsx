import { useState } from 'react'
import { OBJETIVOS_HOLISTICOS } from '../constants/sep.js'
import { evaluarObjetivoHolistico, ETIQUETAS_DIMENSION } from '../lib/objetivoHolistico.js'

const ICONO_ESTADO = { ok: '✓', aviso: '!', falta: '○' }
const COLOR_ESTADO = {
  ok: 'text-success',
  aviso: 'text-amber-600',
  falta: 'text-slate-400',
}

/**
 * Guía de redacción del objetivo holístico (marco SEP/MESCP). No bloquea: orienta.
 *  - Muestra el holístico DE NIVEL como referencia (el paraguas del que se desprende).
 *  - Checklist en vivo de las reglas oficiales + dimensiones detectadas.
 */
export default function GuiaObjetivoHolistico({ texto, nivel, temas = [] }) {
  const [refAbierta, setRefAbierta] = useState(false)
  const referencia = OBJETIVOS_HOLISTICOS[nivel] ?? ''
  // EPJA (CEA) tiene el Decidir con sus propios puntos; Regular 2026 no lo trabaja.
  const conDecidir = /CEA|Alternativa|EPJA/i.test(String(nivel ?? ''))
  const { reglas, dimensiones, tema } = evaluarObjetivoHolistico(texto, { temas, conDecidir })
  const vacio = !(texto ?? '').trim()

  return (
    <div className="mt-2 space-y-2">
      {/* Referencia: holístico de nivel (paraguas) */}
      {referencia && (
        <div className="rounded-xl border border-border bg-surface/60">
          <button
            type="button"
            onClick={() => setRefAbierta((v) => !v)}
            className="flex w-full items-center justify-between gap-2 px-3 py-2 text-left text-xs font-medium text-slate-500 hover:text-slate-700"
          >
            <span>📌 Referencia · Objetivo holístico de nivel ({nivel})</span>
            <span aria-hidden="true">{refAbierta ? '▲' : '▼'}</span>
          </button>
          {refAbierta && (
            <p className="border-t border-border px-3 py-2 text-xs leading-relaxed text-slate-600">
              {referencia}
              <span className="mt-1 block text-[11px] italic text-slate-400">
                El holístico de este plan se desprende del de nivel: hazlo específico al área, grado
                y trimestre.
              </span>
            </p>
          )}
        </div>
      )}

      {/* Checklist de reglas SEP */}
      <div className="rounded-xl border border-border bg-card/60 p-3">
        <p className="mb-2 text-[11px] font-semibold uppercase tracking-wide text-slate-500">
          Guía de redacción (SEP)
        </p>
        <ul className="space-y-1.5">
          {reglas.map((r) => {
            const estado = vacio ? 'falta' : r.estado
            return (
              <li key={r.id} className="flex items-start gap-2 text-xs">
                <span className={`mt-0.5 font-bold ${COLOR_ESTADO[estado]}`} aria-hidden="true">
                  {ICONO_ESTADO[estado]}
                </span>
                <span className="leading-snug">
                  <span className="font-medium text-slate-700">{r.etiqueta}</span>
                  {!vacio && estado !== 'ok' && r.ayuda && (
                    <span className="block text-slate-500">{r.ayuda}</span>
                  )}
                </span>
              </li>
            )
          })}
        </ul>

        {/* Chips del/los tema(s) del plan: incluido (verde) o falta (ámbar) */}
        {temas.length > 0 && (
          <div className="mt-2.5 flex flex-wrap items-center gap-1.5">
            <span className="text-[11px] text-slate-400">Tema del plan:</span>
            {temas.map((t) => {
              const incluido = !vacio && tema.temasMencionados.includes(t)
              return (
                <span
                  key={t}
                  className={`rounded-full px-2 py-0.5 text-[11px] font-medium ${
                    incluido ? 'bg-success/10 text-success' : 'bg-amber-100 text-amber-700'
                  }`}
                  title={
                    incluido ? `"${t}" está en el objetivo` : `Falta nombrar "${t}" en el objetivo`
                  }
                >
                  {incluido ? '✓ ' : '○ '}
                  {t}
                </span>
              )
            })}
          </div>
        )}

        {/* Chips de las dimensiones detectadas */}
        <div className="mt-2.5 flex flex-wrap items-center gap-1.5">
          <span className="text-[11px] text-slate-400">Dimensiones:</span>
          {Object.keys(dimensiones).map((key) => {
            const etiqueta = ETIQUETAS_DIMENSION[key]
            const presente = !vacio && dimensiones[key]
            return (
              <span
                key={key}
                className={`rounded-full px-2 py-0.5 text-[11px] font-medium ${
                  presente ? 'bg-primary/10 text-primary' : 'bg-slate-100 text-slate-400'
                }`}
                title={
                  presente
                    ? `${etiqueta}: detectada`
                    : `${etiqueta}: no detectada — intégrala en el enunciado`
                }
              >
                {presente ? '✓ ' : ''}
                {etiqueta}
              </span>
            )
          })}
        </div>
      </div>
    </div>
  )
}
