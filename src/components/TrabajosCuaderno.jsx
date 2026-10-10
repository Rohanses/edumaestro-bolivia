import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { useToast } from './ui/Toast.jsx'
import { aISO } from '../lib/calendarioEscolar.js'
import {
  DIMENSIONES_TRABAJO,
  MEDICIONES_TRABAJO,
  agregarTrabajo,
  calificados,
  quitarTrabajo,
} from '../lib/trabajosCuaderno.js'
import { crearPrueba, quitarLecturas } from '../lib/pruebasBurbujas.js'

const ddmm = (iso) => (iso ? `${iso.slice(8, 10)}/${iso.slice(5, 7)}` : '')
const DIAS = ['dom', 'lun', 'mar', 'mié', 'jue', 'vie', 'sáb']
const conDia = (iso) => `${DIAS[new Date(`${iso}T12:00:00`).getDay()]} ${ddmm(iso)}`
const input = 'rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm'
const pastilla = (activa) =>
  `rounded-lg border px-2 py-2 text-left text-xs ${
    activa
      ? 'border-primary bg-primary/10 text-slate-800'
      : 'border-border bg-card text-slate-600 hover:border-primary/50'
  }`

/**
 * Registrar un trabajo o presentación calificado a mano y pasar sus notas (ver
 * lib/trabajosCuaderno.js). Al guardar se abre directo la lista para
 * calificarlo, con la misma pantalla de «Evaluar la clase».
 */
