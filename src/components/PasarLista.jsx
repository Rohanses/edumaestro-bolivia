import { useEffect, useRef, useState } from 'react'
import Modal from './ui/Modal.jsx'
import CameraQR from './CameraQR.jsx'
import FotoDeLaMesa from './FotoDeLaMesa.jsx'
import { useToast } from './ui/Toast.jsx'
import {
  MARCAS,
  avisoDeFecha,
  claveEstudiante,
  codigosDelCurso,
  completarDia,
  fechaAlCambiarCurso,
  fechaPorDefecto,
  firmaDeLista,
  hayLecturasDelDia,
  leerQR,
  marcaDeLaTanda,
  ponerMarca,
  registrarLectura,
} from '../lib/asistenciaCuaderno.js'
import { useCarga } from '../hooks/useCarga.js'
import EvaluarClase from './EvaluarClase.jsx'
import FichaNee from './FichaNee.jsx'
import { FotoDelPermiso } from './FotosCuaderno.jsx'
import { ausenciaEn, nombreMotivo } from '../lib/ausenciasCuaderno.js'
import { clasesDelPeriodo, productoDeTrabajo } from '../lib/clasesDelMes.js'
import { aISO } from '../lib/calendarioEscolar.js'
import EstadoGuardado from './EstadoGuardado.jsx'
import { MARCA_SIN_CLASES, diaSinClases, textoSinClases } from '../lib/diasSinClases.js'
import { TIPOS_OBSERVACION, alternarObservacion, tiposDelDia } from '../lib/observacionesSer.js'

/**
 * Pasar lista de una clase: con la cámara (QR de la credencial) o con el dedo.
 *
 * POR QUÉ LAS DOS FORMAS. El QR es rápido con el curso entero, pero siempre hay
 * quien olvida el carnet, llega tarde o tiene licencia: sin la lista al lado, el
 * maestro se queda a medias y vuelve al papel.
 *
 * Lo que se marca aquí NO sale del equipo: viaja al registro y al Excel cuando
 * el maestro exporta, y sólo se guarda si activó «Guardar esta lista en este
 * equipo».
 */
