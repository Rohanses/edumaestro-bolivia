import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { aISO } from '../lib/calendarioEscolar.js'
import { porcentajesDelCurso, rangosDelPanel } from '../lib/porcentajesCuaderno.js'

const ddmm = (iso) => `${iso.slice(8, 10)}/${iso.slice(5, 7)}`
const texto = (n) => (n === null || n === undefined ? '—' : `${n}%`)
const chip = (activo) =>
  `rounded-full px-3 py-1.5 text-sm ${activo ? 'bg-primary font-semibold text-white' : 'border border-border bg-card text-slate-700'}`

/**
 * El panel de porcentajes (pedido del dueño, 30-10-2026): asistencia, entregas
 * de tareas y fotos de un curso en un mes o un trimestre. Las cuentas y sus
 * reglas están en lib/porcentajesCuaderno.js.
 */
export default function PorcentajesCuaderno({
  abierto,
  onCerrar,
  cursos = [],
  fechasPorCurso = {},
  periodos = [],
  marcas = {},
  notas = {},
  trabajos = {},
  diasSinClases = {},
  fotosPorTrabajo = {},
}) {
  const [cursoId, setCursoId] = useState(cursos[0]?.id ?? '')
  const curso = cursos.find((c) => c.id === cursoId) ?? cursos[0]
  const hoy = aISO(new Date())
  const fechas = fechasPorCurso[curso?.id] ?? []
  // Los meses que ya pasaron (o el de hoy): un mes que todavía no empieza da todo «—».
  const pasadas = fechas.filter((f) => f <= hoy)
  const deTrabajos = (trabajos?.[curso?.id] ?? []).map((t) => t.fecha)
  const rangos = rangosDelPanel({ fechas: [...(pasadas.length ? pasadas : fechas), ...deTrabajos], periodos })
  const [rangoId, setRangoId] = useState(null)
  const rango = rangos.find((r) => r.id === rangoId) ?? rangos[0]

  if (!curso) return null
  const r = porcentajesDelCurso({
    curso,
    fechas,
    rango: rango ?? {},
    marcasCurso: marcas?.[curso.id],
    diasSinClases,
    trabajosCurso: trabajos?.[curso.id] ?? [],
    notasCurso: notas?.[curso.id],
    fotosPorTrabajo,
  })
  const e = r.entregas

  return (
    <Modal open={abierto} onClose={onCerrar} title="📈 Panel de porcentajes" size="lg">
      <div className="space-y-3">
        <div className="flex flex-wrap gap-1.5" role="group" aria-label="Curso">
          {cursos.map((c) => (
            <button key={c.id} type="button" aria-pressed={c.id === curso.id} onClick={() => setCursoId(c.id)} className={chip(c.id === curso.id)}>
              {c.label}
            </button>
          ))}
        </div>
        {rangos.length ? (
          <div className="flex flex-wrap gap-1.5" role="group" aria-label="Periodo">
            {rangos.map((x) => (
              <button key={x.id} type="button" aria-pressed={x.id === rango?.id} onClick={() => setRangoId(x.id)} className={chip(x.id === rango?.id)}>
                {x.etiqueta}
              </button>
            ))}
          </div>
        ) : null}

        <div className="grid grid-cols-3 gap-2">
          {[
            ['Asistencia', r.asistencia.pct, 'text-primary'],
            ['Tareas completas', e.pctS, 'text-success'],
            ['Con foto', r.fotos.pct, 'text-slate-700'],
          ].map(([etiqueta, valor, color]) => (
            <div key={etiqueta} className="rounded-xl border border-border bg-card p-3">
              <p className={`text-2xl font-extrabold ${color}`}>{texto(valor)}</p>
              <p className="text-xs text-slate-600">{etiqueta}</p>
            </div>
          ))}
        </div>

        <div className="rounded-xl border border-border bg-card p-3">
          <p className="text-sm font-semibold text-slate-800">
            Entregas · {e.trabajos} {e.trabajos === 1 ? 'tarea' : 'tareas'}
          </p>
          {e.marcadas ? (
            <>
              <div className="mt-2 flex h-3 overflow-hidden rounded-full" aria-hidden="true">
                <div className="bg-success" style={{ width: `${e.pctS}%` }} />
                <div className="bg-amber-500" style={{ width: `${e.pctP}%` }} />
                <div className="bg-danger" style={{ width: `${e.pctN}%` }} />
              </div>
              <p className="mt-2 flex flex-wrap gap-x-3 text-xs text-slate-700">
                <span><b>{e.pctS}%</b> sí entregó ({e.S})</span>
                <span><b>{e.pctP}%</b> en proceso ({e.P})</span>
                <span><b>{e.pctN}%</b> no presentó ({e.N})</span>
              </p>
            </>
          ) : (
            <p className="mt-1 text-xs text-slate-500">
              Sin entregas marcadas en este periodo. Cuentan las tareas que registras en «Trabajo o
              presentación» con «Entregó o no».
            </p>
          )}
        </div>

        {r.porTrabajo.length ? (
          <div className="rounded-xl border border-border bg-card p-3">
            <p className="text-sm font-semibold text-slate-800">Por tarea</p>
            <ul className="mt-2 space-y-2">
              {r.porTrabajo.map((t) => (
                <li key={t.id}>
                  <div className="flex justify-between gap-2 text-xs text-slate-700">
                    <span className="min-w-0 truncate">
                      {t.titulo} · {ddmm(t.fecha)}
                      {t.fotos ? ` · 📷 ${t.fotos}` : ''}
                    </span>
                    <b>{texto(t.pct)}</b>
                  </div>
                  <div className="mt-1 h-1.5 rounded-full bg-slate-200">
                    <div className={`h-1.5 rounded-full ${t.pct >= 50 ? 'bg-success' : 'bg-amber-500'}`} style={{ width: `${t.pct ?? 0}%` }} />
                  </div>
                </li>
              ))}
            </ul>
          </div>
        ) : null}

        <div className="rounded-xl border border-border bg-card p-3">
          <p className="text-sm font-semibold text-slate-800">Necesitan apoyo · menos de 50% de entregas</p>
          {r.apoyo.length ? (
            <ul className="mt-2 space-y-1">
              {r.apoyo.map((x) => (
                <li key={x.clave} className="flex justify-between gap-2 text-sm">
                  <span className="min-w-0 text-slate-800">{x.nombre}</span>
                  <span className="shrink-0 font-semibold text-danger">
                    {x.completas} de {x.marcadas} · {x.pct}%
                  </span>
                </li>
              ))}
            </ul>
          ) : (
            <p className="mt-1 text-xs text-slate-500">Nadie por debajo de la mitad en este periodo.</p>
          )}
        </div>

        <p className="text-xs text-slate-500">
          Asistencia: A y R sobre A, R y F. La licencia (L) y los días sin clases no la bajan. En
          blanco no cuenta como «No». Los porcentajes salen de lo que marcaste en este equipo, sin
          internet.
        </p>
      </div>
    </Modal>
  )
}