export default function TrabajosCuaderno({
  abierto,
  onCerrar,
  cursos = [],
  fechasDe,
  trabajos = {},
  onTrabajos,
  notas = {},
  onNotas,
  onCalificar,
  fechaConPdc,
  lecturas = {},
  onLecturas,
  onAbrirPrueba,
}) {
  const { toast, confirmar } = useToast()
  const [cursoId, setCursoId] = useState(cursos[0]?.id ?? '')
  const curso = cursos.find((c) => c.id === cursoId) ?? cursos[0]
  const hoy = aISO(new Date())
  const fechas = curso ? (fechasDe?.(curso) ?? []) : []
  // Por defecto, la última clase que ya pasó: el trabajo se presentó.
  const ultima = [...fechas].reverse().find((f) => f <= hoy) ?? fechas[0] ?? ''
  const [form, setForm] = useState({
    titulo: '',
    fecha: '',
    dimension: 'hacer',
    medicion: 'puntaje',
    sobre: '20',
  })
  if (!curso) return null
  const lista = [...(trabajos?.[curso.id] ?? [])].sort((a, b) => b.fecha.localeCompare(a.fecha))
  const fecha = form.fecha || ultima

  const guardar = () => {
    const r = agregarTrabajo(trabajos, curso.id, { ...form, fecha })
    if (!r) {
      toast('Ponle un nombre al trabajo y elige la fecha.', 'error')
      return
    }
    onTrabajos(r.trabajos)
    setForm((f) => ({ ...f, titulo: '', fecha: '' }))
    onCalificar(curso.id, fecha, `trabajo:${r.id}`)
  }

  // Una prueba escrita con hoja de burbujas: nace como trabajo de Saber y se
  // abre en su propia pantalla para poner la clave (lib/pruebasBurbujas.js).
  const nuevaPrueba = () => {
    const r = crearPrueba(trabajos, curso.id, { titulo: form.titulo, fecha })
    if (!r) {
      toast('Ponle un nombre a la prueba y elige la fecha.', 'error')
      return
    }
    onTrabajos(r.trabajos)
    setForm((f) => ({ ...f, titulo: '', fecha: '' }))
    onAbrirPrueba?.(curso.id, r.id)
  }

  const quitar = async (t) => {
    const ok = await confirmar({
      titulo: 'Quitar el trabajo',
      mensaje: `Se borra «${t.titulo}» y las notas que le pusiste.`,
      textoConfirmar: 'Quitar',
      peligro: true,
    })
    if (!ok) return
    const r = quitarTrabajo({ trabajos, notas }, curso.id, t.id)
    onTrabajos(r.trabajos)
    onNotas(r.notas)
    if (t.prueba) onLecturas?.(quitarLecturas(lecturas, curso.id, t.id))
  }

  return (
    <Modal open={abierto} onClose={onCerrar} title="📁 Trabajos y presentaciones" size="lg">
      <p className="text-xs text-slate-500">
        Lo que calificaste a mano: exposiciones, maquetas, trabajos prácticos. Cuenta en el criterio
        del PDC de la clase de esa fecha, como cualquier nota.
      </p>

      <select
        aria-label="Curso"
        value={curso.id}
        onChange={(event) => {
          setCursoId(event.target.value)
          setForm((f) => ({ ...f, fecha: '' }))
        }}
        className={`${input} mt-3 font-semibold`}
      >
        {cursos.map((c) => (
          <option key={c.id} value={c.id}>
            {c.label}
          </option>
        ))}
      </select>

      <div className="mt-3 space-y-2 rounded-xl border border-primary/40 bg-primary/5 p-3">
        <p className="text-sm font-semibold text-slate-800">Nuevo trabajo</p>
        <input
          aria-label="Nombre del trabajo"
          placeholder="¿Qué presentaron? Ej. Exposición: el ciclo del agua"
          value={form.titulo}
          onChange={(event) => setForm({ ...form, titulo: event.target.value })}
          className={`${input} w-full`}
        />
        <label className="flex flex-col gap-1 text-xs text-slate-600">
          Clase en que lo presentaron
          {fechas.length === 0 ? (
            // Sin calendario todavía: la fecha a mano. Cuenta en el registro
            // cuando esa fecha sea una clase con su PDC.
            <input
              type="date"
              value={fecha}
              onChange={(event) => setForm({ ...form, fecha: event.target.value })}
              className={input}
            />
          ) : (
            <select
              value={fecha}
              onChange={(event) => setForm({ ...form, fecha: event.target.value })}
              className={input}
            >
              {[...fechas].reverse().map((f) => (
                <option key={f} value={f}>
                  {conDia(f)}
                  {f === hoy ? ' · hoy' : f > hoy ? ' · próxima' : ''}
                </option>
              ))}
            </select>
          )}
        </label>
        {fecha && fechaConPdc && !fechaConPdc(curso, fecha) ? (
          <p className="rounded-lg bg-accent-soft px-2 py-1.5 text-xs text-slate-700">
            Esa clase no tiene PDC conectado: la nota se guarda, pero cuenta en el registro cuando
            conectes su PDC (Preparar y exportar → paso 3).
          </p>
        ) : null}
        <div className="grid gap-1.5 sm:grid-cols-3" role="group" aria-label="Dimensión">
          {DIMENSIONES_TRABAJO.map((d) => (
            <button
              key={d.valor}
              type="button"
              aria-pressed={form.dimension === d.valor}
              onClick={() => setForm({ ...form, dimension: d.valor })}
              className={pastilla(form.dimension === d.valor)}
            >
              <span className="block font-semibold">{d.etiqueta}</span>
              <span className="block text-[11px] text-slate-500">{d.ayuda}</span>
            </button>
          ))}
        </div>
        <div className="grid grid-cols-2 gap-1.5" role="group" aria-label="Cómo se califica">
          {MEDICIONES_TRABAJO.map((m) => (
            <button
              key={m.valor}
              type="button"
              aria-pressed={form.medicion === m.valor}
              onClick={() => setForm({ ...form, medicion: m.valor })}
              className={pastilla(form.medicion === m.valor)}
            >
              <span className="block font-semibold">{m.etiqueta}</span>
              <span className="block text-[11px] text-slate-500">{m.ayuda}</span>
            </button>
          ))}
        </div>
        {form.medicion === 'puntaje' ? (
          <label className="flex items-center gap-2 text-sm text-slate-700">
            Sobre
            <input
              type="number"
              min="1"
              inputMode="numeric"
              value={form.sobre}
              onChange={(event) =>
                setForm({ ...form, sobre: event.target.value.replace(/\D/g, '') })
              }
              className={`${input} w-20 text-center`}
            />
            puntos
          </label>
        ) : null}
        <button
          type="button"
          onClick={guardar}
          className="w-full rounded-xl bg-primary px-4 py-2.5 text-sm font-semibold text-white hover:bg-primary/90"
        >
          Guardar y calificar →
        </button>
        {onAbrirPrueba ? (
          <button
            type="button"
            onClick={nuevaPrueba}
            className="w-full rounded-xl border border-primary/40 bg-card px-4 py-2.5 text-sm font-semibold text-primary"
          >
            🫧 Es una prueba escrita: calificarla con hoja de burbujas
          </button>
        ) : null}
      </div>

      {lista.length ? (
        <ul className="mt-4 divide-y divide-border rounded-xl border border-border">
          {lista.map((t) => {
            const n = calificados(notas, curso.id, t)
            return (
              <li key={t.id} className="flex flex-wrap items-center gap-2 px-3 py-2">
                <div className="min-w-0 flex-1">
                  <p className="text-sm font-medium text-slate-800">{t.titulo}</p>
                  <p className="text-xs text-slate-500">
                    {conDia(t.fecha)} · {t.dimension.toUpperCase()} ·{' '}
                    {t.medicion === 'puntaje' ? `sobre ${t.sobre}` : 'entregó sí/no'} · {n} de{' '}
                    {curso.students.length} calificados
                  </p>
                </div>
                {t.prueba && onAbrirPrueba ? (
                  <button
                    type="button"
                    onClick={() => onAbrirPrueba(curso.id, t.id)}
                    className="rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-white"
                  >
                    🫧 Hoja de burbujas
                  </button>
                ) : null}
                <button
                  type="button"
                  onClick={() => onCalificar(curso.id, t.fecha, `trabajo:${t.id}`)}
                  className="rounded-lg border border-primary/40 px-3 py-1.5 text-xs font-semibold text-primary"
                >
                  {n ? 'Ver notas' : 'Calificar'}
                </button>
                <button
                  type="button"
                  onClick={() => quitar(t)}
                  className="px-1 text-xs text-danger hover:underline"
                >
                  Quitar
                </button>
              </li>
            )
          })}
        </ul>
      ) : null}
    </Modal>
  )
}
