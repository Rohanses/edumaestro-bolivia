import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'
import {
  RESULTADOS_LOGRO,
  avanceDeLogros,
  comoSeEvalua,
  fechaSugerida,
  itemsDeLogros,
  listaDeNivelacion,
  ponerLogro,
} from '../lib/evaluacionLogros.js'

const ddmm = (iso) => (iso ? `${iso.slice(8, 10)}/${iso.slice(5, 7)}` : '')
const SIGUIENTE = { '': 'L', L: 'P', P: 'N', N: '' }
const COLOR = {
  L: 'border-success bg-success text-white',
  P: 'border-accent bg-accent text-white',
  N: 'border-danger bg-danger text-white',
  '': 'border-border bg-card text-slate-400',
}
const DIMENSION = { hacer: 'Hacer', saber: 'Saber' }

/**
 * La evaluación de logros del trimestre (ver lib/evaluacionLogros.js): qué se
 * evalúa de los tres PDC, la planilla para marcar en el celular y la lista de
 * nivelación. No suma a la nota.
 */
export default function EvaluacionLogros({
  abierto,
  onCerrar,
  cursos = [],
  periodos = [],
  periodoInicial,
  planDe,
  fechasDe,
  demostracionDe = () => null,
  logros = {},
  onLogros,
  onDescargar,
  area = '',
  onFichasAutoevaluacion,
}) {
  const [cursoId, setCursoId] = useState(cursos[0]?.id ?? '')
  const [periodoId, setPeriodoId] = useState(periodoInicial ?? periodos.at(-1)?.id ?? '')
  const [descargando, setDescargando] = useState(false)
  const curso = cursos.find((c) => c.id === cursoId) ?? cursos[0]
  const periodo = periodos.find((p) => p.id === periodoId) ?? periodos[0]
  if (!curso || !periodo) return null

  const items = itemsDeLogros(planDe(curso, periodo))
  const demo = demostracionDe(curso, periodo)
  const fecha = fechaSugerida(fechasDe(curso, periodo), { demostracion: demo?.fecha })
  const delPeriodo = logros?.[curso.id]?.[periodo.id] ?? {}
  const avance = avanceDeLogros({ curso, items, delPeriodo, claveDe: claveEstudiante })
  const nivelar = listaDeNivelacion({ curso, items, delPeriodo, claveDe: claveEstudiante })

  const marcar = (clave, itemId) => {
    const actual = delPeriodo?.[clave]?.[itemId] ?? ''
    onLogros(
      ponerLogro(logros, {
        cursoId: curso.id,
        periodoId: periodo.id,
        clave,
        itemId,
        valor: SIGUIENTE[actual],
      }),
    )
  }
  const descargar = async () => {
    setDescargando(true)
    try {
      await onDescargar({ curso, periodo, items, fecha, conDemostracion: Boolean(demo) })
    } finally {
      setDescargando(false)
    }
  }

  return (
    <Modal
      open={abierto}
      onClose={onCerrar}
      title="🎯 Evaluación de logros del trimestre"
      size="lg"
    >
      <p className="text-xs text-slate-500">
        Al cerrar el trimestre: lo central de los tres PDC, para saber quién necesita nivelación. No
        suma puntos: la nota sale de los PDC y la autoevaluación, que se toma en la misma clase.
      </p>
      <div className="mt-3 flex flex-wrap gap-2">
        <select
          aria-label="Curso"
          value={curso.id}
          onChange={(e) => setCursoId(e.target.value)}
          className="rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm font-semibold"
        >
          {cursos.map((c) => (
            <option key={c.id} value={c.id}>
              {c.label}
            </option>
          ))}
        </select>
        <select
          aria-label="Trimestre"
          value={periodo.id}
          onChange={(e) => setPeriodoId(e.target.value)}
          className="rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm"
        >
          {periodos.map((p) => (
            <option key={p.id} value={p.id}>
              {p.label}
            </option>
          ))}
        </select>
      </div>

      {!items.length ? (
        <p className="mt-4 rounded-lg bg-accent-soft px-3 py-2 text-sm text-slate-700">
          Este trimestre no tiene PDC conectados en el cuaderno: conéctalos en «Mis PDC» y aquí
          aparecen sus criterios.
        </p>
      ) : (
        <>
          <div className="mt-3 rounded-xl border border-primary/30 bg-primary/5 p-3 text-xs text-slate-700">
            <p>
              <strong>Cuándo:</strong>{' '}
              {fecha
                ? `${ddmm(fecha)}, la última clase del trimestre`
                : 'la última clase del trimestre'}
              {demo ? ` · la parte práctica es la demostración del ${ddmm(demo.fecha)}` : ''}.
            </p>
            <ul className="mt-1.5 space-y-1">
              {items.map((it, i) => (
                <li key={it.id}>
                  <strong>P{i + 1}</strong> · PDC {it.pdc} · {DIMENSION[it.dimension]}: {it.texto}{' '}
                  <span className="text-slate-500">
                    — {comoSeEvalua(it, { conDemostracion: Boolean(demo), area })}
                  </span>
                </li>
              ))}
            </ul>
          </div>

          <p className="mt-3 text-xs text-slate-500">
            Toca para marcar: {RESULTADOS_LOGRO.map((r) => `${r.valor} ${r.etiqueta}`).join(' · ')}{' '}
            · en blanco. Evaluados: {avance.completos} de {avance.total}
            {avance.parciales ? ` · ${avance.parciales} a medias` : ''}.
          </p>
          <ul className="mt-2 max-h-[45vh] space-y-1.5 overflow-y-auto">
            {curso.students.map((s, n) => {
              const clave = claveEstudiante(s, curso)
              return (
                <li key={clave} className="rounded-lg border border-border bg-card px-2 py-1.5">
                  <p className="truncate text-xs font-medium text-slate-800">
                    {n + 1}. {s.name}
                  </p>
                  <div className="mt-1 flex flex-wrap gap-1">
                    {items.map((it, i) => {
                      const v = delPeriodo?.[clave]?.[it.id] ?? ''
                      return (
                        <button
                          key={it.id}
                          type="button"
                          aria-label={`${s.name}, P${i + 1}: ${v || 'sin marcar'}`}
                          onClick={() => marcar(clave, it.id)}
                          className={`h-8 w-12 rounded-md border text-[11px] font-bold ${COLOR[v]}`}
                        >
                          P{i + 1}
                          {v ? ` ${v}` : ''}
                        </button>
                      )
                    })}
                  </div>
                </li>
              )
            })}
          </ul>

          {nivelar.length ? (
            <div className="mt-3 rounded-xl border border-danger/30 bg-danger/5 p-3 text-xs text-slate-700">
              <p className="font-semibold text-danger">
                Nivelación: {nivelar.length} {nivelar.length === 1 ? 'estudiante' : 'estudiantes'}
              </p>
              <ul className="mt-1 space-y-0.5">
                {nivelar.map((x) => (
                  <li key={x.clave}>
                    {x.estudiante.name}:{' '}
                    {x.puntos.map((p) => `P${items.indexOf(p) + 1}`).join(', ')}
                  </li>
                ))}
              </ul>
            </div>
          ) : null}
        </>
      )}

      {/* La autoevaluación se toma en la misma clase (Reglamento, Art. 29). */}
      {onFichasAutoevaluacion ? (
        <p className="mt-3 text-xs text-slate-600">
          En la misma clase va la autoevaluación:{' '}
          <button
            type="button"
            onClick={() => onFichasAutoevaluacion(curso, periodo)}
            className="font-semibold text-primary underline"
          >
            fichas para imprimir (PDF)
          </button>
        </p>
      ) : null}
      <div className="mt-3 flex justify-end">
        <button
          type="button"
          disabled={!items.length || descargando}
          onClick={descargar}
          className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white disabled:opacity-50"
        >
          {descargando ? 'Preparando…' : 'Descargar la evaluación y la planilla (PDF)'}
        </button>
      </div>
    </Modal>
  )
}
