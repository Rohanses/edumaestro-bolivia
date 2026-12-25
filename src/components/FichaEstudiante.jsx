import { useMemo, useState } from 'react'
import Modal from './ui/Modal.jsx'
import { mensajeDeLaFicha } from '../lib/fichaEstudiante.js'

/**
 * «🧑‍🎓 Ficha del estudiante» (lib/fichaEstudiante.js): se elige el curso y el
 * nombre, y se ve todo junto. Desde ahí, WhatsApp a la familia o el PDF de una
 * hoja para la reunión.
 *
 * `fichaDe(curso, estudiante)` la arma la página, que tiene las notas y el
 * calendario; aquí sólo se muestra.
 */
const sinTildes = (s) =>
  String(s ?? '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')

function Numero({ valor, etiqueta, alerta = false }) {
  return (
    <div className="rounded-xl border border-border bg-card px-2 py-2 text-center">
      <span className={`block text-xl font-extrabold tabular-nums ${alerta ? 'text-danger' : 'text-slate-800'}`}>{valor}</span>
      <span className="block text-[11px] leading-tight text-slate-500">{etiqueta}</span>
    </div>
  )
}

function Ficha({ ficha, maestro, area, onPdf, onVolver }) {
  const a = ficha.asistencia
  const t = ficha.tareas
  const mensaje = mensajeDeLaFicha(ficha, { maestro, area })
  return (
    <div className="space-y-4 text-sm text-slate-700">
      <div className="flex items-start justify-between gap-2">
        <div>
          <p className="text-base font-bold text-slate-900">{ficha.nombre}</p>
          <p className="text-xs text-slate-500">
            {ficha.curso}
            {ficha.necesidad ? ` · 🧩 ${ficha.necesidad}` : ''}
          </p>
        </div>
        <button type="button" onClick={onVolver} className="shrink-0 text-xs font-semibold text-primary underline">
          ← Otro estudiante
        </button>
      </div>

      <section aria-label="Asistencia">
        <h3 className="mb-1.5 text-xs font-bold uppercase tracking-wider text-slate-500">Asistencia</h3>
        {a.clases ? (
          <div className="grid grid-cols-4 gap-1.5">
            <Numero valor={a.pct === null ? '—' : `${a.pct}%`} etiqueta="asistencia" alerta={a.pct !== null && a.pct < 80} />
            <Numero valor={a.F} etiqueta="faltas" alerta={a.F >= 3} />
            <Numero valor={a.R} etiqueta="atrasos" />
            <Numero valor={a.L} etiqueta="licencias" />
          </div>
        ) : (
          <p className="text-xs text-slate-500">Todavía no pasaste lista con este estudiante.</p>
        )}
      </section>

      <section aria-label="Tareas">
        <h3 className="mb-1.5 text-xs font-bold uppercase tracking-wider text-slate-500">Tareas y trabajos</h3>
        {t.total ? (
          <>
            <div className="grid grid-cols-3 gap-1.5">
              <Numero valor={`${t.entrego}/${t.total}`} etiqueta="entregó" />
              <Numero valor={t.enProceso} etiqueta="en proceso" />
              <Numero valor={t.noPresento} etiqueta="no presentó" alerta={t.noPresento >= 2} />
            </div>
            {t.pendientes.length ? (
              <p className="mt-1.5 text-xs text-slate-600">
                Pendiente: {t.pendientes.map((p) => `«${p.titulo}»`).join(', ')}
              </p>
            ) : null}
          </>
        ) : (
          <p className="text-xs text-slate-500">Todavía no hay tareas registradas.</p>
        )}
      </section>

      <section aria-label="Notas">
        <h3 className="mb-1.5 text-xs font-bold uppercase tracking-wider text-slate-500">Notas por trimestre</h3>
        <ul className="divide-y divide-border rounded-xl border border-border bg-card">
          {ficha.notas.map((n) => (
            <li key={n.id} className="flex items-center justify-between gap-2 px-3 py-2">
              <span className="text-slate-700">{n.label}</span>
              {n.nota === null ? (
                <span className="text-xs text-slate-400">sin nota</span>
              ) : (
                <span className={`font-bold tabular-nums ${n.nota < 51 ? 'text-danger' : 'text-slate-900'}`}>
                  {n.nota}
                  {n.valoracion ? <span className="ml-1 text-xs font-medium text-slate-500">· {n.valoracion}</span> : null}
                </span>
              )}
            </li>
          ))}
        </ul>
      </section>

      {ficha.observaciones.resumen.length ? (
        <section aria-label="Observaciones del Ser">
          <h3 className="mb-1.5 text-xs font-bold uppercase tracking-wider text-slate-500">Observaciones del Ser</h3>
          <ul className="flex flex-wrap gap-1.5">
            {ficha.observaciones.resumen.map((o) => (
              <li
                key={o.id}
                className={`rounded-full px-2.5 py-1 text-xs ${o.positiva ? 'bg-success/10 text-success' : 'bg-danger/10 text-danger'}`}
              >
                {o.icono} {o.texto} · {o.veces}
              </li>
            ))}
          </ul>
        </section>
      ) : null}

      <div className="grid grid-cols-2 gap-2 pt-1">
        <a
          href={`https://wa.me/?text=${encodeURIComponent(mensaje)}`}
          target="_blank"
          rel="noreferrer"
          className="rounded-lg bg-success px-3 py-2.5 text-center text-sm font-semibold text-white"
        >
          💬 Enviar a la familia
        </a>
        <button
          type="button"
          onClick={onPdf}
          className="rounded-lg border border-primary/40 px-3 py-2.5 text-sm font-semibold text-primary hover:bg-primary/10"
        >
          📄 PDF de una hoja
        </button>
      </div>
      <p className="text-[11px] text-slate-500">
        El mensaje no lleva notas exactas, porque se reenvía. El PDF sí, para entregarlo en mano.
      </p>
    </div>
  )
}

