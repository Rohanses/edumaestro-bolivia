import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { REGLA_SUGERENCIA, tipoDeObservacion } from '../lib/observacionesSer.js'

const chip = (activo) =>
  `rounded-full px-3 py-1.5 text-sm ${activo ? 'bg-primary font-semibold text-white' : 'border border-border bg-card text-slate-700'}`
const ddmm = (iso) => `${iso.slice(8, 10)}/${iso.slice(5, 7)}`

/**
 * Observaciones del Ser: lo que se anotó con 👁 en Pasar lista, por estudiante,
 * y la Participación que sugiere. El maestro la pone con un toque, sólo donde
 * está vacía (lib/observacionesSer.js).
 */
export default function ObservacionesSer({ abierto, onCerrar, cursos = [], periodo, resumen, onPonerSugeridas, onPasarLista }) {
  const [cursoId, setCursoId] = useState(cursos[0]?.id ?? '')
  const [abiertaDe, setAbiertaDe] = useState(null)
  const curso = cursos.find((c) => c.id === cursoId) ?? cursos[0]
  if (!curso) return null
  const filas = resumen(curso)
  const conObs = filas.filter((f) => f.lista.length)
  const vacias = filas.filter((f) => f.sugerida !== null && (f.escrita === null || f.escrita === undefined)).length

  return (
    <Modal open={abierto} onClose={onCerrar} title="👁 Observaciones del Ser" size="lg">
      <div className="space-y-3">
        {cursos.length > 1 ? (
          <div className="flex flex-wrap gap-1.5" role="group" aria-label="Curso">
            {cursos.map((c) => (
              <button key={c.id} type="button" aria-pressed={c.id === curso.id} onClick={() => setCursoId(c.id)} className={chip(c.id === curso.id)}>
                {c.label}
              </button>
            ))}
          </div>
        ) : null}

        {!conObs.length ? (
          <div className="rounded-xl border border-border bg-card p-3 text-sm text-slate-700">
            <p>Todavía no anotaste observaciones en {curso.label}{periodo?.label ? ` en el ${periodo.label}` : ''}.</p>
            <p className="mt-1">En <b>Pasar lista</b>, toca <b>👁</b> junto al nombre y elige lo que viste: 🤝 ayudó, 🙋 participó, ⚠️ no respetó turnos…</p>
            {onPasarLista ? (
              <button type="button" onClick={onPasarLista} className="mt-2 rounded-lg bg-primary px-3 py-1.5 text-sm font-semibold text-white">
                Ir a Pasar lista
              </button>
            ) : null}
          </div>
        ) : (
          <>
            <p className="text-sm text-slate-600">
              {periodo?.label ? `${periodo.label} · ` : ''}
              {conObs.length} de {filas.length} estudiantes con observaciones. Toca un nombre para ver el detalle.
            </p>
            <ul className="divide-y divide-slate-100 rounded-xl border border-border bg-card">
              {filas.map((f) => (
                <li key={f.clave} className="px-3 py-2">
                  <button type="button" onClick={() => setAbiertaDe((a) => (a === f.clave ? null : f.clave))} className="flex w-full items-center gap-2 text-left" aria-expanded={abiertaDe === f.clave}>
                    <span className="min-w-0 flex-1 text-sm text-slate-800">{f.nombre}</span>
                    {f.positivas ? <span className="text-xs font-semibold text-success">👍 {f.positivas}</span> : null}
                    {f.mejorar ? <span className="text-xs font-semibold text-danger">⚠️ {f.mejorar}</span> : null}
                    <span className="w-24 shrink-0 text-right text-xs text-slate-600">
                      {f.escrita !== null && f.escrita !== undefined ? `Puesta: ${f.escrita}` : f.sugerida !== null ? `Sugerida: ${f.sugerida}` : '—'}
                    </span>
                  </button>
                  {abiertaDe === f.clave && f.lista.length ? (
                    <ul className="mt-1 space-y-0.5 pl-2">
                      {f.lista.map((o, i) => {
                        const t = tipoDeObservacion(o.t)
                        return (
                          <li key={`${o.f}-${o.t}-${i}`} className="text-xs text-slate-600">
                            {ddmm(o.f)} · {t.icono} {t.texto}
                          </li>
                        )
                      })}
                    </ul>
                  ) : null}
                </li>
              ))}
            </ul>
            <p className="text-xs text-slate-500">Cómo se sugiere la Participación (sobre 10): {REGLA_SUGERENCIA}</p>
            <button
              type="button"
              disabled={!vacias}
              onClick={() => onPonerSugeridas(curso, filas)}
              className="w-full rounded-lg bg-success px-3 py-2 text-sm font-semibold text-white disabled:opacity-50"
            >
              {vacias ? `Poner la sugerida en Participación (${vacias} ${vacias === 1 ? 'casilla vacía' : 'casillas vacías'})` : 'Las Participaciones ya están puestas'}
            </button>
            <p className="text-xs text-slate-500">No cambia lo que ya escribiste. Después puedes corregirla en «Mi registro de papel».</p>
          </>
        )}
      </div>
    </Modal>
  )
}
