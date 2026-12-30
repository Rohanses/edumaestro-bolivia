import { useMemo, useState } from 'react'
import Modal from './ui/Modal.jsx'
import { useToast } from './ui/Toast.jsx'
import { aISO } from '../lib/calendarioEscolar.js'
import RubricaHacer from './RubricaHacer.jsx'
import CalificarRubrica from './CalificarRubrica.jsx'
import { estadoRubrica, totalRubrica, trabajosConRubrica } from '../lib/rubricas.js'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'
import {
  QUE_IMPRIMIR,
  crearPruebaEnCursos,
  cursosDeEvaluacion,
  evaluacionesDelCuaderno,
  filtrarEvaluaciones,
  gradosDe,
  planDeImpresion,
  trimestreDe,
} from '../lib/evaluacionesCuaderno.js'
import { FRECUENCIAS, pruebasDelPlan, yaHayPrueba } from '../lib/frecuenciaPruebas.js'

const CLAVE_FRECUENCIA = 'edumaestro:frecuencia-pruebas'
const ddmm = (iso) => (iso ? `${iso.slice(8, 10)}/${iso.slice(5, 7)}` : '')
const DIAS = ['dom', 'lun', 'mar', 'mié', 'jue', 'vie', 'sáb']
const conDia = (iso) => `${DIAS[new Date(`${iso}T12:00:00`).getDay()]} ${ddmm(iso)}`
const input = 'rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm'
const chip = (activo) =>
  `rounded-full px-3 py-1.5 text-sm ${
    activo ? 'bg-primary font-semibold text-white' : 'border border-border bg-card text-slate-700'
  }`
const segmento = (activo) =>
  `rounded-lg border px-2 py-2 text-center text-xs font-semibold ${
    activo ? 'border-primary bg-primary/10 text-primary' : 'border-border bg-card text-slate-600'
  }`

/** «Trimestre 1» → «1.°»: los cuatro botones entran en una fila del celular. */
const corto = (label) => {
  const n = String(label ?? '').match(/(\d+)\s*$/)
  return n ? `${n[1]}.°` : label
}

const PASOS = {
  'sin-clave': { texto: 'Falta la clave', clase: 'bg-danger/10 text-danger' },
  'sin-leer': { texto: 'Falta leer las hojas', clase: 'bg-accent-soft text-accent-strong' },
  leyendo: { texto: 'Leyendo hojas', clase: 'bg-primary/10 text-primary' },
  lista: { texto: 'Todas leídas', clase: 'bg-success/10 text-success' },
}

function Paso({ paso }) {
  const p = PASOS[paso]
  return p ? (
    <span className={`rounded-full px-2 py-0.5 text-[11px] font-semibold ${p.clase}`}>
      {p.texto}
    </span>
  ) : null
}

/** La clase que trae marcada una prueba nueva: hoy si hay clase; si no, la última que pasó. */
function claseSugerida(fechas, hoy) {
  if (!fechas.length) return hoy
  if (fechas.includes(hoy)) return hoy
  return [...fechas].reverse().find((f) => f <= hoy) ?? fechas[0]
}

/**
 * «📝 Evaluaciones» (pedido del dueño, 08-11-2026): todas las pruebas del
 * cuaderno en un lugar, por trimestre y por curso; una prueba para varios
 * paralelos; e «Imprimir varias» por curso, por grado o todo junto. La lógica
 * está en lib/evaluacionesCuaderno.js y el PDF en lib/evaluacionesPdf.js.
 *
 * Cada prueba se sigue abriendo en su pantalla de siempre (PruebaBurbujas):
 * clave, imprimir, leer hojas y resultados.
 */
