import { useEffect, useState } from 'react'
import Card from './ui/Card.jsx'
import Input from './ui/Input.jsx'
import Select from './ui/Select.jsx'
import { fetchAdaptaciones } from '../lib/catalogoQueries.js'
import { temasDeAdaptacion, alternarTemaAdaptado } from '../lib/adaptacionesTemas.js'
import {
  fundir,
  alternarPlantilla,
  plantillaMarcada,
  plantillaElegida,
} from '../lib/adaptacionesPlantillas.js'

/**
 * Sección plegable para llenar las adaptaciones curriculares del PDC.
 * Es a nivel de PDC (una sola sección para todo el plan), igual que el
 * documento oficial SEP. Si se deja vacía, el documento sale como antes.
 *
 * Las sugerencias provienen del banco precargado cat_adaptaciones (genérico
 * por tipo de NEE). Se cargan una sola vez al abrir la sección y se filtran
 * en cliente. Si el banco no carga (offline / sin datos), el formulario sigue
 * funcionando de forma 100% manual.
 *
 * valor = { general: string, significativas: [{ contenido, tipo, tipoOtro, adaptacion, criterio }] }
 */

// Los grupos que nombra la RM 0001/2026: discapacidad (art. 34), talento
// extraordinario (art. 36), dificultades de aprendizaje generales y específicas
// (art. 35), TEA (art. 37) y vulnerabilidad o desventaja social (art. 38). Las
// situaciones temporales —enfermedad, embarazo, duelo, movilidad— también
// generan necesidades educativas y faltaban en la lista.
export const TIPOS_NEE = [
  'Discapacidad',
  'Dificultad de aprendizaje',
  'TEA',
  'TDAH',
  'Talento extraordinario',
  'Vulnerabilidad',
  'Situación temporal',
  'Otro',
]

const ICONO_NEE = {
  Discapacidad: '♿',
  'Talento extraordinario': '🌟',
  TDAH: '⚡',
  TEA: '🧩',
  'Dificultad de aprendizaje': '📚',
  Vulnerabilidad: '🏠',
  'Situación temporal': '⏳',
  Otro: '✏️',
}

// En el orden de la REGLA DE MÍNIMA ALTERACIÓN: primero lo que permite alcanzar
// el mismo objetivo sin tocarlo, y sólo al final lo que altera el alcance. Los
// tres últimos exigen justificación, coordinación y seguimiento.
const CAT_LABEL = {
  acceso: 'Acceso',
  organizacion: 'Organización',
  metodologia: 'Metodología',
  tiempo: 'Tiempo',
  materiales: 'Materiales',
  evaluacion: 'Evaluación',
  enriquecimiento: 'Enriquecimiento',
  priorizacion: 'Priorización',
  contenido: 'Contenido',
}

/** Las que cambian el alcance del aprendizaje, no sólo cómo se accede a él. */
const CAT_ALTERA_ALCANCE = ['priorizacion', 'contenido']

// Los cuatro momentos metodológicos del PDC. La guía pide decir en cuál entra
// la adaptación: «tiempo adicional» no significa lo mismo en la práctica que en
// la producción.
const MOMENTOS_ADAPTACION = ['Práctica', 'Teoría', 'Valoración', 'Producción', 'Evaluación']

export const adaptacionesVacias = () => ({ general: '', significativas: [] })
// `barrera`, `momento`, `responsable` e `indicador` son los que pide la guía
// 2026 (§8): sin ellos una adaptación no se puede aplicar ni comprobar. Van
// después de los campos de siempre para que un PDC guardado antes siga
// abriéndose igual: los que falten quedan vacíos.
const estudianteVacio = () => ({
  contenido: '',
  tipo: '',
  tipoOtro: '',
  adaptacion: '',
  criterio: '',
  barrera: '',
  momento: '',
  responsable: '',
  indicador: '',
})

const TEXTAREA_CLS =
  'w-full rounded-xl border border-border bg-card px-3.5 py-2.5 text-sm text-slate-800 ' +
  'placeholder:text-slate-400 transition-shadow resize-y ' +
  'focus:outline-none focus:ring-2 focus:ring-primary/40 focus:border-primary'


