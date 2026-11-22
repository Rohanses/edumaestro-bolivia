import { useState } from 'react'
import { siEsVersionVieja } from '../lib/recargaPorVersion.js'
import Modal from './ui/Modal.jsx'
import { useToast } from './ui/Toast.jsx'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'
import {
  DIMENSIONES_TAREA,
  ENTREGAS,
  MOTIVOS,
  entregaDe,
  listaDeAusentes,
  licenciasDeLaAusencia,
  nombreMotivo,
  ponerAusencia,
  ponerEntregaSemana,
  quitarAusencia,
  quitarLicenciasDesde,
  resumenEntregas,
  tareasDeLaAusencia,
} from '../lib/ausenciasCuaderno.js'
import { compartirPdf } from '../lib/compartirPdf.js'
import { aISO } from '../lib/calendarioEscolar.js'
import { traducirError } from '../lib/traducirError.js'

const ddmm = (iso) => (iso ? `${iso.slice(8, 10)}/${iso.slice(5, 7)}` : '')

const ESTADOS = {
  ahora: { etiqueta: 'Con permiso ahora', clase: 'bg-primary/10 text-primary' },
  vencida: { etiqueta: 'Ya debía volver', clase: 'bg-accent-soft text-slate-700' },
  proxima: { etiqueta: 'Se va pronto', clase: 'bg-slate-100 text-slate-600' },
}
const input = 'rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm'

/**
 * Estudiantes que faltan por un tiempo: se anota la ausencia, se les manda la
 * tarea por WhatsApp y se registra lo que devuelven (ver ausenciasCuaderno.js).
 */