export default function EvaluacionesCuaderno({
  abierto,
  onCerrar,
  cursos = [],
  fechasDe,
  trimestres = [],
  trimestreInicial = null,
  trabajos = {},
  onTrabajos,
  notas = {},
  onNotas,
  lecturas = {},
  config = {},
  onAbrirPrueba,
  planes = {},
  otras = [],
  vistaInicial = 'lista',
}) {
  const { toast } = useToast()
  const hoy = aISO(new Date())
  const [vista, setVista] = useState(vistaInicial)
  const [trimestreId, setTrimestreId] = useState(
    trimestreInicial ?? trimestreDe(hoy, trimestres) ?? null,
  )
  const [cursoId, setCursoId] = useState(null)
  const [rubricaAbierta, setRubricaAbierta] = useState(null)

  const todas = useMemo(
    () => evaluacionesDelCuaderno({ cursos, trabajos, lecturas, trimestres }),
    [cursos, trabajos, lecturas, trimestres],
  )
  const enTrimestre = (id) => filtrarEvaluaciones(todas, { trimestreId: id }).length
  const lista = filtrarEvaluaciones(todas, {
    trimestreId,
    cursoIds: cursoId ? [cursoId] : null,
  })
  const nombreTrimestre = (id) => trimestres.find((t) => t.id === id)?.label ?? ''

  // «Las pruebas de tu PDC»: cada cuánto, como lo eligió en el PDC; aquí puede
  // cambiarlo para este equipo (el Cuaderno vive en el celular).
  const [frecuencia, setFrecuencia] = useState(() => {
    try {
      return localStorage.getItem(CLAVE_FRECUENCIA) || null
    } catch {
      return null
    }
  })
  const elegirFrecuencia = (f) => {
    const nueva = frecuencia === f ? null : f
    setFrecuencia(nueva)
    try {
      if (nueva) localStorage.setItem(CLAVE_FRECUENCIA, nueva)
      else localStorage.removeItem(CLAVE_FRECUENCIA)
    } catch {
      /* sin almacenamiento: vale para esta vez */
    }
  }
  const propuestas = cursos
    .filter((c) => !cursoId || c.id === cursoId)
    .flatMap((c) =>
      Object.entries(planes?.[c.id] ?? {})
        .filter(([periodoId]) => !trimestreId || periodoId === trimestreId)
        .flatMap(([, plan]) =>
          pruebasDelPlan(plan, { frecuencia }).map((p) => ({ ...p, curso: c })),
        ),
    )
    .filter((p) => !yaHayPrueba(trabajos, p.curso.id, p.fecha))
    .sort((a, b) => a.fecha.localeCompare(b.fecha))
  // Primero las que vienen; las de fechas pasadas, al final (una prueba
  // atrasada también se puede tomar).
  const proximas = [
    ...propuestas.filter((p) => p.fecha >= hoy),
    ...propuestas.filter((p) => p.fecha < hoy),
  ]
  const hayPlanes = cursos.some((c) => Object.values(planes?.[c.id] ?? {}).some(Boolean))
  const [verTodas, setVerTodas] = useState(false)
  const armarPropuesta = (p) => {
    const r = crearPruebaEnCursos(trabajos, [{ cursoId: p.curso.id, fecha: p.fecha }], {
      titulo: p.titulo,
    })
    if (!r) return
    onTrabajos(r.trabajos)
    toast('Prueba creada. Ahora pon su clave.')
    onAbrirPrueba?.(r.creadas[0].cursoId, r.creadas[0].id)
  }

  if (!cursos.length) return null

  // Los trabajos de Hacer con rúbrica, con los mismos filtros que las pruebas.
  const rubricas = trabajosConRubrica(trabajos, cursos).filter(
    ({ curso, trabajo }) =>
      (!cursoId || curso.id === cursoId) &&
      (!trimestreId || trimestreDe(trabajo.fecha, trimestres) === trimestreId),
  )
  const abierta = rubricaAbierta
    ? trabajosConRubrica(trabajos, cursos).find(
        (r) => r.curso.id === rubricaAbierta.cursoId && r.trabajo.id === rubricaAbierta.id,
      )
    : null
  if (abierta) {
    return (
      <CalificarRubrica
        abierto={abierto}
        onCerrar={() => setRubricaAbierta(null)}
        curso={abierta.curso}
        trabajo={abierta.trabajo}
        trabajos={trabajos}
        onTrabajos={onTrabajos}
        notas={notas}
        onNotas={onNotas}
        config={config}
      />
    )
  }

  if (vista === 'nueva') {
    return (
      <NuevaPrueba
        abierto={abierto}
        onVolver={() => setVista('lista')}
        cursos={cursos}
        cursoInicial={cursoId}
        fechasDe={fechasDe}
        hoy={hoy}
        onCrear={(datos) => {
          const r = crearPruebaEnCursos(trabajos, datos.destinos, datos)
          if (!r) {
            toast('Ponle un nombre a la prueba y elige al menos un curso.', 'error')
            return
          }
          onTrabajos(r.trabajos)
          toast(
            r.creadas.length > 1
              ? `Prueba creada en ${r.creadas.length} cursos. La clave es una sola para todos.`
              : 'Prueba creada.',
          )
          onAbrirPrueba?.(r.creadas[0].cursoId, r.creadas[0].id)
        }}
      />
    )
  }

  if (vista === 'rubrica') {
    return (
      <RubricaHacer
        abierto={abierto}
        onVolver={() => setVista('lista')}
        cursos={cursos}
        fechasDe={fechasDe}
        hoy={hoy}
        trabajos={trabajos}
        onTrabajos={onTrabajos}
        config={config}
        onCreado={({ cursoId: c, id }) => {
          setVista('lista')
          setRubricaAbierta({ cursoId: c, id })
        }}
      />
    )
  }

  if (vista === 'imprimir') {
    return (
      <ImprimirVarias
        abierto={abierto}
        onVolver={() => setVista('lista')}
        todas={todas}
        cursos={cursos}
        trimestres={trimestres}
        trimestreInicial={trimestreId}
        cursoInicial={cursoId}
        lecturas={lecturas}
        config={config}
        nombreTrimestre={nombreTrimestre}
      />
    )
  }

  return (
    <Modal open={abierto} onClose={onCerrar} title="📝 Evaluaciones" size="lg">
      <div className="space-y-3">
        <p className="text-xs text-slate-500">
          Todas tus pruebas en un lugar. La nota de cada una va a SABER de la clase de su fecha, en
          cada curso.
        </p>

        {trimestres.length ? (
          <div className="space-y-1">
            <p className="text-[11px] font-bold tracking-wide text-slate-500 uppercase">
              Trimestre
            </p>
            <div className="flex flex-wrap gap-1.5" role="group" aria-label="Trimestre">
              {trimestres.map((t) => (
                <button
                  key={t.id}
                  type="button"
                  aria-pressed={trimestreId === t.id}
                  onClick={() => setTrimestreId(t.id)}
                  className={chip(trimestreId === t.id)}
                >
                  {t.label}
                  {enTrimestre(t.id) ? (
                    <span
                      className={`ml-1.5 rounded-full px-1.5 text-[11px] font-semibold ${
                        trimestreId === t.id ? 'bg-white/25' : 'bg-slate-100 text-slate-500'
                      }`}
                    >
                      {enTrimestre(t.id)}
                    </span>
                  ) : null}
                </button>
              ))}
              <button
                type="button"
                aria-pressed={trimestreId === null}
                onClick={() => setTrimestreId(null)}
                className={chip(trimestreId === null)}
              >
                Todo el año
              </button>
            </div>
          </div>
        ) : null}

        {cursos.length > 1 ? (
          <div className="space-y-1">
            <p className="text-[11px] font-bold tracking-wide text-slate-500 uppercase">Curso</p>
            <div className="flex flex-wrap gap-1.5" role="group" aria-label="Curso">
              <button
                type="button"
                aria-pressed={cursoId === null}
                onClick={() => setCursoId(null)}
                className={chip(cursoId === null)}
              >
                Todos
              </button>
              {cursos.map((c) => (
                <button
                  key={c.id}
                  type="button"
                  aria-pressed={cursoId === c.id}
                  onClick={() => setCursoId(c.id)}
                  className={chip(cursoId === c.id)}
                >
                  {c.label}
                </button>
              ))}
            </div>
          </div>
        ) : null}

        {hayPlanes ? (
          <div className="space-y-2 rounded-xl border border-border bg-card p-3">
            <p className="text-sm font-bold text-slate-800">🗓️ Las pruebas de tu PDC</p>
            <div
              className="flex flex-wrap gap-1.5"
              role="group"
              aria-label="Cada cuánto tomas prueba"
            >
              {FRECUENCIAS.map((f) => (
                <button
                  key={f.id}
                  type="button"
                  aria-pressed={frecuencia === f.id}
                  onClick={() => elegirFrecuencia(f.id)}
                  className={chip(frecuencia === f.id)}
                >
                  {f.texto}
                </button>
              ))}
            </div>
            {proximas.length ? (
              <ul className="space-y-1.5">
                {(verTodas ? proximas : proximas.slice(0, 4)).map((p) => (
                  <li
                    key={`${p.curso.id}-${p.fecha}-${p.num}`}
                    className="flex items-center gap-2 rounded-lg bg-slate-50 px-2.5 py-2"
                  >
                    <span className="min-w-0 flex-1">
                      <span className="block truncate text-sm font-semibold text-slate-800">
                        {p.titulo}
                      </span>
                      <span className="block text-xs text-slate-500">
                        {conDia(p.fecha)} · {p.curso.label} · PDC {p.num}, semana {p.semana}
                        {p.fecha < hoy ? ' · ya pasó' : ''}
                      </span>
                    </span>
                    <button
                      type="button"
                      onClick={() => armarPropuesta(p)}
                      className="shrink-0 rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-white hover:bg-primary/90"
                    >
                      Armar ›
                    </button>
                  </li>
                ))}
              </ul>
            ) : (
              <p className="text-xs text-slate-500">
                {frecuencia || proximas.length
                  ? 'No hay pruebas por armar en este trimestre.'
                  : 'Elige cada cuánto tomas prueba y te propongo las fechas y los temas de tu PDC.'}
              </p>
            )}
            {proximas.length > 4 ? (
              <button
                type="button"
                onClick={() => setVerTodas((v) => !v)}
                className="text-xs font-semibold text-primary underline underline-offset-2"
              >
                {verTodas ? 'Ver menos' : `Ver las ${proximas.length}`}
              </button>
            ) : null}
          </div>
        ) : null}

        <div className="space-y-2 rounded-xl border-2 border-dashed border-primary/50 bg-primary/5 p-3">
          <button
            type="button"
            onClick={() => setVista('nueva')}
            className="w-full rounded-xl bg-primary px-4 py-2.5 text-sm font-semibold text-white hover:bg-primary/90"
          >
            ➕ Nueva prueba
          </button>
          <p className="text-center text-[11px] text-slate-500">
            Con hoja de burbujas que se corrige con foto. Una sola prueba sirve para varios
            paralelos.
          </p>
        </div>

        {lista.length ? (
          <ul className="space-y-2">
            {lista.map((e) => (
              <li key={e.clave} className="rounded-xl border border-border bg-card">
                <div className="px-3 pt-2.5">
                  <p className="text-sm font-semibold text-slate-800">{e.titulo}</p>
                  <p className="text-xs text-slate-500">
                    {conDia(e.fecha)} · {cursosDeEvaluacion(e)} · sobre {e.sobre}
                    {trimestreId === null && e.trimestres.length
                      ? ` · ${e.trimestres.map(nombreTrimestre).join(', ')}`
                      : ''}
                  </p>
                </div>
                <ul className="mt-1.5 divide-y divide-border border-t border-border">
                  {e.items.map((i) => (
                    <li key={i.trabajo.id}>
                      <button
                        type="button"
                        onClick={() => onAbrirPrueba?.(i.curso.id, i.trabajo.id)}
                        className="flex w-full items-center gap-2 px-3 py-2 text-left hover:bg-primary/5"
                      >
                        <span className="min-w-0 flex-1">
                          <span className="block text-sm text-slate-700">
                            {i.curso.label}
                            {e.items.length > 1 ? (
                              <span className="text-xs text-slate-500">
                                {' '}
                                · {conDia(i.trabajo.fecha)}
                              </span>
                            ) : null}
                          </span>
                          <span className="mt-0.5 flex flex-wrap items-center gap-1.5 text-xs text-slate-500">
                            <Paso paso={i.paso} />
                            {i.leidas ? (
                              <span>
                                {i.leidas} de {i.estudiantes} hojas
                              </span>
                            ) : null}
                            {i.promedio !== null ? (
                              <span>· promedio {String(i.promedio).replace('.', ',')}</span>
                            ) : null}
                          </span>
                        </span>
                        <span aria-hidden="true" className="text-slate-400">
                          ›
                        </span>
                      </button>
                    </li>
                  ))}
                </ul>
              </li>
            ))}
          </ul>
        ) : (
          <p className="rounded-xl border border-border bg-card p-4 text-center text-sm text-slate-500">
            {todas.length
              ? 'No hay pruebas con este filtro.'
              : 'Todavía no hay pruebas. Crea la primera con «Nueva prueba».'}
          </p>
        )}

        {todas.length ? (
          <button
            type="button"
            onClick={() => setVista('imprimir')}
            className="w-full rounded-xl border border-primary/40 bg-card px-4 py-2.5 text-sm font-semibold text-primary"
          >
            🖨️ Imprimir varias (por curso, por grado o todo junto)
          </button>
        ) : null}
        {rubricas.length ? (
          <div className="space-y-1.5">
            <p className="text-[11px] font-bold tracking-wide text-slate-500 uppercase">
              Rúbricas del Hacer
            </p>
            {rubricas.map(({ curso, trabajo }) => {
              const listos = (curso.students ?? []).filter(
                (s) => estadoRubrica(trabajo, claveEstudiante(s, curso)).completa,
              ).length
              return (
                <button
                  key={`${curso.id}-${trabajo.id}`}
                  type="button"
                  onClick={() => setRubricaAbierta({ cursoId: curso.id, id: trabajo.id })}
                  className="flex w-full items-center gap-2 rounded-xl border border-border bg-card px-3 py-2 text-left hover:border-primary/50"
                >
                  <span aria-hidden="true">📋</span>
                  <span className="min-w-0 flex-1">
                    <span className="block text-sm font-semibold text-slate-800">
                      {trabajo.titulo}
                    </span>
                    <span className="block text-xs text-slate-500">
                      {curso.label} · {ddmm(trabajo.fecha)} · sobre {totalRubrica(trabajo.rubrica)}
                    </span>
                  </span>
                  <span
                    className={`rounded-full px-2 py-0.5 text-[11px] font-semibold ${
                      listos && listos === (curso.students ?? []).length
                        ? 'bg-success/10 text-success'
                        : 'bg-accent-soft text-accent-strong'
                    }`}
                  >
                    {listos}/{(curso.students ?? []).length} calificados
                  </span>
                </button>
              )
            })}
          </div>
        ) : null}
        <button
          type="button"
          onClick={() => setVista('rubrica')}
          className="w-full rounded-xl border border-border bg-card px-4 py-2.5 text-sm font-semibold text-slate-700"
        >
          📋 Rúbrica para el Hacer (maqueta, exposición, experimento…)
        </button>

        {otras.length ? (
          <div className="space-y-1.5 border-t border-border pt-3">
            <p className="text-[11px] font-bold tracking-wide text-slate-500 uppercase">
              Otras evaluaciones
            </p>
            <div className="grid gap-1.5 sm:grid-cols-2">
              {otras.map((o) => (
                <button
                  key={o.id}
                  type="button"
                  onClick={o.onClick}
                  className="flex items-center gap-2 rounded-lg border border-border bg-card px-3 py-2 text-left text-sm text-slate-700 hover:border-primary/50"
                >
                  <span aria-hidden="true">{o.icono}</span>
                  <span className="min-w-0 flex-1">
                    <span className="block font-semibold">{o.titulo}</span>
                    <span className="block text-[11px] text-slate-500">{o.que}</span>
                  </span>
                </button>
              ))}
            </div>
          </div>
        ) : null}
      </div>
    </Modal>
  )
}

