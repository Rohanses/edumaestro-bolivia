import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { useToast } from './ui/Toast.jsx'
import FotosTrabajo from './FotosTrabajo.jsx'
import CalificarRubrica from './CalificarRubrica.jsx'
import { aISO } from '../lib/calendarioEscolar.js'
import {
  DIMENSIONES_TRABAJO,
  MEDICIONES_TRABAJO,
  agregarTrabajo,
  calificados,
  ponerRecordatorio,
  quitarTrabajo,
  recordatoriosDe,
} from '../lib/trabajosCuaderno.js'
import { crearPrueba, quitarLecturas } from '../lib/pruebasBurbujas.js'
import { datosEscritura, escrituraRegistrada } from '../lib/sentido/cierreEnCuaderno.js'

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
 * «📷 Tareas y fotos»: las tareas, trabajos y presentaciones de un curso, y una
 * nueva con un solo dato, el nombre (ver lib/trabajosCuaderno.js).
 *
 * POR QUÉ (31-10-2026). El dueño probó las fotos de tareas y no las encontró: el
 * 📷 aparecía recién después de crear la tarea y «Guardar y calificar» sacaba de
 * esta ventana. Ahora al guardar se abre la tarea misma, donde se marca quién
 * entregó y se saca la foto en la misma fila (components/FotosTrabajo.jsx), y
 * se llega también desde cada clase de «Hoy en clase» con el curso ya elegido.
 */