export default function AusenciasCuaderno({
  abierto,
  onCerrar,
  cursos = [],
  cursoInicial,
  config = {},
  ausencias = {},
  onAusencias,
  marcas = {},
  onMarcas,
  notas = {},
  onNotas,
  clasesDe,
  nee = {},
}) {
  const { toast, confirmar } = useToast()
  const [cursoId, setCursoId] = useState(cursoInicial ?? cursos[0]?.id ?? '')
  const [form, setForm] = useState(null)
  const [entregasDe, setEntregasDe] = useState(null)
  const hoy = aISO(new Date())
  const todos = listaDeAusentes({ cursos, ausencias, hoy })
  // Si hay ausentes, se abre en la lista de todos: es lo primero que se quiere saber.
  const [vista, setVista] = useState(todos.length ? 'todos' : 'curso')
  const curso = cursos.find((c) => c.id === cursoId) ?? cursos[0]
  if (!curso) return null

  const clases = clasesDe?.(curso) ?? []
  const delCurso = ausencias?.[curso.id] ?? {}
  const conAusencia = curso.students
    .map((s) => ({ s, clave: claveEstudiante(s, curso) }))
    .filter(({ clave }) => delCurso[clave])

  const nuevo = () =>
    setForm({ clave: '', motivo: 'viaje', desde: aISO(new Date()), hasta: '', reducida: false })

  const guardar = () => {
    if (!form.clave || !form.desde || !form.hasta || form.hasta < form.desde) {
      toast('Elige al estudiante y las dos fechas (la segunda después de la primera).', 'error')
      return
    }
    const datos = {
      motivo: form.motivo,
      desde: form.desde,
      hasta: form.hasta,
      reducida: form.reducida,
    }
    const fechas = clases.map((c) => c.fecha)
    const anterior = ausencias?.[curso.id]?.[form.clave]
    onAusencias(ponerAusencia(ausencias, { cursoId: curso.id, clave: form.clave, datos }))
    // Al cambiar las fechas, las licencias que venían de la ausencia anterior
    // y todavía no llegaron se quitan; después se ponen las de las fechas nuevas.
    const limpias = anterior
      ? quitarLicenciasDesde(marcas, {
          cursoId: curso.id,
          clave: form.clave,
          fechas,
          ausencia: anterior,
          desde: aISO(new Date()),
        })
      : marcas
    onMarcas(
      licenciasDeLaAusencia(limpias, {
        cursoId: curso.id,
        clave: form.clave,
        fechas,
        ausencia: datos,
      }),
    )
    const n = tareasDeLaAusencia(clases, datos).length
    toast(
      `Listo: sus clases quedan con licencia (L)${n ? ` y tiene ${n} ${n === 1 ? 'tarea' : 'tareas'} (una cada dos clases)` : ''}.`,
      'exito',
    )
    setForm(null)
  }

  const enviar = async (s, clave, a, modo) => {
    try {
      // Se carga al usarlo: arrastra el cuadernillo con sus dibujos.
      const { crearTareasPdf } = await import('../lib/tareasAusenciaPdf.js')
      const doc = crearTareasPdf({
        config,
        curso,
        estudiante: s,
        ausencia: a,
        clases,
        apoyos: nee?.[curso.id]?.[clave]?.apoyo ?? '',
      })
      const nombre = `tareas-${s.name.toLowerCase().replace(/[^a-z0-9ñ]+/gi, '-')}.pdf`
      const r = await compartirPdf(doc, nombre, {
        texto: `Tareas de ${config.area || 'clase'} para ${s.name}, del ${ddmm(a.desde)} al ${ddmm(a.hasta)}.`,
        soloDescargar: modo === 'descargar',
      })
      if (r === 'descargado' && modo !== 'descargar')
        toast('Este equipo no comparte archivos: se descargó el PDF para adjuntarlo.', 'info')
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, 'info') })) return
      toast(`No se pudo crear la tarea: ${traducirError(e)}`, 'error')
    }
  }

  const quitar = async (s, clave) => {
    const ok = await confirmar({
      titulo: 'Quitar la ausencia',
      mensaje: `${s.name} vuelve a clases. Las licencias de los días que ya pasaron y las entregas anotadas se quedan; las de los días que vienen se quitan.`,
      textoConfirmar: 'Volvió',
    })
    if (!ok) return
    onMarcas(
      quitarLicenciasDesde(marcas, {
        cursoId: curso.id,
        clave,
        fechas: clases.map((c) => c.fecha),
        ausencia: delCurso[clave],
        desde: aISO(new Date()),
      }),
    )
    onAusencias(quitarAusencia(ausencias, { cursoId: curso.id, clave }))
  }

  return (
    <Modal open={abierto} onClose={onCerrar} title="✈️ Estudiantes que faltan" size="lg">
      <p className="text-xs text-slate-500">
        Para quien falta por un tiempo (viaje, salud): sus clases quedan con licencia, le mandas la
        tarea por WhatsApp y anotas lo que te devuelve en fotos. Esas notas van a su registro del
        trimestre.
      </p>
      <div className="mt-3 grid grid-cols-2 gap-1 rounded-xl bg-slate-100 p-1">
        {[
          ['todos', `Todos (${todos.length})`],
          ['curso', 'Por curso'],
        ].map(([valor, etiqueta]) => (
          <button
            key={valor}
            type="button"
            aria-pressed={vista === valor}
            onClick={() => setVista(valor)}
            className={`rounded-lg px-3 py-1.5 text-sm font-semibold ${
              vista === valor ? 'bg-card text-primary shadow-sm' : 'text-slate-600'
            }`}
          >
            {etiqueta}
          </button>
        ))}
      </div>

      {vista === 'todos' ? (
        todos.length ? (
          <ul className="mt-3 space-y-1.5">
            {todos.map(({ s, curso: c, clave, a, estado }) => (
              <li key={`${c.id}|${clave}`}>
                <button
                  type="button"
                  onClick={() => {
                    setCursoId(c.id)
                    setForm(null)
                    setEntregasDe(clave)
                    setVista('curso')
                  }}
                  className="flex w-full items-center gap-2 rounded-xl border border-border bg-card px-3 py-2 text-left hover:border-primary"
                >
                  <span className="min-w-0 flex-1">
                    <span className="block truncate text-sm font-semibold text-slate-800">
                      {s.name}
                    </span>
                    <span className="block text-xs text-slate-500">
                      {c.label} · {nombreMotivo(a.motivo)} · {ddmm(a.desde)} al {ddmm(a.hasta)}
                    </span>
                  </span>
                  <span
                    className={`shrink-0 rounded-full px-2 py-0.5 text-[11px] font-semibold ${ESTADOS[estado].clase}`}
                  >
                    {ESTADOS[estado].etiqueta}
                  </span>
                </button>
              </li>
            ))}
          </ul>
        ) : (
          <p className="mt-4 text-sm text-slate-500">
            Nadie tiene permiso por ahora. Para anotar uno, ve a «Por curso».
          </p>
        )
      ) : null}

      {vista === 'curso' ? (
        <>
          <div className="mt-3 flex flex-wrap items-center gap-2">
            <select
              aria-label="Curso"
              value={curso.id}
              onChange={(event) => {
                setCursoId(event.target.value)
                setForm(null)
                setEntregasDe(null)
              }}
              className={`${input} font-semibold`}
            >
              {cursos.map((c) => (
                <option key={c.id} value={c.id}>
                  {c.label}
                </option>
              ))}
            </select>
            {!form ? (
              <button
                type="button"
                onClick={nuevo}
                className="rounded-lg bg-primary px-3 py-2 text-sm font-semibold text-white hover:bg-primary/90"
              >
                + Registrar una ausencia
              </button>
            ) : null}
          </div>

          {form ? (
            <div className="mt-3 space-y-2 rounded-xl border border-primary/40 bg-primary/5 p-3">
              <select
                aria-label="Estudiante"
                value={form.clave}
                onChange={(event) => setForm({ ...form, clave: event.target.value })}
                className={`${input} w-full`}
              >
                <option value="">¿Quién?</option>
                {curso.students.map((s) => (
                  <option key={claveEstudiante(s, curso)} value={claveEstudiante(s, curso)}>
                    {s.name}
                  </option>
                ))}
              </select>
              <div className="grid grid-cols-3 gap-1.5">
                {MOTIVOS.map((m) => (
                  <button
                    key={m.valor}
                    type="button"
                    aria-pressed={form.motivo === m.valor}
                    onClick={() =>
                      setForm({
                        ...form,
                        motivo: m.valor,
                        // Quien está enfermo no puede con la carga de siempre.
                        reducida: m.valor === 'salud' ? true : form.reducida,
                      })
                    }
                    className={`rounded-lg border px-2 py-2 text-xs font-semibold ${
                      form.motivo === m.valor
                        ? 'border-primary bg-primary text-white'
                        : 'border-border bg-card text-slate-600'
                    }`}
                  >
                    {m.etiqueta}
                  </button>
                ))}
              </div>
              <div className="grid grid-cols-2 gap-2">
                <label className="flex flex-col gap-1 text-xs text-slate-600">
                  Desde
                  <input
                    type="date"
                    value={form.desde}
                    onChange={(event) => setForm({ ...form, desde: event.target.value })}
                    className={input}
                  />
                </label>
                <label className="flex flex-col gap-1 text-xs text-slate-600">
                  Hasta (aproximado)
                  <input
                    type="date"
                    value={form.hasta}
                    min={form.desde}
                    onChange={(event) => setForm({ ...form, hasta: event.target.value })}
                    className={input}
                  />
                </label>
              </div>
              <label className="flex items-start gap-2 text-xs text-slate-700">
                <input
                  type="checkbox"
                  checked={form.reducida}
                  onChange={(event) => setForm({ ...form, reducida: event.target.checked })}
                  className="mt-0.5 h-4 w-4 accent-primary"
                />
                <span>
                  <strong>Carga reducida</strong>: sólo lo esencial de cada tarea (para salud u
                  hospital).
                </span>
              </label>
              <div className="flex justify-end gap-2">
                <button
                  type="button"
                  onClick={() => setForm(null)}
                  className="rounded-lg border border-border px-3 py-2 text-sm"
                >
                  Cancelar
                </button>
                <button
                  type="button"
                  onClick={guardar}
                  className="rounded-lg bg-primary px-3 py-2 text-sm font-semibold text-white"
                >
                  Guardar
                </button>
              </div>
            </div>
          ) : null}

          {conAusencia.length === 0 && !form ? (
            <p className="mt-4 text-sm text-slate-500">Nadie ausente en {curso.label}.</p>
          ) : null}

          <ul className="mt-3 space-y-2">
            {conAusencia.map(({ s, clave }) => {
              const a = delCurso[clave]
              // Una tarea cada dos clases, como mucho 6 y sin repetir tema.
              const semanas = tareasDeLaAusencia(clases, a)
              const resumen = resumenEntregas({
                notasCurso: notas?.[curso.id],
                clave,
                clases: semanas.map((x) => x.clases[0]),
              })
              const sinPdc = semanas.some((x) => x.clases.some((c) => !c.productos?.length))
              const abiertas = entregasDe === clave
              return (
                <li key={clave} className="rounded-xl border border-border bg-card p-3">
                  <p className="text-sm font-semibold text-slate-800">{s.name}</p>
                  <p className="text-xs text-slate-500">
                    {nombreMotivo(a.motivo)} · {ddmm(a.desde)} al {ddmm(a.hasta)}
                    {a.reducida ? ' · carga reducida' : ''} · {semanas.length}{' '}
                    {semanas.length === 1 ? 'tarea' : 'tareas'}
                    {semanas.length
                      ? ` · entregó ${resumen.completas + resumen.incompletas} de ${semanas.length}`
                      : ''}
                  </p>
                  <div className="mt-2 flex flex-wrap gap-2">
                    <button
                      type="button"
                      onClick={() => enviar(s, clave, a, 'compartir')}
                      className="rounded-lg bg-success px-3 py-2 text-xs font-semibold text-white"
                    >
                      Enviar tareas por WhatsApp
                    </button>
                    <button
                      type="button"
                      onClick={() => enviar(s, clave, a, 'descargar')}
                      className="rounded-lg border border-border px-3 py-2 text-xs font-medium"
                    >
                      Descargar PDF
                    </button>
                    <button
                      type="button"
                      aria-expanded={abiertas}
                      onClick={() => setEntregasDe(abiertas ? null : clave)}
                      className="rounded-lg border border-primary/40 px-3 py-2 text-xs font-semibold text-primary"
                    >
                      {abiertas ? 'Cerrar entregas' : 'Registrar entregas'}
                    </button>
                    <button
                      type="button"
                      onClick={() =>
                        setForm({
                          clave,
                          motivo: a.motivo,
                          desde: a.desde,
                          hasta: a.hasta,
                          reducida: Boolean(a.reducida),
                        })
                      }
                      className="rounded-lg border border-border px-3 py-2 text-xs"
                    >
                      Cambiar fechas
                    </button>
                    <button
                      type="button"
                      onClick={() => quitar(s, clave)}
                      className="px-1 text-xs font-medium text-danger hover:underline"
                    >
                      Volvió
                    </button>
                  </div>

                  {abiertas ? (
                    <div className="mt-3 space-y-2">
                      {sinPdc ? (
                        <p className="rounded-lg bg-accent-soft px-2 py-1.5 text-xs text-slate-700">
                          Hay tareas con clases sin PDC conectado: su entrega se guarda, pero sólo
                          cuenta en el registro cuando conectes el PDC de esas clases (paso 3).
                        </p>
                      ) : null}
                      {semanas.map((sem) => (
                        <div key={sem.clave} className="rounded-lg border border-border p-2">
                          <p className="text-xs font-semibold text-slate-700">
                            Tarea {sem.numero}: {sem.titulo || sem.tema || 'sin tema'}{' '}
                            <span className="font-normal text-slate-400">
                              · foto hasta el {ddmm(sem.entrega)}
                            </span>
                          </p>
                          <div className="mt-1.5 space-y-1.5">
                            {DIMENSIONES_TAREA.map((d) => {
                              const valor = entregaDe(notas?.[curso.id], clave, sem, d.dimension)
                              return (
                                <div
                                  key={d.dimension}
                                  className="flex flex-wrap items-center gap-x-2 gap-y-1"
                                >
                                  <span className="w-full text-[11px] text-slate-500 sm:w-40">
                                    <strong className="text-slate-700">{d.etiqueta}</strong> ·{' '}
                                    {d.que}
                                  </span>
                                  <div className="grid flex-1 grid-cols-3 gap-1">
                                    {ENTREGAS.map((e) => (
                                      <button
                                        key={e.valor}
                                        type="button"
                                        aria-pressed={valor === e.valor}
                                        onClick={() =>
                                          onNotas(
                                            ponerEntregaSemana(notas, {
                                              cursoId: curso.id,
                                              clave,
                                              semana: sem,
                                              dimension: d.dimension,
                                              valor: valor === e.valor ? '' : e.valor,
                                            }),
                                          )
                                        }
                                        className={`h-9 rounded-lg border text-xs font-semibold ${
                                          valor === e.valor
                                            ? 'border-primary bg-primary text-white'
                                            : 'border-border bg-card text-slate-600'
                                        }`}
                                      >
                                        {e.corta} {e.etiqueta}
                                      </button>
                                    ))}
                                  </div>
                                </div>
                              )
                            })}
                          </div>
                        </div>
                      ))}
                      <p className="text-[11px] text-slate-500">
                        Completa = como si hubiera cumplido en clase · Incompleta = en proceso · No
                        entregó = 0 en esa casilla. Sin marcar, la tarea no cuenta ni a favor ni en
                        contra.
                      </p>
                    </div>
                  ) : null}
                </li>
              )
            })}
          </ul>
        </>
      ) : null}
    </Modal>
  )
}