function NuevaPrueba({ abierto, onVolver, cursos, cursoInicial, fechasDe, hoy, onCrear }) {
  const [titulo, setTitulo] = useState('')
  const [elegidos, setElegidos] = useState([cursoInicial ?? cursos[0]?.id].filter(Boolean))
  const [fechas, setFechas] = useState({})
  const [preguntas, setPreguntas] = useState('10')
  const [opciones, setOpciones] = useState(4)
  const fechasDelCurso = (c) => fechasDe?.(c) ?? []
  const fechaDe = (c) => fechas[c.id] || claseSugerida(fechasDelCurso(c), hoy)
  const alternar = (id) =>
    setElegidos((e) => (e.includes(id) ? e.filter((x) => x !== id) : [...e, id]))
  const elegidosEnOrden = cursos.filter((c) => elegidos.includes(c.id))

  return (
    <Modal open={abierto} onClose={onVolver} title="➕ Nueva prueba" size="lg">
      <div className="space-y-3">
        <label className="block space-y-1 text-sm text-slate-700">
          <span className="font-semibold">Nombre de la prueba</span>
          <input
            aria-label="Nombre de la prueba"
            placeholder="Ej. Prueba de fracciones"
            value={titulo}
            onChange={(e) => setTitulo(e.target.value)}
            className={`${input} w-full`}
          />
        </label>

        <div className="space-y-1">
          <p className="text-sm font-semibold text-slate-700">¿En qué cursos la tomas?</p>
          <p className="text-[11px] text-slate-500">
            Elige todos los paralelos que dan la misma prueba: la clave se pone una sola vez.
          </p>
          <div className="flex flex-wrap gap-1.5" role="group" aria-label="Cursos de la prueba">
            {cursos.map((c) => (
              <button
                key={c.id}
                type="button"
                aria-pressed={elegidos.includes(c.id)}
                onClick={() => alternar(c.id)}
                className={chip(elegidos.includes(c.id))}
              >
                {elegidos.includes(c.id) ? '✓ ' : ''}
                {c.label}
              </button>
            ))}
          </div>
        </div>

        {elegidosEnOrden.length ? (
          <div className="space-y-1.5 rounded-xl border border-border p-2">
            <p className="text-xs font-semibold text-slate-600">Clase en que la toma cada curso</p>
            {elegidosEnOrden.map((c) => {
              const lista = fechasDelCurso(c)
              return (
                <label key={c.id} className="flex items-center gap-2 text-sm text-slate-700">
                  <span className="w-24 shrink-0 font-medium">{c.label}</span>
                  {lista.length ? (
                    <select
                      aria-label={`Clase de ${c.label}`}
                      value={fechaDe(c)}
                      onChange={(e) => setFechas((f) => ({ ...f, [c.id]: e.target.value }))}
                      className={`${input} min-w-0 flex-1`}
                    >
                      {[...lista].reverse().map((f) => (
                        <option key={f} value={f}>
                          {conDia(f)}
                          {f === hoy ? ' · hoy' : f > hoy ? ' · próxima' : ''}
                        </option>
                      ))}
                    </select>
                  ) : (
                    <input
                      type="date"
                      aria-label={`Clase de ${c.label}`}
                      value={fechaDe(c)}
                      onChange={(e) => setFechas((f) => ({ ...f, [c.id]: e.target.value }))}
                      className={`${input} min-w-0 flex-1`}
                    />
                  )}
                </label>
              )
            })}
          </div>
        ) : null}

        <div className="flex flex-wrap items-center gap-3 text-sm text-slate-700">
          <label className="flex items-center gap-2">
            Preguntas
            <input
              type="number"
              min="1"
              max="60"
              inputMode="numeric"
              value={preguntas}
              onChange={(e) => setPreguntas(e.target.value.replace(/\D/g, ''))}
              className={`${input} w-20 text-center`}
            />
          </label>
          <label className="flex items-center gap-2">
            Alternativas
            <select
              value={opciones}
              onChange={(e) => setOpciones(Number(e.target.value))}
              className={input}
            >
              {[2, 3, 4, 5].map((n) => (
                <option key={n} value={n}>
                  {['A', 'B', 'C', 'D', 'E'].slice(0, n).join(' ')}
                </option>
              ))}
            </select>
          </label>
        </div>

        <div className="flex gap-2">
          <button
            type="button"
            onClick={onVolver}
            className="rounded-xl border border-border bg-card px-4 py-2.5 text-sm font-semibold text-slate-600"
          >
            ← Volver
          </button>
          <button
            type="button"
            onClick={() =>
              onCrear({
                titulo,
                preguntas: Number(preguntas) || 10,
                opciones,
                destinos: elegidosEnOrden.map((c) => ({ cursoId: c.id, fecha: fechaDe(c) })),
              })
            }
            className="flex-1 rounded-xl bg-primary px-4 py-2.5 text-sm font-semibold text-white hover:bg-primary/90"
          >
            Crear y poner la clave →
          </button>
        </div>
      </div>
    </Modal>
  )
}