export default function TrabajosCuaderno({
  abierto,
  onCerrar,
  cursos = [],
  cursoInicial = '',
  fechasDe,
  trabajos = {},
  onTrabajos,
  notas = {},
  onNotas,
  onCalificar,
  fechaConPdc,
  cierreDe,
  userId = null,
  fotosPorTrabajo = {},
  onFotos,
  lecturas = {},
  onLecturas,
  onAbrirPrueba,
  periodos = [],
  onDescargarRespaldo,
}) {
  const { toast, confirmar } = useToast()
  const [rubricaDe, setRubricaDe] = useState(null)
  const [cursoId, setCursoId] = useState(cursoInicial || cursos[0]?.id || '')
  const curso = cursos.find((c) => c.id === cursoId) ?? cursos[0]
  const hoy = aISO(new Date())
  const fechas = curso ? (fechasDe?.(curso) ?? []) : []
  // Por defecto hoy si hay clase; si no, la última clase que ya pasó.
  const ultima = fechas.includes(hoy)
    ? hoy
    : ([...fechas].reverse().find((f) => f <= hoy) ?? fechas[0] ?? (fechas.length ? '' : hoy))
  // La tarea abierta: esa pantalla reemplaza a ésta.
  const [fotosDe, setFotosDe] = useState(null)
  const [masOpciones, setMasOpciones] = useState(false)
  const [form, setForm] = useState({
    titulo: '',
    fecha: '',
    dimension: 'hacer',
    medicion: 'entrega',
    sobre: '20',
  })
  if (!curso) return null
  const lista = [...(trabajos?.[curso.id] ?? [])].sort((a, b) => b.fecha.localeCompare(a.fecha))
  const fecha = form.fecha || ultima

  const guardar = () => {
    const r = agregarTrabajo(trabajos, curso.id, { ...form, fecha })
    if (!r) {
      toast('Ponle un nombre a la tarea.', 'error')
      return
    }
    onTrabajos(r.trabajos)
    setForm((f) => ({ ...f, titulo: '', fecha: '' }))
    setMasOpciones(false)
    setFotosDe(r.id)
  }

  // La escritura «Y a mí, ¿para qué me sirve?» del PDC de esa clase: un
  // trabajo de Ser «entregó o no», con un toque (lib/sentido/cierreEnCuaderno.js).
  const cierre = fecha && cierreDe ? cierreDe(curso, fecha) : null
  const ofrecerEscritura = cierre && !escrituraRegistrada(trabajos, curso.id, fecha)
  const registrarEscritura = () => {
    const r = agregarTrabajo(trabajos, curso.id, datosEscritura({ fecha, tema: cierre.tema }))
    if (!r) return
    onTrabajos(r.trabajos)
    setFotosDe(r.id)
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
    setMasOpciones(false)
    onAbrirPrueba?.(curso.id, r.id)
  }

  const quitar = async (t) => {
    const ok = await confirmar({
      titulo: 'Quitar la tarea',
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

  if (rubricaDe && curso) {
    const conRubrica = lista.find((t) => t.id === rubricaDe)
    if (conRubrica)
      return (
        <CalificarRubrica
          abierto
          onCerrar={() => setRubricaDe(null)}
          curso={curso}
          trabajo={conRubrica}
          trabajos={trabajos}
          onTrabajos={onTrabajos}
          notas={notas}
          onNotas={onNotas}
          config={{}}
        />
      )
  }
  if (fotosDe) {
    const trabajo = lista.find((t) => t.id === fotosDe)
    if (trabajo)
      return (
        <FotosTrabajo
          abierto
          onCerrar={() => setFotosDe(null)}
          userId={userId}
          curso={curso}
          trabajo={trabajo}
          notas={notas}
          onNotas={onNotas}
          onCalificar={onCalificar}
          cursos={cursos}
          trabajos={trabajos}
          onCambio={onFotos}
          onRecordatorio={(clave, texto) =>
            onTrabajos(ponerRecordatorio(trabajos, curso.id, trabajo.id, clave, texto))
          }
        />
      )
  }

  return (
    <Modal open={abierto} onClose={onCerrar} title="📷 Tareas y fotos" size="lg">
      <p className="text-xs text-slate-500">
        Tareas, exposiciones y maquetas: marca quién entregó y saca la foto de cada trabajo. Cuenta
        en el criterio del PDC de la clase de esa fecha, como cualquier nota.
      </p>

      {cursos.length > 1 ? (
        <select
          aria-label="Curso"
          value={curso.id}
          onChange={(event) => {
            setCursoId(event.target.value)
            setForm((f) => ({ ...f, fecha: '' }))
          }}
          className={`${input} mt-3 w-full font-semibold`}
        >
          {cursos.map((c) => (
            <option key={c.id} value={c.id}>
              {c.label}
            </option>
          ))}
        </select>
      ) : (
        <p className="mt-3 text-sm font-semibold text-slate-800">{curso.label}</p>
      )}

      {ofrecerEscritura ? (
        <div className="mt-3 space-y-2 rounded-xl border border-primary/30 bg-accent-soft p-3">
          <p className="text-sm font-bold text-slate-800">
            💡 El PDC de esta clase cierra con «Y a mí, ¿para qué me sirve?»
          </p>
          <p className="text-xs text-slate-600">
            Cada estudiante escribe 5 minutos en su cuaderno: {cierre.pregunta}
          </p>
          <button
            type="button"
            onClick={registrarEscritura}
            className="w-full rounded-xl bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary/90"
          >
            Registrar la escritura (SER · entregó Sí · En proceso · No) →
          </button>
        </div>
      ) : null}

      <div className="mt-3 space-y-2 rounded-xl border-2 border-dashed border-primary/50 bg-primary/5 p-3">
        <p className="text-sm font-bold text-primary">
          ➕ Nueva tarea {fecha === hoy ? 'de hoy' : `del ${conDia(fecha)}`}
        </p>
        <input
          aria-label="Nombre de la tarea"
          placeholder="Ej. Maqueta del ciclo del agua"
          value={form.titulo}
          onChange={(event) => setForm({ ...form, titulo: event.target.value })}
          onKeyDown={(event) => {
            if (event.key === 'Enter') guardar()
          }}
          className={`${input} w-full`}
        />
        <p className="text-[11px] text-slate-500">
          {form.dimension.toUpperCase()} ·{' '}
          {form.medicion === 'puntaje'
            ? `sobre ${form.sobre || 10} puntos`
            : 'entregó Sí · En proceso · No'}
          {' · '}
          <button
            type="button"
            aria-expanded={masOpciones}
            onClick={() => setMasOpciones((v) => !v)}
            className="font-semibold text-primary underline"
          >
            {masOpciones ? 'Menos opciones' : 'Más opciones'}
          </button>
        </p>
        {masOpciones ? (
          <div className="space-y-2">
            <label className="flex flex-col gap-1 text-xs text-slate-600">
              Clase de la tarea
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
          </div>
        ) : null}
        {fecha && fechaConPdc && !fechaConPdc(curso, fecha) ? (
          <p className="rounded-lg bg-accent-soft px-2 py-1.5 text-xs text-slate-700">
            Esa clase no tiene PDC conectado: la nota se guarda, pero cuenta en el registro cuando
            conectes su PDC (Preparar y exportar → paso 3).
          </p>
        ) : null}
        <button
          type="button"
          onClick={guardar}
          className="w-full rounded-xl bg-primary px-4 py-2.5 text-sm font-semibold text-white hover:bg-primary/90"
        >
          Guardar y marcar quién entregó →
        </button>
        {onAbrirPrueba ? (
          <button
            type="button"
            onClick={nuevaPrueba}
            className="w-full rounded-xl border border-primary/40 bg-card px-4 py-2.5 text-sm font-semibold text-primary"
          >
            🫧 Es una prueba escrita: corregirla con foto (hoja de burbujas)
          </button>
        ) : null}
      </div>

      {lista.length ? (
        <ul className="mt-4 divide-y divide-border rounded-xl border border-border">
          {lista.map((t) => {
            const n = calificados(notas, curso.id, t)
            const conFoto = fotosPorTrabajo[t.id] ?? 0
            return (
              <li key={t.id} className="flex items-center gap-2 px-2 py-1.5">
                <button
                  type="button"
                  onClick={() =>
                    t.prueba && onAbrirPrueba ? onAbrirPrueba(curso.id, t.id) : setFotosDe(t.id)
                  }
                  className="flex min-w-0 flex-1 items-center gap-2 rounded-lg px-1 py-1 text-left hover:bg-primary/5"
                >
                  <span className="min-w-0 flex-1">
                    <span className="block text-sm font-medium text-slate-800">{t.titulo}</span>
                    <span className="block text-xs text-slate-500">
                      {conDia(t.fecha)}
                      {t.fecha === hoy ? ' · hoy' : ''} · {t.dimension.toUpperCase()} ·{' '}
                      {t.prueba ? '🫧 prueba · ' : ''}
                      {t.medicion === 'puntaje' ? `sobre ${t.sobre}` : 'entregó sí/no'} · {n} de{' '}
                      {curso.students.length} marcados
                      {userId ? ` · ${conFoto ? `📷 ${conFoto}` : 'sin fotos'}` : ''}
                    </span>
                    {recordatoriosDe(t) ? (
                      <span className="block text-xs font-semibold text-amber-700">
                        📝 {recordatoriosDe(t)}{' '}
                        {recordatoriosDe(t) === 1 ? 'recordatorio' : 'recordatorios'}
                      </span>
                    ) : null}
                  </span>
                  <span className="shrink-0 text-lg text-slate-400" aria-hidden="true">
                    ›
                  </span>
                </button>
                {t.rubrica ? (
                  <button
                    type="button"
                    onClick={() => setRubricaDe(t.id)}
                    className="shrink-0 rounded-lg border border-primary/40 px-2 py-1 text-xs font-semibold text-primary"
                  >
                    📋 Calificar
                  </button>
                ) : null}
                <button
                  type="button"
                  onClick={() => quitar(t)}
                  aria-label={`Quitar ${t.titulo}`}
                  className="px-1 text-xs text-danger hover:underline"
                >
                  Quitar
                </button>
              </li>
            )
          })}
        </ul>
      ) : null}

      {onDescargarRespaldo && periodos.length ? (
        <RespaldoDelTrimestre curso={curso} periodos={periodos} onDescargar={onDescargarRespaldo} />
      ) : null}
    </Modal>
  )
}

/**
 * «Respaldo del trimestre» (30-12-2026): la hoja única sólo tiene unas casillas
 * por dimensión; lo que las sostiene —cada trabajo con su fecha, la nota de
 * cada estudiante, los comentarios, los permisos y las fotos— baja aparte, en un
 * .zip por curso (lib/respaldoTrimestre.js).
 */
export function RespaldoDelTrimestre({ curso, periodos = [], onDescargar }) {
  const [periodoId, setPeriodoId] = useState(periodos.at(-1)?.id ?? '')
  const [ocupado, setOcupado] = useState(false)
  if (!curso || !periodos.length) return null
  const bajar = async () => {
    setOcupado(true)
    try {
      await onDescargar(curso, periodoId || periodos.at(-1)?.id)
    } finally {
      setOcupado(false)
    }
  }
  return (
    <div className="mt-4 rounded-xl border border-border bg-card p-3">
      <p className="text-sm font-semibold text-slate-800">📦 Respaldo del trimestre · {curso.label}</p>
      <p className="mt-0.5 text-xs text-slate-600">
        Cada trabajo con su fecha y la casilla de la hoja a la que va, la nota de cada estudiante,
        tus comentarios, los permisos y las fotos en carpetas. Baja a Descargas en un .zip.
      </p>
      <div className="mt-2 flex gap-2">
        {periodos.length > 1 ? (
          <select
            aria-label="Trimestre del respaldo"
            value={periodoId}
            onChange={(e) => setPeriodoId(e.target.value)}
            className="rounded-lg border border-slate-300 bg-card px-2 py-2 text-sm"
          >
            {periodos.map((p) => (
              <option key={p.id} value={p.id}>
                {p.label}
              </option>
            ))}
          </select>
        ) : null}
        <button
          type="button"
          disabled={ocupado}
          onClick={bajar}
          className="flex-1 rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary/90 disabled:opacity-60"
        >
          {ocupado ? 'Armando el respaldo…' : '⬇️ Bajar el respaldo'}
        </button>
      </div>
    </div>
  )
}
