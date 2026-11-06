import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { mensajeParaFamilia, queHacer, DIAS_ATENDIDO } from '../lib/quienNecesitaAyuda.js'

const ICONO = { faltas: '📋', tareas: '📷', notas: '📊' }
const chip = (activo) =>
  `rounded-full px-3 py-1.5 text-sm ${activo ? 'bg-primary font-semibold text-white' : 'border border-border bg-card text-slate-700'}`
const ddmm = (iso) => `${iso.slice(8, 10)}/${iso.slice(5, 7)}`

/**
 * «¿Quién necesita ayuda?»: los estudiantes con faltas seguidas, tareas sin
 * presentar o un PDC bajo 51, en una lista por curso con el porqué, el aviso a
 * la familia y «Ya lo atendí». Las reglas están en lib/quienNecesitaAyuda.js.
 */
export default function AyudaCuaderno({
  abierto,
  onCerrar,
  cursos = [],
  calcular,
  periodo,
  maestro = '',
  area = '',
  onAtendido,
}) {
  const [cursoId, setCursoId] = useState(cursos[0]?.id ?? '')
  const [verAtendidos, setVerAtendidos] = useState(false)
  const curso = cursos.find((c) => c.id === cursoId) ?? cursos[0]
  if (!curso) return null
  const lista = calcular(curso)
  const pendientes = lista.filter((e) => !e.atendido)
  const atendidos = lista.filter((e) => e.atendido)
  const urgentes = pendientes.filter((e) => e.nivel === 'urgente').length

  return (
    <Modal open={abierto} onClose={onCerrar} title="🆘 ¿Quién necesita ayuda?" size="lg">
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
        <p className="text-sm text-slate-600">
          {periodo?.label ? `${periodo.label} · ` : ''}Faltas seguidas, tareas sin presentar y PDC con menos de 51, juntos.
        </p>

        {!pendientes.length ? (
          <p className="rounded-xl bg-success/10 px-3 py-2 text-sm text-success">
            ✓ {lista.length ? 'Ya atendiste a todos los de la lista.' : `Nadie en ${curso.label} necesita ayuda por ahora.`}
          </p>
        ) : (
          <p className="text-sm font-semibold text-slate-800">
            {pendientes.length} {pendientes.length === 1 ? 'estudiante' : 'estudiantes'}
            {urgentes ? ` · ${urgentes} ${urgentes === 1 ? 'urgente' : 'urgentes'}` : ''}
          </p>
        )}

        <ul className="space-y-2">
          {pendientes.map((e) => (
            <Tarjeta key={e.clave} e={e} curso={curso} maestro={maestro} area={area} onAtendido={onAtendido} />
          ))}
        </ul>

        {atendidos.length ? (
          <div>
            <button type="button" onClick={() => setVerAtendidos((v) => !v)} className="text-sm font-semibold text-primary">
              {verAtendidos ? '▾' : '▸'} Ya atendidos ({atendidos.length})
            </button>
            {verAtendidos ? (
              <ul className="mt-2 space-y-2">
                {atendidos.map((e) => (
                  <Tarjeta key={e.clave} e={e} curso={curso} maestro={maestro} area={area} onAtendido={onAtendido} />
                ))}
              </ul>
            ) : null}
          </div>
        ) : null}

        <p className="text-xs text-slate-500">
          «Ya lo atendí» lo quita de la lista por {DIAS_ATENDIDO} días. Si sigue igual, vuelve solo.
        </p>
      </div>
    </Modal>
  )
}

function Tarjeta({ e, curso, maestro, area, onAtendido }) {
  const urgente = e.nivel === 'urgente'
  const texto = mensajeParaFamilia({ estudiante: e, curso, maestro, area })
  return (
    <li className={`rounded-xl border p-3 ${urgente ? 'border-danger/40 bg-danger/5' : 'border-accent/40 bg-accent-soft/50'} ${e.atendido ? 'opacity-70' : ''}`}>
      <div className="flex items-start justify-between gap-2">
        <p className="font-semibold text-slate-800">{e.nombre}</p>
        <span className={`shrink-0 rounded-full px-2 py-0.5 text-xs font-semibold ${urgente ? 'bg-danger text-white' : 'bg-accent text-slate-800'}`}>
          {urgente ? 'Urgente' : 'Atención'}
        </span>
      </div>
      <ul className="mt-1 space-y-0.5">
        {e.senales.map((s) => (
          <li key={s.tipo} className="text-sm text-slate-700">
            {ICONO[s.tipo]} {s.texto}
          </li>
        ))}
      </ul>
      <p className="mt-1 text-xs text-slate-500">Sugerencia: {queHacer(e)}.</p>
      <div className="mt-2 flex flex-wrap gap-2">
        <a
          href={`https://wa.me/?text=${encodeURIComponent(texto)}`}
          target="_blank"
          rel="noopener noreferrer"
          className="rounded-lg bg-success px-3 py-1.5 text-xs font-semibold text-white"
        >
          💬 Avisar a la familia
        </a>
        {e.atendido ? (
          <button type="button" onClick={() => onAtendido(curso.id, e.clave, null)} className="rounded-lg border border-border bg-card px-3 py-1.5 text-xs font-semibold text-slate-700">
            Atendido el {ddmm(e.atendido)} · Volver a la lista
          </button>
        ) : (
          <button type="button" onClick={() => onAtendido(curso.id, e.clave, true)} className="rounded-lg border border-primary/40 bg-card px-3 py-1.5 text-xs font-semibold text-primary">
            ✓ Ya lo atendí
          </button>
        )}
      </div>
    </li>
  )
}