function ImprimirVarias({
  abierto,
  onVolver,
  todas,
  cursos,
  trimestres,
  trimestreInicial,
  cursoInicial,
  lecturas,
  config,
  nombreTrimestre,
}) {
  const { toast } = useToast()
  const grados = useMemo(() => gradosDe(cursos), [cursos])
  const [que, setQue] = useState({
    hojas: true,
    cuestionario: true,
    clave: false,
    resultados: false,
  })
  const [alcance, setAlcance] = useState(
    cursoInicial ? 'curso' : cursos.length > 1 ? 'todos' : 'curso',
  )
  const [cursoId, setCursoId] = useState(cursoInicial ?? cursos[0]?.id)
  const [gradoClave, setGradoClave] = useState(
    grados.find((g) => g.cursos.some((c) => c.id === (cursoInicial ?? cursos[0]?.id)))?.clave ??
      grados[0]?.clave,
  )
  const [trimestreId, setTrimestreId] = useState(trimestreInicial)
  const [quitadas, setQuitadas] = useState([])
  const [armando, setArmando] = useState(false)

  const cursoIds =
    alcance === 'curso'
      ? [cursoId]
      : alcance === 'grado'
        ? (grados.find((g) => g.clave === gradoClave)?.cursos ?? []).map((c) => c.id)
        : null
  const candidatas = filtrarEvaluaciones(todas, { trimestreId, cursoIds })
  const elegidas = candidatas.filter((e) => !quitadas.includes(e.clave))
  const plan = planDeImpresion(elegidas, que)
  const algo = Object.values(que).some(Boolean)

  const etiquetaAlcance =
    alcance === 'curso'
      ? cursos.find((c) => c.id === cursoId)?.label
      : alcance === 'grado'
        ? (grados.find((g) => g.clave === gradoClave)?.cursos ?? []).map((c) => c.label).join(', ')
        : 'Todos mis cursos'

  async function descargar() {
    if (!plan.paginas) {
      toast('No hay nada para imprimir con lo elegido.', 'error')
      return
    }
    setArmando(true)
    try {
      const [{ armarImpresion }, { descargarArchivo }] = await Promise.all([
        import('../lib/evaluacionesPdf.js'),
        import('../lib/descargarArchivo.js'),
      ])
      const titulo = [
        'Evaluaciones',
        etiquetaAlcance,
        trimestreId ? nombreTrimestre(trimestreId) : '',
      ]
        .filter(Boolean)
        .join(' - ')
      const r = await armarImpresion({
        plan,
        que,
        lecturas,
        config,
        titulo,
        trimestreDe: nombreTrimestre,
      })
      if (r.tipo === 'pdf') {
        descargarArchivo(r.blob, r.nombre)
      } else {
        const { crearZip } = await import('../lib/zipSimple.js')
        descargarArchivo(new Blob([crearZip(r.archivos)], { type: 'application/zip' }), r.nombre)
      }
    } catch (e) {
      toast(`No se pudo armar el archivo: ${e.message}`, 'error')
    } finally {
      setArmando(false)
    }
  }

  return (
    <Modal open={abierto} onClose={onVolver} title="🖨️ Imprimir varias" size="lg">
      <div className="space-y-3">
        <div className="space-y-1.5">
          <p className="text-[11px] font-bold tracking-wide text-slate-500 uppercase">
            ¿Qué imprimes?
          </p>
          {QUE_IMPRIMIR.map((q) => (
            <label key={q.id} className="flex items-start gap-2 text-sm text-slate-700">
              <input
                type="checkbox"
                className="mt-1"
                checked={Boolean(que[q.id])}
                onChange={(e) => setQue((x) => ({ ...x, [q.id]: e.target.checked }))}
              />
              <span>
                <span className="font-medium">{q.etiqueta}</span>{' '}
                <span className="text-xs text-slate-500">({q.ayuda})</span>
              </span>
            </label>
          ))}
        </div>

        <div className="space-y-1.5">
          <p className="text-[11px] font-bold tracking-wide text-slate-500 uppercase">
            ¿De quiénes?
          </p>
          <div className="grid grid-cols-3 gap-1.5" role="group" aria-label="De quiénes">
            {[
              ['curso', 'Un curso'],
              ['grado', 'Todo el grado'],
              ['todos', 'Todos mis cursos'],
            ].map(([id, texto]) => (
              <button
                key={id}
                type="button"
                aria-pressed={alcance === id}
                onClick={() => setAlcance(id)}
                className={segmento(alcance === id)}
              >
                {texto}
              </button>
            ))}
          </div>
          {alcance === 'curso' ? (
            <select
              aria-label="Curso"
              value={cursoId}
              onChange={(e) => setCursoId(e.target.value)}
              className={`${input} w-full`}
            >
              {cursos.map((c) => (
                <option key={c.id} value={c.id}>
                  {c.label}
                </option>
              ))}
            </select>
          ) : null}
          {alcance === 'grado' ? (
            <select
              aria-label="Grado"
              value={gradoClave}
              onChange={(e) => setGradoClave(e.target.value)}
              className={`${input} w-full`}
            >
              {grados.map((g) => (
                <option key={g.clave} value={g.clave}>
                  {g.cursos.map((c) => c.label).join(', ')}
                </option>
              ))}
            </select>
          ) : null}
        </div>

        {trimestres.length ? (
          <div className="space-y-1.5">
            <p className="text-[11px] font-bold tracking-wide text-slate-500 uppercase">
              ¿De qué trimestre?
            </p>
            <div
              className={`grid gap-1.5 ${trimestres.length === 3 ? 'grid-cols-4' : 'grid-cols-3'}`}
              role="group"
              aria-label="Trimestre"
            >
              {trimestres.map((t) => (
                <button
                  key={t.id}
                  type="button"
                  aria-pressed={trimestreId === t.id}
                  onClick={() => setTrimestreId(t.id)}
                  className={segmento(trimestreId === t.id)}
                >
                  {corto(t.label)}
                </button>
              ))}
              <button
                type="button"
                aria-pressed={trimestreId === null}
                onClick={() => setTrimestreId(null)}
                className={segmento(trimestreId === null)}
              >
                Todo el año
              </button>
            </div>
          </div>
        ) : null}

        <div className="space-y-1.5">
          <p className="text-[11px] font-bold tracking-wide text-slate-500 uppercase">
            Pruebas ({elegidas.length} de {candidatas.length})
          </p>
          {candidatas.length ? (
            <ul className="divide-y divide-border rounded-xl border border-border">
              {candidatas.map((e) => (
                <li key={e.clave}>
                  <label className="flex items-start gap-2 px-3 py-2 text-sm text-slate-700">
                    <input
                      type="checkbox"
                      className="mt-1"
                      checked={!quitadas.includes(e.clave)}
                      onChange={(ev) =>
                        setQuitadas((q) =>
                          ev.target.checked ? q.filter((x) => x !== e.clave) : [...q, e.clave],
                        )
                      }
                    />
                    <span className="min-w-0 flex-1">
                      <span className="block font-medium">{e.titulo}</span>
                      <span className="block text-xs text-slate-500">
                        {conDia(e.fecha)} · {cursosDeEvaluacion(e)}
                        {que.cuestionario && !e.conTexto
                          ? ' · no tiene preguntas escritas: va sin cuestionario'
                          : ''}
                      </span>
                    </span>
                  </label>
                </li>
              ))}
            </ul>
          ) : (
            <p className="rounded-xl border border-border bg-card p-3 text-center text-sm text-slate-500">
              No hay pruebas de {etiquetaAlcance}
              {trimestreId ? ` en el ${nombreTrimestre(trimestreId).toLowerCase()}` : ''}.
            </p>
          )}
        </div>

        {algo && plan.paginas ? (
          <p className="rounded-lg bg-accent-soft px-3 py-2 text-xs text-slate-700">
            {plan.porCurso.length > 1
              ? `Son ${plan.porCurso.length} cursos y unas ${plan.paginas} páginas. `
              : `Son unas ${plan.paginas} páginas. `}
            {plan.enZip ? (
              <>
                Es mucho para un solo PDF en el celular: sale un <b>.zip con un PDF por curso</b>
                {plan.porPrueba.length ? ' y uno con los cuestionarios y las claves' : ''}.
              </>
            ) : (
              <>
                Sale en <b>un solo PDF</b>
                {plan.porCurso.length > 1
                  ? ', ordenado por curso, con una hoja que separa cada curso'
                  : ''}
                {que.clave ? '. Las claves van al final, aparte de las hojas' : ''}.
              </>
            )}
          </p>
        ) : null}

        <div className="flex gap-2">
          <button
            type="button"
            onClick={onVolver}
            className="rounded-xl border border-border bg-card px-4 py-2.5 text-sm font-semibold text-slate-600"
          >
            ← Volver
          </button>
          <button
            type="button"
            disabled={armando || !algo || !plan.paginas}
            onClick={descargar}
            className="flex-1 rounded-xl bg-primary px-4 py-2.5 text-sm font-semibold text-white hover:bg-primary/90 disabled:opacity-50"
          >
            {armando ? 'Armando…' : plan.enZip ? 'Descargar .zip →' : 'Descargar PDF →'}
          </button>
        </div>
      </div>
    </Modal>
  )
}