export default function AdaptacionesCurriculares({ valor, onChange, contenidosDelPlan = [] }) {
  const [abierto, setAbierto] = useState(false)
  const [banco, setBanco] = useState([])
  const v = valor ?? adaptacionesVacias()
  const general = v.general ?? ''
  const significativas = v.significativas ?? []

  // Cargar el banco la primera vez que se abre la sección (lazy).
  useEffect(() => {
    if (!abierto || banco.length > 0) return
    let activo = true
    fetchAdaptaciones()
      .then((rows) => {
        if (activo) setBanco(rows)
      })
      .catch((e) => console.warn('No se pudo cargar el banco de adaptaciones:', e?.message))
    return () => {
      activo = false
    }
  }, [abierto, banco.length])

  const plantillasGenerales = banco.filter((a) => a.ambito === 'general')

  const setGeneral = (texto) => onChange({ ...v, general: texto })
  const setSignificativas = (lista) => onChange({ ...v, significativas: lista })
  // Al agregar un estudiante, si el plan tiene un único tema lo prefijamos: el
  // estudiante avanza el MISMO tema que el resto.
  const agregar = () => {
    const base = estudianteVacio()
    if (contenidosDelPlan.length === 1) base.contenido = contenidosDelPlan[0].titulo
    setSignificativas([...significativas, base])
  }
  const quitar = (i) => setSignificativas(significativas.filter((_, idx) => idx !== i))
  const actualizar = (i, parcial) =>
    setSignificativas(significativas.map((e, idx) => (idx === i ? { ...e, ...parcial } : e)))

  // Aplica una sugerencia del banco a un estudiante (funde con lo ya escrito).
  const aplicarSugerencia = (i, sug) => {
    const e = significativas[i]
    actualizar(i, {
      adaptacion: fundir(e.adaptacion, sug.adaptacion),
      criterio: sug.criterio ? fundir(e.criterio, sug.criterio) : e.criterio,
      barrera: sug.barrera ? fundir(e.barrera ?? '', sug.barrera) : (e.barrera ?? ''),
      indicador: sug.indicador ? fundir(e.indicador ?? '', sug.indicador) : (e.indicador ?? ''),
    })
  }

  // Funde TODAS las sugerencias dadas sobre el texto base de cada campo.
  const fundirSugerencias = (sugs, base = {}) => ({
    adaptacion: sugs.reduce((acc, s) => fundir(acc, s.adaptacion), base.adaptacion ?? ''),
    criterio: sugs.reduce((acc, s) => (s.criterio ? fundir(acc, s.criterio) : acc), base.criterio ?? ''),
    // La barrera y el indicador viajan con la sugerencia: son la mitad que
    // convierte «más tiempo» en una adaptación que se puede comprobar.
    barrera: sugs.reduce((acc, s) => (s.barrera ? fundir(acc, s.barrera) : acc), base.barrera ?? ''),
    indicador: sugs.reduce(
      (acc, s) => (s.indicador ? fundir(acc, s.indicador) : acc),
      base.indicador ?? '',
    ),
  })

  // Elegir el tipo de NEE. Si Adaptación y Criterio están vacíos, autocompleta
  // con todos los presembrados del banco para ese tipo (editable después).
  const elegirTipo = (i, t) => {
    const e = significativas[i]
    const sugs = banco.filter((a) => a.ambito === 'significativa' && a.tipo_nee === t)
    const vacio = !(e.adaptacion ?? '').trim() && !(e.criterio ?? '').trim()
    actualizar(i, vacio && sugs.length ? { tipo: t, ...fundirSugerencias(sugs) } : { tipo: t })
  }

  // Botón "Autocompletar": funde todos los presembrados del tipo actual sobre lo ya escrito.
  const autocompletar = (i) => {
    const e = significativas[i]
    const sugs = banco.filter((a) => a.ambito === 'significativa' && a.tipo_nee === e.tipo)
    if (!sugs.length) return
    actualizar(i, fundirSugerencias(sugs, e))
  }

  const cuantos = (general.trim() ? 1 : 0) + significativas.length

  return (
    <Card className="overflow-hidden">
      <button
        type="button"
        onClick={() => setAbierto(!abierto)}
        className="w-full flex items-center justify-between px-4 py-3 text-left"
      >
        <span className="text-sm font-semibold text-slate-700 flex items-center gap-2">
          ♿ Adaptaciones curriculares
          <span className="font-normal text-slate-400">(opcional)</span>
          {cuantos > 0 && (
            <span className="inline-flex items-center justify-center rounded-full bg-primary/10 text-primary text-xs font-semibold px-2 py-0.5">
              {cuantos}
            </span>
          )}
        </span>
        <svg
          className={`h-4 w-4 text-slate-400 transition-transform ${abierto ? 'rotate-180' : ''}`}
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
          strokeWidth={2}
        >
          <path strokeLinecap="round" strokeLinejoin="round" d="m19.5 8.25-7.5 7.5-7.5-7.5" />
        </svg>
      </button>

      {abierto && (
        <div className="px-4 pb-4 pt-4 space-y-5 border-t border-border">
          {/* Adaptaciones generales (texto) */}
          <div>
            <label htmlFor="adapt-general" className="block text-sm font-medium text-slate-700 mb-1">
              Adaptaciones generales
            </label>
            <p className="text-xs text-slate-500 mb-2">
              Para estudiantes con dificultades de aprendizaje generales o específicas, o con ritmos
              de aprendizaje distintos.
            </p>
            <textarea
              id="adapt-general"
              className={TEXTAREA_CLS}
              rows={3}
              value={general}
              onChange={(e) => setGeneral(e.target.value)}
              placeholder="Ej: Se brindará más tiempo en las actividades, apoyo individualizado y material complementario para estudiantes con ritmo de aprendizaje más lento…"
            />
            {plantillasGenerales.length > 0 && (
              <BancoDesplegable
                titulo={
                  plantillaElegida(general, plantillasGenerales)?.etiqueta ??
                  `Plantillas (${plantillasGenerales.length})`
                }
                items={plantillasGenerales}
                estaMarcada={(p) => plantillaMarcada(general, p)}
                onElegir={(p) => setGeneral(alternarPlantilla(general, p, plantillasGenerales))}
              />
            )}
          </div>

          {/* Adaptaciones significativas (por estudiante) */}
          <div>
            <p className="text-sm font-medium text-slate-700">
              Adaptaciones significativas por estudiante
            </p>
            <p className="text-xs text-slate-500 mb-2">
              Estudiantes con discapacidad, dificultades de aprendizaje, TEA, talento
              extraordinario, vulnerabilidad o una situación temporal.
            </p>
            {/* Dos reglas de la guía 2026 que se olvidan justo aquí: el PDC
                circula por dirección y distrito, y empezar por lo que menos
                altera el currículo es lo que manda el reglamento. */}
            <p className="mb-3 rounded-lg bg-surface px-3 py-2 text-[11px] text-slate-500">
              Usa iniciales o un código, no el nombre completo ni el diagnóstico clínico. Y empieza
              por lo que no toca el objetivo —acceso, organización, metodología, tiempo,
              materiales, evaluación—: sólo si eso no alcanza se prioriza o se cambia un contenido,
              con respaldo y coordinación.
            </p>

            {significativas.length === 0 && (
              <div className="rounded-xl border border-dashed border-border bg-card/50 p-4 text-center">
                <p className="text-2xl" aria-hidden="true">
                  ♿
                </p>
                <p className="mt-1 text-sm text-slate-600">
                  Agrega un estudiante con necesidad educativa específica.
                </p>
                <p className="text-xs text-slate-500">
                  Eliges la necesidad y la app te sugiere adaptaciones del banco oficial.
                </p>
              </div>
            )}

            <div className="space-y-3">
              {significativas.map((e, i) => {
                const sugerencias = e.tipo
                  ? banco.filter((a) => a.ambito === 'significativa' && a.tipo_nee === e.tipo)
                  : []
                const temasAdaptados = temasDeAdaptacion(e)
                // Los que el maestro eligió y ya no están en el plan: se siguen
                // mostrando para poder desmarcarlos, no se borran solos.
                const fueraDelPlan = temasAdaptados.filter(
                  (t) => !contenidosDelPlan.some((c) => c.titulo === t),
                )
                // El contenido se ancla a los temas del plan. Texto libre SOLO como
                // respaldo cuando el plan todavía no tiene temas elegidos.
                const usarLibre = contenidosDelPlan.length === 0
                const yaAplicada = (sug) =>
                  (e.adaptacion ?? '').includes((sug.adaptacion ?? '').trim())
                return (
                  <div key={i} className="rounded-xl border border-border bg-card/60 p-3 space-y-3">
                    <div className="flex items-center justify-between">
                      <span className="text-xs font-semibold text-slate-500">
                        Estudiante {i + 1}
                      </span>
                      <button
                        type="button"
                        onClick={() => quitar(i)}
                        className="text-xs font-medium text-danger hover:underline"
                      >
                        Quitar
                      </button>
                    </div>

                    {/* 1) Necesidad educativa — chips */}
                    <div>
                      <p className="block text-sm font-medium text-slate-700 mb-1.5">
                        ¿Qué necesidad educativa tiene?
                      </p>
                      <div className="flex flex-wrap gap-1.5">
                        {TIPOS_NEE.map((t) => (
                          <button
                            key={t}
                            type="button"
                            onClick={() => elegirTipo(i, t)}
                            className={`inline-flex items-center gap-1.5 rounded-lg border-2 px-2.5 py-1.5 text-xs font-medium transition-colors ${
                              e.tipo === t
                                ? 'border-primary bg-primary/5 text-primary'
                                : 'border-border bg-card text-slate-600 hover:border-primary/50'
                            }`}
                          >
                            <span aria-hidden="true">{ICONO_NEE[t]}</span>
                            {t}
                          </button>
                        ))}
                      </div>
                      {e.tipo === 'Otro' && (
                        <Input
                          className="mt-2"
                          label="Especifica cuál"
                          name={`adapt-otro-${i}`}
                          value={e.tipoOtro}
                          onChange={(ev) => actualizar(i, { tipoOtro: ev.target.value })}
                          placeholder="Especifica la necesidad"
                        />
                      )}
                    </div>

                    {/* 2) Sugerencias del banco — visibles, un toque las aplica */}
                    {e.tipo && sugerencias.length > 0 && (
                      <div>
                        <div className="mb-1.5 flex flex-wrap items-center justify-between gap-2">
                          <p className="text-xs font-medium text-slate-600">
                            💡 Sugerencias para {e.tipo}
                          </p>
                          <button
                            type="button"
                            onClick={() => autocompletar(i)}
                            className="inline-flex items-center gap-1 rounded-lg bg-primary px-2.5 py-1 text-xs font-semibold text-white transition-colors hover:bg-primary/90"
                          >
                            ✨ Autocompletar con el banco
                          </button>
                        </div>
                        <p className="mb-1.5 text-[11px] text-slate-400">
                          Se rellena solo al elegir la necesidad; toca una sugerencia para sumarla por
                          separado.
                        </p>
                        <div className="grid gap-1.5">
                          {sugerencias.map((sug) => {
                            const aplicada = yaAplicada(sug)
                            return (
                              <button
                                key={sug.id}
                                type="button"
                                onClick={() => aplicarSugerencia(i, sug)}
                                aria-pressed={aplicada}
                                className={`w-full rounded-lg border px-3 py-2 text-left transition-colors ${
                                  aplicada
                                    ? 'border-success bg-success/5'
                                    : 'border-border bg-card hover:border-primary hover:bg-primary/5'
                                }`}
                              >
                                <div className="flex items-center gap-2">
                                  {sug.categoria && (
                                    <span className="shrink-0 rounded bg-slate-100 px-1.5 py-0.5 text-[10px] font-semibold uppercase text-slate-600">
                                      {CAT_LABEL[sug.categoria] ?? sug.categoria}
                                    </span>
                                  )}
                                  <span className="text-xs font-semibold text-slate-700">
                                    {sug.etiqueta}
                                  </span>
                                  {aplicada && (
                                    <span className="ml-auto shrink-0 text-xs font-semibold text-success">
                                      ✓ aplicada
                                    </span>
                                  )}
                                </div>
                                <p className="mt-1 line-clamp-2 text-xs text-slate-500">
                                  {sug.adaptacion}
                                </p>
                                {/* La barrera es lo que hace elegible una
                                    sugerencia: se adapta ante una barrera
                                    concreta, no ante un diagnóstico. */}
                                {sug.barrera && (
                                  <p className="mt-1 text-[11px] text-slate-400">
                                    Resuelve: {sug.barrera}
                                  </p>
                                )}
                                {CAT_ALTERA_ALCANCE.includes(sug.categoria) && (
                                  <p className="mt-1 text-[11px] font-medium text-amber-600">
                                    ⚠ Cambia el alcance del aprendizaje: requiere respaldo y
                                    coordinación con el CEE.
                                  </p>
                                )}
                              </button>
                            )
                          })}
                        </div>
                      </div>
                    )}
                    {e.tipo && sugerencias.length === 0 && (
                      <p className="text-xs text-slate-400 italic">
                        No hay sugerencias en el banco para este tipo. Descríbela abajo.
                      </p>
                    )}

                    {/* 3) Contenido del plan (el estudiante avanza el MISMO tema) */}
                    {usarLibre ? (
                      <Input
                        label="Contenido"
                        name={`adapt-cont-${i}`}
                        helper="Aún no hay temas en el plan; elígelos arriba para anclar la adaptación."
                        value={e.contenido}
                        onChange={(ev) => actualizar(i, { contenido: ev.target.value })}
                        placeholder="Contenido al que se adapta"
                      />
                    ) : (
                      /* Un estudiante puede necesitar adaptación en varios temas
                         del trimestre, no en uno solo: por eso son casillas y no
                         una lista desplegable. */
                      <fieldset className="min-w-0">
                        <legend className="block text-sm font-medium text-slate-700">
                          Temas del plan que se adaptan
                        </legend>
                        <p className="text-xs text-slate-500 mb-1.5">
                          Marca todos los que necesite. Avanza los mismos temas que el resto; abajo
                          describes la adaptación y el criterio.
                        </p>
                        <div className="space-y-1.5">
                          {contenidosDelPlan.map((c, idx) => {
                            const marcado = temasAdaptados.includes(c.titulo)
                            return (
                              <label
                                key={idx}
                                className={`flex cursor-pointer items-start gap-2.5 rounded-lg border-2 px-3 py-2 text-xs transition-colors ${
                                  marcado
                                    ? 'border-primary bg-primary/5'
                                    : 'border-border bg-card hover:border-primary/50'
                                }`}
                              >
                                <input
                                  type="checkbox"
                                  className="mt-0.5 h-4 w-4 shrink-0 accent-primary"
                                  checked={marcado}
                                  onChange={() =>
                                    actualizar(i, {
                                      contenido: alternarTemaAdaptado(e, c.titulo, contenidosDelPlan),
                                    })
                                  }
                                />
                                <span className={marcado ? 'text-primary' : 'text-slate-600'}>
                                  {c.area && (
                                    <span className="font-semibold">{c.area} — </span>
                                  )}
                                  {c.titulo}
                                </span>
                              </label>
                            )
                          })}
                          {fueraDelPlan.map((t) => (
                            <label
                              key={t}
                              className="flex cursor-pointer items-start gap-2.5 rounded-lg border-2 border-amber-300 bg-amber-50 px-3 py-2 text-xs"
                            >
                              <input
                                type="checkbox"
                                className="mt-0.5 h-4 w-4 shrink-0 accent-primary"
                                checked
                                onChange={() =>
                                  actualizar(i, {
                                    contenido: alternarTemaAdaptado(e, t, contenidosDelPlan),
                                  })
                                }
                              />
                              <span className="text-amber-800">
                                {t} <span className="font-semibold">(ya no está en el plan)</span>
                              </span>
                            </label>
                          ))}
                        </div>
                        <p className="mt-1.5 text-xs text-slate-500">
                          {temasAdaptados.length === 0
                            ? 'Todavía no marcaste ningún tema.'
                            : `${temasAdaptados.length} de ${contenidosDelPlan.length} temas marcados.`}
                        </p>
                      </fieldset>
                    )}

                    {/* 4) La barrera primero: se adapta ante una barrera
                        observable, no ante una etiqueta diagnóstica. */}
                    <div>
                      <label
                        htmlFor={`adapt-barrera-${i}`}
                        className="block text-sm font-medium text-slate-700 mb-1.5"
                      >
                        Barrera observada o potencialidad
                      </label>
                      <textarea
                        id={`adapt-barrera-${i}`}
                        className={TEXTAREA_CLS}
                        rows={2}
                        value={e.barrera ?? ''}
                        onChange={(ev) => actualizar(i, { barrera: ev.target.value })}
                        placeholder="Ej.: pierde pasos cuando la consigna es larga y sólo oral, aunque comprende el contenido"
                      />
                      <p className="mt-1 text-[11px] text-slate-500">
                        Describe qué se observa en la tarea, no el diagnóstico. «Tiene dislexia» no
                        dice qué adaptar; «comprende al escuchar, pierde información al leer
                        párrafos largos» sí.
                      </p>
                    </div>

                    {/* 5) Adaptación y criterio */}
                    <div>
                      <label
                        htmlFor={`adapt-adaptacion-${i}`}
                        className="block text-sm font-medium text-slate-700 mb-1.5"
                      >
                        Adaptación
                      </label>
                      <textarea
                        id={`adapt-adaptacion-${i}`}
                        className={TEXTAREA_CLS}
                        rows={2}
                        value={e.adaptacion}
                        onChange={(ev) => actualizar(i, { adaptacion: ev.target.value })}
                        placeholder="Qué se adapta y cómo: acceso, contenido, metodología, evaluación…"
                      />
                    </div>

                    <div>
                      <label
                        htmlFor={`adapt-criterio-${i}`}
                        className="block text-sm font-medium text-slate-700 mb-1.5"
                      >
                        Criterio de evaluación
                      </label>
                      <textarea
                        id={`adapt-criterio-${i}`}
                        className={TEXTAREA_CLS}
                        rows={2}
                        value={e.criterio}
                        onChange={(ev) => actualizar(i, { criterio: ev.target.value })}
                        placeholder="Cómo se evaluará a este estudiante"
                      />
                    </div>

                    {/* 5) Lo que pide la guía 2026 para que la adaptación se
                        pueda aplicar y comprobar: en qué momento entra, quién
                        la prepara y cómo se sabrá si funcionó. */}
                    <div className="grid gap-3 sm:grid-cols-2">
                      <Select
                        label="¿En qué momento se aplica?"
                        name={`adapt-momento-${i}`}
                        value={e.momento ?? ''}
                        onChange={(ev) => actualizar(i, { momento: ev.target.value })}
                      >
                        <option value="">Todo el desarrollo</option>
                        {MOMENTOS_ADAPTACION.map((m) => (
                          <option key={m} value={m}>
                            {m}
                          </option>
                        ))}
                      </Select>
                      <Input
                        label="¿Quién la prepara?"
                        name={`adapt-resp-${i}`}
                        value={e.responsable ?? ''}
                        onChange={(ev) => actualizar(i, { responsable: ev.target.value })}
                        placeholder="Ej.: maestra de área, maestro de apoyo del CEE"
                      />
                    </div>

                    <div>
                      <label
                        htmlFor={`adapt-indicador-${i}`}
                        className="block text-sm font-medium text-slate-700 mb-1.5"
                      >
                        ¿Cómo sabremos si funcionó?
                      </label>
                      <textarea
                        id={`adapt-indicador-${i}`}
                        className={TEXTAREA_CLS}
                        rows={2}
                        value={e.indicador ?? ''}
                        onChange={(ev) => actualizar(i, { indicador: ev.target.value })}
                        placeholder="Ej.: ejecuta los tres pasos con una sola señal de apoyo"
                      />
                      <p className="mt-1 text-[11px] text-slate-500">
                        Sin un indicador observable no hay forma de decidir si el apoyo se
                        mantiene, se ajusta o se retira.
                      </p>
                    </div>
                  </div>
                )
              })}
            </div>

            <button
              type="button"
              onClick={agregar}
              className="mt-3 w-full rounded-xl border-2 border-dashed border-border py-2 text-sm font-medium text-slate-600 hover:border-primary hover:text-primary transition-colors"
            >
              + Agregar estudiante
            </button>
          </div>
        </div>
      )}
    </Card>
  )
}