export default function PasarLista({
  abierto,
  onCerrar,
  cursos = [],
  fechasPorCurso = {},
  marcas = {},
  onMarcas,
  sugerencia,
  planes = {},
  periodos = [],
  area = '',
  notas = {},
  onNotas,
  metas = {},
  onMetas,
  desde = null,
  horasPorCurso = {},
  nee = {},
  onNee,
  ausencias = {},
  trabajos = {},
  proyectos = {},
  onPreparar,
  diasSinClases = {},
  onSinClases,
  onHuboClases,
  userId = null,
  permisos = {},
  onPermisos,
  observaciones = {},
  onObservaciones,
  guardado = null,
  onReintentar,
}) {
  const { toast } = useToast()
  const [cursoId, setCursoId] = useState(
    desde?.cursoId ?? sugerencia?.grupo?.id ?? cursos[0]?.id ?? '',
  )
  const curso = cursos.find((c) => c.id === cursoId) ?? cursos[0]
  const fechas = fechasPorCurso[curso?.id] ?? []

  // Por defecto, la clase de hoy; si hoy no toca, la última clase que ya pasó.
  // La fecha LOCAL: con toISOString, en Bolivia después de las 20:00 ya era mañana.
  const hoy = aISO(new Date())
  const [fecha, setFecha] = useState(desde?.fecha ?? fechaPorDefecto(fechas, hoy))
  const aviso = avisoDeFecha({ fecha, fechas, hoy })
  const [marcaCamara, setMarcaCamara] = useState('A')
  const [camara, setCamara] = useState(false)
  const [ultimo, setUltimo] = useState('')
  // Dos cosas se hacen en la misma clase: pasar lista y evaluar lo del día.
  const [vista, setVista] = useState(desde?.vista ?? 'asistencia')
  const [fichaAbierta, setFichaAbierta] = useState(null)
  // Observaciones del Ser (lib/observacionesSer.js): un toque por lo que se vio en clase.
  const [obsAbierta, setObsAbierta] = useState(null)

  // El PDC del periodo al que pertenece la fecha elegida: de él salen la ficha
  // de la clase y las adaptaciones de los estudiantes con 🧩.
  const planDeLaFecha = (() => {
    for (const p of periodos) {
      if ((p.fechas ?? []).includes(fecha)) return planes?.[curso?.id]?.[p.id] ?? null
    }
    return null
  })()
  const neeDelCurso = nee?.[curso?.id] ?? {}

  // La ficha de esta clase (tema y qué se evalúa) sale del PDC del periodo al
  // que pertenece la fecha elegida.
  const claseDeHoy = (() => {
    for (const p of periodos) {
      // Las fechas de ESTE curso en el periodo, no las de todos: la posición de
      // la clase en su mes decide su guía, y tiene que ser la misma que usan el
      // registro y el cuadernillo, o la nota queda en una casilla que no existe.
      const suyas = (p.fechas ?? []).filter((f) => fechas.includes(f))
      if (!suyas.includes(fecha)) continue
      const plan = planes?.[curso?.id]?.[p.id]
      if (!plan) break
      return (
        clasesDelPeriodo({
          plan,
          fechas: suyas,
          curso,
          area,
          notasCurso: notas?.[curso?.id],
          metas: metas?.[curso?.id],
          trabajos: trabajos?.[curso?.id],
          proyectos,
          diasSinClases,
        }).find((c) => c.fecha === fecha) ?? null
      )
    }
    // Sin PDC para esa fecha igual se puede calificar un trabajo registrado a
    // mano: la nota se guarda y cuenta cuando se conecte el PDC.
    const suyos = (trabajos?.[curso?.id] ?? []).filter((t) => t.fecha === fecha)
    return suyos.length ? { fecha, productos: suyos.map(productoDeTrabajo) } : null
  })()
  // «jue 01/10 · hoy ✓»: la fecha ISO sola no decía qué día era ni si ya se pasó.
  const DIAS = ['dom', 'lun', 'mar', 'mié', 'jue', 'vie', 'sáb']
  const DIAS_LARGOS = ['domingo', 'lunes', 'martes', 'miércoles', 'jueves', 'viernes', 'sábado']
  const rotuloFecha = (f) =>
    `${DIAS[new Date(`${f}T12:00:00`).getDay()]} ${f.slice(8, 10)}/${f.slice(5, 7)}${
      f === hoy
        ? ' · hoy'
        : fechas.length && !fechas.includes(f)
          ? ' · no tiene clase'
          : ''
    }${diaSinClases(diasSinClases, f) ? ' · SC' : Object.keys(marcas?.[curso?.id]?.[f] ?? {}).length ? ' ✓' : ''}`

  // Los códigos del QR de este curso (un resumen por estudiante).
  // La clave cambia también al corregir un nombre o un RUDE (firmaDeLista): antes
  // sólo contaba estudiantes y la cámara seguía con los códigos viejos.
  const { data: codigos } = useCarga(
    curso ? `codigos:${curso.id}:${firmaDeLista(curso)}` : null,
    () => codigosDelCurso(curso),
  )

  // Sin useMemo a propósito: son cuentas sobre una lista de curso (decenas de
  // estudiantes) y el compilador de React ya memoiza lo que haga falta.
  const delDia = marcas?.[curso?.id]?.[fecha] ?? {}
  // Un día sin clases (reunión, paro…) no tiene lista: todos quedan «SC».
  const sinClases = diaSinClases(diasSinClases, fecha)
  const puestas = (curso?.students ?? []).filter((s) => delDia[claveEstudiante(s, curso)]).length

  const marcar = (estudiante, marca) => {
    const clave = claveEstudiante(estudiante, curso)
    onMarcas(
      ponerMarca(marcas, {
        cursoId: curso.id,
        fecha,
        clave,
        marca: delDia[clave] === marca ? '' : marca,
      }),
    )
  }

  // Las marcas MÁS RECIENTES, también entre una lectura y otra del mismo cuadro:
  // la cámara continua lee varias credenciales a la vez y, con `marcas` de la
  // última pantalla, cada una pisaba a la anterior y quedaba sólo la última.
  const marcasVivas = useRef(marcas)
  useEffect(() => {
    marcasVivas.current = marcas
  }, [marcas])

  const alEscanear = async (texto) => {
    const clave = leerQR(texto, codigos) // lanza con un mensaje entendible
    const estudiante = (curso.students ?? []).find((s) => claveEstudiante(s, curso) === clave)
    const actuales = marcasVivas.current
    // Una lectura registra la asistencia UNA vez (pedido del usuario,
    // 28-09-2026): a quien ya tiene su marca de hoy no se le vuelve a escribir.
    // Antes se reescribía con A —un retraso pasaba a asistió— y cada lectura
    // repetida guardaba el cuaderno entero otra vez.
    const nuevas = registrarLectura(actuales, {
      cursoId: curso.id,
      fecha,
      clave,
      marca: marcaCamara,
      // Con ausencia larga registrada, escanear quiere decir que volvió.
      pisarLicencia: Boolean(ausenciaEn(ausencias, curso.id, clave, fecha)),
    })
    if (!nuevas)
      return `${estudiante?.name}: ya tenía su asistencia (${actuales?.[curso.id]?.[fecha]?.[clave]}).`
    marcasVivas.current = nuevas
    onMarcas(nuevas)
    setUltimo(estudiante?.name ?? '')
    // Con la lista completa, la cámara ya no tiene nada que hacer.
    const delDiaNuevo = nuevas?.[curso.id]?.[fecha] ?? {}
    const completos = (curso.students ?? []).every((s) => delDiaNuevo[claveEstudiante(s, curso)])
    if (completos) {
      setCamara(false)
      toast('Lista completa: todos tienen su asistencia de hoy.', 'exito')
    }
    return `${estudiante?.name}: ${marcaCamara === 'R' ? 'retraso' : 'asistió'}.`
  }

  const completar = (marca) => {
    onMarcas(completarDia(marcas, { cursoId: curso.id, fecha, curso, marca }))
    toast(
      marca === 'A'
        ? 'Los que faltaban quedaron como asistieron.'
        : 'Los que faltaban quedaron como falta.',
      'info',
    )
  }

  if (!curso) return null

  return (
    <Modal
      open={abierto}
      onClose={onCerrar}
      title="Pasar lista"
      size="lg"
      // Al pie y siempre a la vista: en el celular «Los demás asistieron»
      // quedaba arriba de la lista y, al bajar marcando, ya no se veía.
      footer={
        vista === 'evaluar' ? (
          guardado ? (
            <EstadoGuardado estado={guardado} onReintentar={onReintentar} />
          ) : undefined
        ) : (
          <div className="flex flex-col gap-2">
            {guardado ? <EstadoGuardado estado={guardado} onReintentar={onReintentar} /> : null}
            <div className="flex items-center gap-2">
              <span className="min-w-0 flex-1 text-xs text-slate-500">
                {sinClases
                  ? 'Sin clases: todos con «SC»'
                  : `${puestas} de ${curso.students.length} marcados`}
              </span>
              {!sinClases && puestas < curso.students.length ? (
                <button
                  type="button"
                  onClick={() => completar('A')}
                  className="rounded-lg border border-slate-300 px-3 py-2 text-sm text-slate-700 hover:border-primary hover:text-primary"
                >
                  Los demás asistieron
                </button>
              ) : null}
              <button
                type="button"
                onClick={onCerrar}
                className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary/90"
              >
                Listo
              </button>
            </div>
          </div>
        )
      }
    >
      <div className="space-y-3">
        <div className="grid grid-cols-2 gap-3">
          <label className="flex flex-col gap-1.5 text-sm">
            <span className="font-medium text-slate-700">Curso</span>
            <select
              value={curso.id}
              onChange={(event) => {
                // Cada curso tiene su propia tanda y su propio horario: la
                // cámara abierta para otro curso no sirve para éste.
                setCamara(false)
                setCursoId(event.target.value)
                setFecha(
                  fechaAlCambiarCurso({
                    fecha,
                    fechasNuevas: fechasPorCurso[event.target.value] ?? [],
                    hoy,
                  }),
                )
              }}
              className="rounded-lg border border-slate-300 bg-card px-3 py-2"
            >
              {cursos.map((c) => (
                <option key={c.id} value={c.id}>
                  {c.label}
                </option>
              ))}
            </select>
          </label>
          <label className="flex flex-col gap-1.5 text-sm">
            <span className="font-medium text-slate-700">Clase del</span>
            <select
              value={fecha}
              onChange={(event) => {
                setCamara(false)
                setFecha(event.target.value)
              }}
              className="rounded-lg border border-slate-300 bg-card px-3 py-2"
            >
              {/* La fecha elegida SIEMPRE está entre las opciones: si no, el
                  selector mostraba otra y se guardaba en una que no se veía. */}
              {(fechas.includes(fecha) ? fechas : [...fechas, fecha].sort()).map((f) => (
                <option key={f} value={f}>
                  {rotuloFecha(f)}
                </option>
              ))}
            </select>
          </label>
        </div>

        {/* El curso y el día, grandes: antes sólo estaban en dos selectores y
            se podía pasar lista a un curso o día distinto sin notarlo. */}
        <p className="rounded-xl bg-primary/10 px-3 py-2 text-base font-bold text-primary">
          {curso.label} · {DIAS_LARGOS[new Date(`${fecha}T12:00:00`).getDay()]} {fecha.slice(8, 10)}
          /{fecha.slice(5, 7)}
          {fecha === hoy ? ' (hoy)' : ''}
        </p>
        {aviso ? (
          <p className="rounded-xl border border-amber-300 bg-amber-50 px-3 py-2 text-sm text-amber-900">
            {aviso === 'futura'
              ? 'Ojo: esta fecha todavía no llega. Úsala sólo para anotar una licencia por adelantado.'
              : `Ojo: ${curso.label} no tiene clase ese día según tu horario. Revisa el curso y la fecha.`}
          </p>
        ) : null}

        <div className="flex gap-1.5">
          {[
            ['asistencia', 'Pasar lista'],
            ['evaluar', 'Evaluar la clase'],
          ].map(([id, texto]) => (
            <button
              key={id}
              type="button"
              aria-pressed={vista === id}
              onClick={() => setVista(id)}
              className={`flex-1 rounded-xl px-3 py-2 text-sm font-semibold ${
                vista === id
                  ? 'bg-primary text-white'
                  : 'border border-border bg-card text-slate-600'
              }`}
            >
              {texto}
            </button>
          ))}
        </div>

        {vista === 'evaluar' ? (
          <EvaluarClase
            curso={curso}
            fecha={fecha}
            // Otra fecha u otro curso: vuelve a la primera casilla (o a la del
            // trabajo que se abrió desde «Trabajos y presentaciones»).
            key={`${curso.id}|${fecha}`}
            clase={claseDeHoy}
            productoInicial={desde?.fecha === fecha ? desde?.producto : undefined}
            plan={planDeLaFecha}
            nee={nee}
            onNee={onNee}
            notas={notas}
            onNotas={onNotas}
            asistencia={delDia}
            onPreparar={onPreparar}
            onMeta={(productoId, meta) =>
              onMetas?.((m) => ({
                ...m,
                [curso.id]: { ...(m?.[curso.id] ?? {}), [productoId]: meta },
              }))
            }
          />
        ) : (
          <>
            {sinClases ? (
              <div className="rounded-xl border border-slate-300 bg-slate-50 p-3">
                <p className="text-sm font-semibold text-slate-800">
                  📅 Sin clases: {textoSinClases(sinClases)}
                </p>
                <p className="mt-0.5 text-xs text-slate-600">
                  Vale para todos tus cursos. La clase de este día queda como no dada
                  {sinClases.retomar ? ' y la próxima lleva el aviso de retomarla.' : '.'}
                </p>
                <div className="mt-2 flex flex-wrap gap-2">
                  <button
                    type="button"
                    onClick={() => onSinClases?.(fecha)}
                    className="rounded-lg border border-slate-300 bg-card px-3 py-2 text-xs font-medium text-slate-700 hover:border-primary hover:text-primary"
                  >
                    Cambiar el motivo
                  </button>
                  <button
                    type="button"
                    onClick={() => onHuboClases?.(fecha)}
                    className="rounded-lg border border-slate-300 bg-card px-3 py-2 text-xs font-medium text-slate-700 hover:border-primary hover:text-primary"
                  >
                    Sí hubo clases
                  </button>
                </div>
              </div>
            ) : null}
            {!sinClases &&
            sugerencia?.grupo?.id === curso.id &&
            sugerencia.estado === 'en-curso' ? (
              <p className="rounded-lg bg-success/10 px-3 py-1.5 text-xs text-success">
                Según tu horario, ahora mismo te toca este curso.
              </p>
            ) : null}

            {sinClases ? null : (
              <FotoDeLaMesa
                // Otro curso u otro día empieza de cero: su primera tanda, sin
                // el resultado de la foto anterior.
                key={`${curso.id}|${fecha}`}
                horas={horasPorCurso[curso.id]}
                curso={curso}
                fecha={fecha}
                codigos={codigos}
                marcas={marcas}
                onMarcas={onMarcas}
                pisarLicencia={(clave) => Boolean(ausenciaEn(ausencias, curso.id, clave, fecha))}
              />
            )}

            {sinClases ? null : (
              <div className="flex flex-wrap items-center gap-2">
                <button
                  type="button"
                  onClick={() => {
                    // Lo que marca esta tanda se decide al abrir la cámara (ver
                    // marcaDeLaTanda): la primera del día es asistencia aunque
                    // se lea tarde; una que se abre después, retraso pasados los
                    // 5 minutos de la clase.
                    if (!camara)
                      setMarcaCamara(
                        marcaDeLaTanda({
                          yaHayMarcas: hayLecturasDelDia(delDia),
                          horas: horasPorCurso[curso.id],
                          fecha,
                        }),
                      )
                    setCamara((v) => !v)
                  }}
                  className="rounded-lg border border-primary/40 px-3 py-2 text-sm font-medium text-primary hover:bg-primary/10"
                >
                  {camara ? 'Cerrar la cámara' : 'Leer de una en una con la cámara'}
                </button>
                {onSinClases ? (
                  <button
                    type="button"
                    onClick={() => {
                      setCamara(false)
                      onSinClases(fecha)
                    }}
                    className="rounded-lg border border-slate-300 px-3 py-2 text-sm text-slate-600 hover:border-primary hover:text-primary"
                  >
                    📅 Este día no hubo clases
                  </button>
                ) : null}
              </div>
            )}

            {camara ? (
              <div className="rounded-lg border border-slate-200 p-2">
                <p className="mb-1 text-center text-xs text-slate-600">
                  Esta lectura marca{' '}
                  <strong className={marcaCamara === 'R' ? 'text-amber-600' : 'text-success'}>
                    {marcaCamara === 'R' ? 'retraso (R)' : 'asistió (A)'}
                  </strong>{' '}
                  <button
                    type="button"
                    onClick={() => setMarcaCamara((m) => (m === 'R' ? 'A' : 'R'))}
                    className="ml-1 rounded border border-border px-1.5 py-0.5 text-[11px] hover:border-primary hover:text-primary"
                  >
                    Cambiar a {marcaCamara === 'R' ? 'A' : 'R'}
                  </button>
                </p>
                <CameraQR
                  onScan={alEscanear}
                  onClose={() => setCamara(false)}
                  repetirTras={Infinity}
                />
                {ultimo ? (
                  <p className="mt-1 text-center text-xs text-success">Último: {ultimo}</p>
                ) : null}
              </div>
            ) : null}

            {/* Sin una segunda barra de desplazamiento en el celular: la ventana
                entera baja, y no una caja dentro de otra. */}
            <div className="rounded-lg border border-slate-200 sm:max-h-80 sm:overflow-y-auto">
              {curso.students.map((estudiante, i) => {
                const clave = claveEstudiante(estudiante, curso)
                const puesta = delDia[clave]
                return (
                  <div
                    key={clave}
                    className={`flex flex-wrap items-center gap-x-2 gap-y-1 border-b border-slate-100 px-2 py-1.5 text-sm last:border-0 ${
                      puesta ? 'bg-slate-50' : ''
                    }`}
                  >
                    <span className="w-6 shrink-0 text-xs text-slate-400">{i + 1}</span>
                    {/* El nombre entero: en el celular la fila cortaba en «APAZA
                        MAMAN…» y no se sabía a quién se marcaba. Ahí va en su propia
                        línea y los botones, grandes, debajo; en pantalla ancha, al lado. */}
                    <span className="min-w-0 flex-1 basis-[calc(100%-4rem)] break-words leading-snug sm:basis-0">
                      {estudiante.name}
                    </span>
                    {ausenciaEn(ausencias, curso.id, clave, fecha) ? (
                      // Para no marcarle falta a quien avisó que no viene.
                      <span className="shrink-0 rounded-full bg-accent-soft px-2 py-0.5 text-[11px] text-slate-700">
                        ✈️ {nombreMotivo(ausencias[curso.id][clave].motivo)} hasta el{' '}
                        {ausencias[curso.id][clave].hasta.slice(8, 10)}/
                        {ausencias[curso.id][clave].hasta.slice(5, 7)}
                      </span>
                    ) : null}
                    {puesta === 'L' && !sinClases ? (
                      // La foto del permiso respalda la licencia (29-10-2026).
                      <FotoDelPermiso
                        userId={userId}
                        cursoId={curso.id}
                        fecha={fecha}
                        clave={clave}
                        nombre={estudiante.name}
                        tiene={Boolean(permisos[`${curso.id}|${fecha}|${clave}`])}
                        onCambio={onPermisos}
                      />
                    ) : null}
                    <FichaNee.Boton
                      necesidad={neeDelCurso[clave]}
                      nombre={estudiante.name}
                      abierta={fichaAbierta === clave}
                      onClick={() => setFichaAbierta((a) => (a === clave ? null : clave))}
                    />
                    {sinClases ? (
                      <span
                        className="shrink-0 rounded-md bg-slate-200 px-2 py-1 text-xs font-bold text-slate-700"
                        title="Sin clases"
                      >
                        {MARCA_SIN_CLASES}
                      </span>
                    ) : (
                      <div
                        className={`grid w-full ${onObservaciones ? 'grid-cols-5' : 'grid-cols-4'} gap-1.5 pl-8 sm:flex sm:w-auto sm:shrink-0 sm:gap-1 sm:pl-0`}
                      >
                        {MARCAS.map((m) => (
                          <button
                            key={m.clave}
                            type="button"
                            aria-pressed={puesta === m.clave}
                            title={m.nombre}
                            onClick={() => marcar(estudiante, m.clave)}
                            className={`h-8 rounded-md border text-sm font-bold sm:h-7 sm:w-7 sm:text-xs ${
                              puesta === m.clave
                                ? 'border-primary bg-primary text-white'
                                : 'border-slate-300 text-slate-500 hover:border-primary hover:text-primary'
                            }`}
                          >
                            {m.clave}
                          </button>
                        ))}
                        {onObservaciones ? (
                          // En la misma fila que A · R · L · F: no alarga la lista.
                          <BotonObservacion
                            cuantas={tiposDelDia(observaciones, curso.id, clave, fecha).size}
                            abierta={obsAbierta === clave}
                            nombre={estudiante.name}
                            onClick={() => setObsAbierta((a) => (a === clave ? null : clave))}
                          />
                        ) : null}
                      </div>
                    )}
                    {obsAbierta === clave && onObservaciones && !sinClases ? (
                      <div className="w-full pl-8">
                        <PanelObservacion
                          puestas={tiposDelDia(observaciones, curso.id, clave, fecha)}
                          onTocar={(tipo) =>
                            onObservaciones((o) =>
                              alternarObservacion(o, { cursoId: curso.id, clave, fecha, tipo }),
                            )
                          }
                        />
                      </div>
                    ) : null}
                    {fichaAbierta === clave ? (
                      <div className="w-full pl-8">
                        <FichaNee.Panel
                          necesidad={neeDelCurso[clave]}
                          plan={planDeLaFecha}
                          fecha={fecha}
                          nee={nee}
                          onNee={onNee}
                          cursoId={curso.id}
                          clave={clave}
                        />
                      </div>
                    ) : null}
                  </div>
                )
              })}
            </div>

            <p className="text-xs text-slate-500">
              A asistió · R retraso · L licencia (con 📷 guardas la foto del permiso) · F falta · SC
              sin clases (no cuenta).
              {onObservaciones
                ? ' Con 👁 anotas lo que viste (ayudó, participó…) para respaldar el Ser.'
                : ''}{' '}
              La nota de asistencia del SER se calcula sola: la licencia no descuenta y 3 retrasos
              cuentan como una falta.
            </p>
          </>
        )}
      </div>
    </Modal>
  )
}

