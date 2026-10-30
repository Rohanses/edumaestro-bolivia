import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { ESTILOS, ensayosDelProyecto } from '../lib/demostracion.js'

const ddmm = (iso) => (iso ? `${iso.slice(8, 10)}/${iso.slice(5, 7)}` : '')
const input = 'rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm'
const chip = (activo) =>
  `rounded-lg border px-3 py-2 text-sm font-medium ${
    activo ? 'border-primary bg-primary text-white' : 'border-border bg-card text-slate-700'
  }`

const nuevoProyecto = (cursos) => ({
  id: `p${Date.now().toString(36)}`,
  nombre: 'Demostración de fin de trimestre',
  fecha: '',
  cursoIds: cursos.map((c) => c.id),
  estilo: ESTILOS[0].id,
  minutos: 3,
  ensayos: 8,
  cancion: '',
})

/**
 * El proyecto de demostración (ver lib/demostracion.js): se elige la fecha, los
 * cursos, el estilo y cuánto dura, y la app reparte los 8 ensayos en las clases
 * de los dos meses previos y arma la coreografía con lo ya aprendido.
 */
export default function ProyectoDemostracion({
  abierto,
  onCerrar,
  cursos = [],
  fechasDe,
  proyectos = {},
  onProyectos,
  onDescargar,
}) {
  const lista = Object.values(proyectos ?? {})
  const [form, setForm] = useState(() => (lista.length ? null : nuevoProyecto(cursos)))
  const [descargando, setDescargando] = useState(false)

  const cambiar = (cambio) => setForm((f) => ({ ...f, ...cambio }))
  const guardar = (p) => onProyectos({ ...(proyectos ?? {}), [p.id]: p })
  const quitar = (id) => {
    const { [id]: _fuera, ...resto } = proyectos ?? {}
    onProyectos(resto)
  }
  const descargar = async (p) => {
    guardar(p)
    setDescargando(true)
    try {
      await onDescargar(p)
    } finally {
      setDescargando(false)
    }
  }

  const elegidos = form ? cursos.filter((c) => form.cursoIds.includes(c.id)) : []
  const listo = form && form.fecha && elegidos.length

  return (
    <Modal open={abierto} onClose={onCerrar} title="🎭 Proyecto de demostración" size="lg">
      <p className="text-xs text-slate-500">
        La demostración de fin de trimestre como producto de tu último PDC: la app reparte los
        ensayos en tus clases de los dos meses previos y arma la coreografía con lo que el curso ya
        aprendió, con una versión fácil de cada movimiento para que todos estén en escena.
      </p>

      {!form ? (
        <div className="mt-3 space-y-2">
          {lista.map((p) => (
            <div key={p.id} className="rounded-xl border border-border bg-card p-3">
              <p className="text-sm font-semibold text-slate-800">{p.nombre}</p>
              <p className="text-xs text-slate-500">
                {ddmm(p.fecha)} · {ESTILOS.find((e) => e.id === p.estilo)?.nombre} · {p.minutos} min
                ·{' '}
                {cursos
                  .filter((c) => p.cursoIds.includes(c.id))
                  .map((c) => c.label)
                  .join(', ')}
              </p>
              <div className="mt-2 flex flex-wrap gap-2">
                <button
                  type="button"
                  disabled={descargando}
                  onClick={() => descargar(p)}
                  className="rounded-lg bg-primary px-3 py-2 text-xs font-semibold text-white disabled:opacity-60"
                >
                  {descargando ? 'Preparando…' : 'Descargar el plan (PDF)'}
                </button>
                <button
                  type="button"
                  onClick={() => setForm(p)}
                  className="rounded-lg border border-border px-3 py-2 text-xs"
                >
                  Cambiar
                </button>
                <button
                  type="button"
                  onClick={() => quitar(p.id)}
                  className="px-1 text-xs font-medium text-danger hover:underline"
                >
                  Quitar
                </button>
              </div>
            </div>
          ))}
          <button
            type="button"
            onClick={() => setForm(nuevoProyecto(cursos))}
            className="w-full rounded-xl border-2 border-dashed border-border px-3 py-2 text-sm font-medium text-slate-600 hover:border-primary hover:text-primary"
          >
            + Otro proyecto
          </button>
        </div>
      ) : (
        <div className="mt-3 space-y-3">
          <label className="flex flex-col gap-1 text-xs text-slate-600">
            Nombre
            <input
              value={form.nombre}
              onChange={(e) => cambiar({ nombre: e.target.value })}
              className={input}
            />
          </label>
          <label className="flex flex-col gap-1 text-xs text-slate-600">
            Fecha de la demostración (último mes del trimestre)
            <input
              type="date"
              value={form.fecha}
              onChange={(e) => cambiar({ fecha: e.target.value })}
              className={input}
            />
          </label>

          <div>
            <p className="mb-1 text-xs text-slate-600">¿Qué cursos participan?</p>
            <div className="flex flex-wrap gap-1.5">
              {cursos.map((c) => {
                const activo = form.cursoIds.includes(c.id)
                return (
                  <button
                    key={c.id}
                    type="button"
                    aria-pressed={activo}
                    onClick={() =>
                      cambiar({
                        cursoIds: activo
                          ? form.cursoIds.filter((x) => x !== c.id)
                          : [...form.cursoIds, c.id],
                      })
                    }
                    className={chip(activo)}
                  >
                    {c.label}
                  </button>
                )
              })}
            </div>
          </div>

          <div>
            <p className="mb-1 text-xs text-slate-600">¿Con qué?</p>
            <div className="grid gap-1.5 sm:grid-cols-2">
              {ESTILOS.map((e) => (
                <button
                  key={e.id}
                  type="button"
                  aria-pressed={form.estilo === e.id}
                  onClick={() => cambiar({ estilo: e.id })}
                  className={`rounded-lg border px-3 py-2 text-left ${
                    form.estilo === e.id ? 'border-primary bg-primary/10' : 'border-border bg-card'
                  }`}
                >
                  <span className="block text-sm font-semibold text-slate-800">{e.nombre}</span>
                  <span className="block text-[11px] text-slate-500">{e.material}</span>
                </button>
              ))}
            </div>
          </div>

          <div className="flex flex-wrap items-end gap-3">
            <div>
              <p className="mb-1 text-xs text-slate-600">Duración por curso</p>
              <div className="flex gap-1.5">
                {[2, 3, 4].map((m) => (
                  <button
                    key={m}
                    type="button"
                    aria-pressed={form.minutos === m}
                    onClick={() => cambiar({ minutos: m })}
                    className={chip(form.minutos === m)}
                  >
                    {m} min
                  </button>
                ))}
              </div>
            </div>
            <label className="flex flex-col gap-1 text-xs text-slate-600">
              Clases de ensayo
              <input
                type="number"
                min="3"
                max="12"
                inputMode="numeric"
                value={form.ensayos}
                onChange={(e) =>
                  cambiar({ ensayos: Math.min(12, Math.max(3, Number(e.target.value) || 8)) })
                }
                className={`${input} w-20`}
              />
            </label>
          </div>
          <label className="flex flex-col gap-1 text-xs text-slate-600">
            Canción (opcional)
            <input
              value={form.cancion}
              onChange={(e) => cambiar({ cancion: e.target.value })}
              placeholder="Una de ritmo marcado; los ritmos bolivianos funcionan muy bien"
              className={input}
            />
          </label>

          {listo ? (
            <div className="rounded-xl border border-primary/30 bg-primary/5 p-3 text-xs text-slate-700">
              <p className="font-semibold">Los ensayos, en tus clases:</p>
              <ul className="mt-1 space-y-1">
                {elegidos.map((c) => {
                  const e = ensayosDelProyecto({
                    fechas: fechasDe(c),
                    fecha: form.fecha,
                    cuantos: form.ensayos,
                  })
                  return (
                    <li key={c.id}>
                      <strong>{c.label}:</strong>{' '}
                      {e.length
                        ? `${e.length} ${e.length === 1 ? 'clase' : 'clases'}: ${e.map((x) => ddmm(x.fecha)).join(', ')}`
                        : 'no hay clases en los dos meses antes de la fecha. Revisa sus días en «Mis clases».'}
                      {e.length && e.length < form.ensayos ? (
                        <span className="text-accent-strong">
                          {' '}
                          · menos de {form.ensayos}: el plan se reparte en éstas
                        </span>
                      ) : null}
                    </li>
                  )
                })}
              </ul>
            </div>
          ) : null}

          <div className="flex flex-wrap justify-between gap-2">
            <button
              type="button"
              onClick={() => setForm(lista.length ? null : nuevoProyecto(cursos))}
              className="rounded-lg border border-border px-3 py-2 text-sm"
            >
              {lista.length ? 'Volver' : 'Limpiar'}
            </button>
            <div className="flex gap-2">
              <button
                type="button"
                disabled={!listo}
                onClick={() => {
                  guardar(form)
                  setForm(null)
                }}
                className="rounded-lg border border-primary/40 px-3 py-2 text-sm font-semibold text-primary disabled:opacity-50"
              >
                Guardar
              </button>
              <button
                type="button"
                disabled={!listo || descargando}
                onClick={() => descargar(form)}
                className="rounded-lg bg-primary px-3 py-2 text-sm font-semibold text-white disabled:opacity-50"
              >
                {descargando ? 'Preparando…' : 'Descargar el plan (PDF)'}
              </button>
            </div>
          </div>
        </div>
      )}
    </Modal>
  )
}