export default function FichaEstudiante({ abierto, cursos = [], cursoInicial, fichaDe, maestro, area, onPdf, onCerrar }) {
  const [cursoId, setCursoId] = useState(cursoInicial ?? cursos[0]?.id ?? '')
  const [busqueda, setBusqueda] = useState('')
  const [elegido, setElegido] = useState(null)
  const curso = cursos.find((c) => c.id === cursoId) ?? cursos[0]
  const estudiantes = useMemo(() => {
    const palabras = sinTildes(busqueda).split(/\s+/).filter(Boolean)
    return (curso?.students ?? [])
      .map((s, i) => ({ s, i }))
      .filter(({ s }) => palabras.every((p) => sinTildes(s.name).includes(p)))
  }, [curso, busqueda])
  const ficha = elegido !== null && curso ? fichaDe(curso, curso.students[elegido]) : null

  return (
    <Modal open={abierto} onClose={onCerrar} title="🧑‍🎓 Ficha del estudiante" size="md">
      {ficha ? (
        <Ficha ficha={ficha} maestro={maestro} area={area} onPdf={() => onPdf?.(ficha)} onVolver={() => setElegido(null)} />
      ) : (
        <div className="space-y-3">
          <p className="text-xs text-slate-500">
            Su asistencia, sus tareas, sus notas y lo que anotaste del Ser, juntos. Para la reunión con su familia.
          </p>
          {cursos.length > 1 ? (
            <div className="flex flex-wrap gap-1.5" role="group" aria-label="Curso">
              {cursos.map((c) => (
                <button
                  key={c.id}
                  type="button"
                  aria-pressed={c.id === curso?.id}
                  onClick={() => {
                    setCursoId(c.id)
                    setElegido(null)
                  }}
                  className={
                    c.id === curso?.id
                      ? 'rounded-full bg-primary px-3 py-1.5 text-xs font-semibold text-white'
                      : 'rounded-full border border-slate-300 bg-card px-3 py-1.5 text-xs text-slate-700 hover:border-primary'
                  }
                >
                  {c.label}
                </button>
              ))}
            </div>
          ) : null}
          <input
            type="search"
            aria-label="Buscar estudiante"
            placeholder="Buscar por nombre…"
            value={busqueda}
            onChange={(event) => setBusqueda(event.target.value)}
            className="w-full rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm"
          />
          <ul className="max-h-[50vh] divide-y divide-border overflow-y-auto rounded-xl border border-border bg-card">
            {estudiantes.map(({ s, i }) => (
              <li key={`${s.name}-${i}`}>
                <button
                  type="button"
                  onClick={() => setElegido(i)}
                  className="flex w-full items-center gap-2 px-3 py-2.5 text-left text-sm hover:bg-primary/5"
                >
                  <span className="w-6 text-right text-xs tabular-nums text-slate-400">{i + 1}</span>
                  <span className="min-w-0 flex-1 truncate text-slate-800">{s.name}</span>
                  <span className="text-slate-400" aria-hidden="true">
                    ›
                  </span>
                </button>
              </li>
            ))}
            {!estudiantes.length ? <li className="px-3 py-3 text-xs text-slate-500">Nadie con ese nombre en {curso?.label}.</li> : null}
          </ul>
        </div>
      )}
    </Modal>
  )
}