/** El 👁 de cada fila: abre los toques de observación; muestra cuántas lleva hoy. */
function BotonObservacion({ cuantas, abierta, nombre, onClick }) {
  return (
    <button
      type="button"
      onClick={onClick}
      aria-expanded={abierta}
      aria-label={`Observaciones de ${nombre}`}
      title="Anotar lo que viste en clase"
      className={`h-8 rounded-md border px-1 text-sm font-semibold sm:h-7 sm:min-w-7 sm:text-xs ${
        cuantas ? 'border-success/50 bg-success/10 text-success' : 'border-slate-300 text-slate-500'
      }`}
    >
      👁{cuantas ? ` ${cuantas}` : ''}
    </button>
  )
}

/** Los toques: tocar anota para hoy; tocar otra vez deshace. */
function PanelObservacion({ puestas, onTocar }) {
  return (
    <div className="mt-1 flex flex-wrap gap-1.5 rounded-lg bg-slate-50 p-2">
      {TIPOS_OBSERVACION.map((t) => {
        const puesta = puestas.has(t.id)
        const color = t.positiva
          ? 'border-success bg-success text-white'
          : 'border-danger bg-danger text-white'
        return (
          <button
            key={t.id}
            type="button"
            aria-pressed={puesta}
            onClick={() => onTocar(t.id)}
            className={`rounded-full border px-2.5 py-1 text-xs ${puesta ? color : 'border-slate-300 bg-card text-slate-700'}`}
          >
            {t.icono} {t.texto}
          </button>
        )
      })}
    </div>
  )
}