/**
 * Desplegable que lista piezas del banco. Al elegir una, llama onElegir(item) y
 * CIERRA la lista.
 *
 * Antes quedaba abierta para poder encadenar varias, pero la plantilla se elige
 * de una en una: la lista tapaba el campo donde acababa de escribirse el texto,
 * así que el maestro no veía el resultado de lo que había pulsado y volvía a
 * pulsar. Cerrarla deja a la vista lo aplicado; para poner otra, se reabre.
 */
function BancoDesplegable({ titulo, items, onElegir, estaMarcada, conCategoria = false }) {
  const [open, setOpen] = useState(false)
  // Al elegir se cierra: quedarse abierta tapaba el campo donde acaba de
  // escribirse el texto. Al desmarcar se queda abierta, para poder poner otra
  // sin volver a desplegar.
  const elegir = (it) => {
    const yaEstaba = estaMarcada?.(it)
    onElegir(it)
    if (!yaEstaba) setOpen(false)
  }
  return (
    <div className="mt-2">
      <button
        type="button"
        onClick={() => setOpen(!open)}
        className="inline-flex items-center gap-1.5 text-xs font-semibold text-primary hover:underline"
      >
        💡 {titulo}
        <svg
          className={`h-3 w-3 transition-transform ${open ? 'rotate-180' : ''}`}
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
          strokeWidth={2}
        >
          <path strokeLinecap="round" strokeLinejoin="round" d="m19.5 8.25-7.5 7.5-7.5-7.5" />
        </svg>
      </button>
      {open && (
        <div className="mt-2 space-y-1.5">
          {items.map((it) => {
            // Mismo lenguaje visual que los botones de necesidad educativa:
            // borde de 2 y fondo del primario cuando está elegido.
            const marcada = Boolean(estaMarcada?.(it))
            return (
              <button
                key={it.id}
                type="button"
                aria-pressed={estaMarcada ? marcada : undefined}
                onClick={() => elegir(it)}
                className={`w-full text-left rounded-lg border-2 px-3 py-2 transition-colors ${
                  marcada
                    ? 'border-primary bg-primary/5'
                    : 'border-border bg-card hover:border-primary/50'
                }`}
              >
                <div className="flex items-center gap-2">
                  {conCategoria && it.categoria && (
                    <span className="shrink-0 rounded bg-slate-100 text-slate-600 text-[10px] font-semibold uppercase px-1.5 py-0.5">
                      {CAT_LABEL[it.categoria] ?? it.categoria}
                    </span>
                  )}
                  <span
                    className={`text-xs font-semibold ${marcada ? 'text-primary' : 'text-slate-700'}`}
                  >
                    {it.etiqueta}
                  </span>
                  {marcada && (
                    <span className="ml-auto shrink-0 text-xs font-semibold text-primary">
                      ✓ Elegida
                    </span>
                  )}
                </div>
                <p
                  className={`mt-1 text-xs line-clamp-2 ${marcada ? 'text-primary/80' : 'text-slate-500'}`}
                >
                  {it.adaptacion}
                </p>
              </button>
            )
          })}
        </div>
      )}
    </div>
  )
}
