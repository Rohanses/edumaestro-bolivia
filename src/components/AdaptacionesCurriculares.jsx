import { useEffect, useId, useState } from 'react'
import Card from './ui/Card.jsx'
import Input from './ui/Input.jsx'
import Select from './ui/Select.jsx'
import { fetchAdaptaciones } from '../lib/catalogoQueries.js'
import { temasDeAdaptacion, alternarTemaAdaptado } from '../lib/adaptacionesTemas.js'
import { fundir, alternarPlantilla, plantillaMarcada } from '../lib/adaptacionesPlantillas.js'

/**
 * Las adaptaciones curriculares del PDC (ver el componente, más abajo).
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


/**
 * Todos los temas del plan, en su orden, en el formato en que se guardan (una
 * línea por tema, ver `adaptacionesTemas.js`).
 */
const todosLosTemas = (contenidosDelPlan) =>
  contenidosDelPlan
    .map((c) => c?.titulo)
    .filter(Boolean)
    .join('\n')

/**
 * Las adaptaciones curriculares del PDC.
 *
 * POR QUÉ ASÍ. De 822 PDC de un mes, 97 llevaban adaptaciones, pero sólo 30
 * llenaban la barrera y 11 dejaban a un estudiante sin la necesidad elegida: el
 * formulario pedía nueve campos por estudiante y se abandonaba a medias. Ahora
 * el recorrido corto es UNA decisión —la necesidad— y todo lo demás se llena
 * solo desde el banco oficial; los nueve campos siguen ahí, en «Ver y editar
 * detalles», y llegan al documento igual que antes.
 */
export default function AdaptacionesCurriculares({ valor, onChange, contenidosDelPlan = [] }) {
  const [banco, setBanco] = useState([])
  const [verGeneral, setVerGeneral] = useState(false)
  // Qué estudiantes tienen los detalles abiertos (por índice).
  const [detallesAbiertos, setDetallesAbiertos] = useState({})
  const v = valor ?? adaptacionesVacias()
  const general = v.general ?? ''
  const significativas = v.significativas ?? []

  // El banco se pide al montar: la sección ya no está plegada y elegir la
  // necesidad tiene que poder autocompletar en el acto.
  useEffect(() => {
    let activo = true
    fetchAdaptaciones()
      .then((rows) => {
        if (activo) setBanco(rows ?? [])
      })
      .catch((e) => console.warn('No se pudo cargar el banco de adaptaciones:', e?.message))
    return () => {
      activo = false
    }
  }, [])

  const plantillasGenerales = banco.filter((a) => a.ambito === 'general')
  const mostrarGeneral = verGeneral || general.trim().length > 0

  const setGeneral = (texto) => onChange({ ...v, general: texto })
  const setSignificativas = (lista) => onChange({ ...v, significativas: lista })

  const agregar = () => {
    setSignificativas([...significativas, estudianteVacio()])
  }
  const quitar = (i) => {
    setSignificativas(significativas.filter((_, idx) => idx !== i))
    setDetallesAbiertos({})
  }
  const actualizar = (i, parcial) =>
    setSignificativas(significativas.map((e, idx) => (idx === i ? { ...e, ...parcial } : e)))
  const alternarDetalles = (i) => setDetallesAbiertos((d) => ({ ...d, [i]: !d[i] }))

  const sugerenciasDe = (tipo) =>
    banco.filter((a) => a.ambito === 'significativa' && a.tipo_nee === tipo)

  // Suma una sugerencia del banco a lo ya escrito.
  const aplicarSugerencia = (i, sug) => {
    const e = significativas[i]
    actualizar(i, {
      adaptacion: fundir(e.adaptacion, sug.adaptacion),
      criterio: sug.criterio ? fundir(e.criterio, sug.criterio) : e.criterio,
      barrera: sug.barrera ? fundir(e.barrera ?? '', sug.barrera) : (e.barrera ?? ''),
      indicador: sug.indicador ? fundir(e.indicador ?? '', sug.indicador) : (e.indicador ?? ''),
    })
  }

  // Funde TODAS las sugerencias dadas sobre el texto base de cada campo. La
  // barrera y el indicador viajan con la sugerencia: son la mitad que convierte
  // «más tiempo» en una adaptación que se puede comprobar.
  const fundirSugerencias = (sugs, base = {}) => ({
    adaptacion: sugs.reduce((acc, s) => fundir(acc, s.adaptacion), base.adaptacion ?? ''),
    criterio: sugs.reduce((acc, s) => (s.criterio ? fundir(acc, s.criterio) : acc), base.criterio ?? ''),
    barrera: sugs.reduce((acc, s) => (s.barrera ? fundir(acc, s.barrera) : acc), base.barrera ?? ''),
    indicador: sugs.reduce(
      (acc, s) => (s.indicador ? fundir(acc, s.indicador) : acc),
      base.indicador ?? '',
    ),
  })

  /**
   * Elegir la necesidad es la ÚNICA decisión obligatoria. Si la adaptación y el
   * criterio están vacíos, se llenan con el banco oficial de ese tipo; si no hay
   * ningún tema marcado, se marcan todos los del plan (el estudiante avanza los
   * mismos temas que el curso). Todo queda editable en los detalles.
   */
  const elegirTipo = (i, t) => {
    const e = significativas[i]
    const sugs = sugerenciasDe(t)
    const vacio = !(e.adaptacion ?? '').trim() && !(e.criterio ?? '').trim()
    const cambios = { tipo: t }
    if (vacio && sugs.length) Object.assign(cambios, fundirSugerencias(sugs))
    if (!temasDeAdaptacion(e).length && contenidosDelPlan.length) {
      cambios.contenido = todosLosTemas(contenidosDelPlan)
    }
    actualizar(i, cambios)
    // Sin banco para ese tipo —o «Otro»— no hay nada que autocompletar: los
    // detalles se abren porque ahí es donde se escribe.
    if (!sugs.length) setDetallesAbiertos((d) => ({ ...d, [i]: true }))
  }

  const autocompletar = (i) => {
    const e = significativas[i]
    const sugs = sugerenciasDe(e.tipo)
    if (!sugs.length) return
    actualizar(i, fundirSugerencias(sugs, e))
  }

  const cuantos = (general.trim() ? 1 : 0) + significativas.length
  const nada = !mostrarGeneral && significativas.length === 0

  return (
    <Card className="overflow-hidden">
      <div className="px-4 pt-3 pb-4 space-y-4">
        <div className="flex items-center justify-between gap-2">
          <h3 className="flex items-center gap-2 text-sm font-semibold text-slate-700">
            ♿ Adaptaciones curriculares
            <span className="font-normal text-slate-400">(opcional)</span>
            {cuantos > 0 && (
              <span className="inline-flex items-center justify-center rounded-full bg-primary/10 px-2 py-0.5 text-xs font-semibold text-primary">
                {cuantos}
              </span>
            )}
          </h3>
        </div>

        {nada && (
          <p className="-mt-2 text-sm text-slate-600">¿Algún estudiante necesita apoyo? Elige para quién.</p>
        )}

        {/* Para todo el curso: las plantillas a la vista, se marcan y desmarcan.
            Antes vivían en una lista desplegable que tapaba el texto recién
            escrito. */}
        {mostrarGeneral && (
          <div>
            <p className="text-sm font-medium text-slate-700">Para todo el curso</p>
            <p className="mb-2 text-xs text-slate-500">
              Toca las que vas a aplicar; puedes elegir varias y ajustar el texto.
            </p>
            {plantillasGenerales.length > 0 && (
              <div className="mb-2 flex flex-wrap gap-1.5">
                {plantillasGenerales.map((p) => {
                  const marcada = plantillaMarcada(general, p)
                  return (
                    <button
                      key={p.id}
                      type="button"
                      aria-pressed={marcada}
                      title={p.adaptacion}
                      onClick={() => setGeneral(alternarPlantilla(general, p, plantillasGenerales))}
                      className={`rounded-lg border-2 px-2.5 py-1.5 text-xs font-medium transition-colors ${
                        marcada
                          ? 'border-primary bg-primary/5 text-primary'
                          : 'border-border bg-card text-slate-600 hover:border-primary/50'
                      }`}
                    >
                      {marcada ? '✓ ' : ''}
                      {p.etiqueta}
                    </button>
                  )
                })}
              </div>
            )}
            <textarea
              aria-label="Adaptaciones para todo el curso"
              className={TEXTAREA_CLS}
              rows={3}
              value={general}
              onChange={(e) => setGeneral(e.target.value)}
              placeholder="O escribe la tuya: más tiempo en las actividades, apoyo individual, material complementario…"
            />
          </div>
        )}

        {/* Por estudiante */}
        {significativas.length > 0 && (
          <div className="space-y-3">
            <p className="rounded-lg bg-surface px-3 py-2 text-[11px] text-slate-500">
              Usa iniciales o un código, no el nombre ni el diagnóstico clínico. Y empieza por lo
              que no toca el objetivo —acceso, tiempo, materiales, evaluación—: sólo si eso no
              alcanza se prioriza o se cambia un contenido, con respaldo y coordinación.
            </p>
            {significativas.map((e, i) => (
              <TarjetaEstudiante
                key={i}
                numero={i + 1}
                estudiante={e}
                contenidosDelPlan={contenidosDelPlan}
                sugerencias={e.tipo ? sugerenciasDe(e.tipo) : []}
                detalles={!!detallesAbiertos[i]}
                onDetalles={() => alternarDetalles(i)}
                onQuitar={() => quitar(i)}
                onTipo={(t) => elegirTipo(i, t)}
                onCambiar={(parcial) => actualizar(i, parcial)}
                onSugerencia={(sug) => aplicarSugerencia(i, sug)}
                onAutocompletar={() => autocompletar(i)}
              />
            ))}
          </div>
        )}

        <div className="flex flex-wrap gap-2">
          {!mostrarGeneral && (
            <button
              type="button"
              onClick={() => setVerGeneral(true)}
              className="flex-1 rounded-xl border-2 border-dashed border-border px-3 py-2 text-sm font-medium text-slate-600 transition-colors hover:border-primary hover:text-primary"
            >
              + Para todo el curso
            </button>
          )}
          <button
            type="button"
            onClick={agregar}
            className="flex-1 rounded-xl border-2 border-dashed border-border px-3 py-2 text-sm font-medium text-slate-600 transition-colors hover:border-primary hover:text-primary"
          >
            {significativas.length ? '+ Otro estudiante' : '+ Para un estudiante'}
          </button>
        </div>
      </div>
    </Card>
  )
}

/** Un estudiante: la necesidad arriba, el resultado resumido y los detalles plegados. */
function TarjetaEstudiante({
  numero,
  estudiante: e,
  contenidosDelPlan,
  sugerencias,
  detalles,
  onDetalles,
  onQuitar,
  onTipo,
  onCambiar,
  onSugerencia,
  onAutocompletar,
}) {
  const temasAdaptados = temasDeAdaptacion(e)
  // Los que el maestro eligió y ya no están en el plan: se siguen mostrando para
  // poder desmarcarlos, no se borran solos.
  const fueraDelPlan = temasAdaptados.filter((t) => !contenidosDelPlan.some((c) => c.titulo === t))
  const usarLibre = contenidosDelPlan.length === 0
  const yaAplicada = (sug) => (e.adaptacion ?? '').includes((sug.adaptacion ?? '').trim())
  const alcance =
    temasAdaptados.length === 0
      ? 'ningún tema marcado'
      : contenidosDelPlan.length && temasAdaptados.length >= contenidosDelPlan.length
        ? 'todos los temas del plan'
        : `${temasAdaptados.length} ${temasAdaptados.length === 1 ? 'tema' : 'temas'}`

  return (
    <div className="space-y-3 rounded-xl border border-border bg-card/60 p-3">
      <div className="flex items-center justify-between">
        <span className="text-xs font-semibold text-slate-500">
          Estudiante {numero}
          {e.tipo ? ` · ${e.tipo === 'Otro' && e.tipoOtro ? e.tipoOtro : e.tipo}` : ''}
        </span>
        <button
          type="button"
          onClick={onQuitar}
          className="text-xs font-medium text-danger hover:underline"
        >
          Quitar
        </button>
      </div>

      <div>
        <p className="mb-1.5 text-sm font-medium text-slate-700">¿Qué necesita?</p>
        <div className="flex flex-wrap gap-1.5">
          {TIPOS_NEE.map((t) => (
            <button
              key={t}
              type="button"
              onClick={() => onTipo(t)}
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
            value={e.tipoOtro}
            onChange={(ev) => onCambiar({ tipoOtro: ev.target.value })}
            placeholder="Especifica la necesidad"
          />
        )}
      </div>

      {/* El resultado en corto: lo que va a salir en el documento. */}
      {e.tipo && (e.adaptacion || e.criterio) && !detalles && (
        <div className="space-y-1.5 rounded-lg border border-success/40 bg-success/5 px-3 py-2">
          <p className="text-xs font-medium text-success">
            ✓ Lista con el banco oficial · se aplica en {alcance}
          </p>
          {e.adaptacion && (
            <p className="line-clamp-3 text-xs text-slate-700">
              <span className="font-semibold">Adaptación: </span>
              {e.adaptacion}
            </p>
          )}
          {e.criterio && (
            <p className="line-clamp-2 text-xs text-slate-700">
              <span className="font-semibold">Criterio: </span>
              {e.criterio}
            </p>
          )}
        </div>
      )}

      <button
        type="button"
        onClick={onDetalles}
        aria-expanded={detalles}
        className="text-xs font-medium text-primary hover:underline"
      >
        {detalles ? 'Ocultar detalles' : 'Ver y editar detalles'}
      </button>

      {detalles && (
        <div className="space-y-3 border-t border-border pt-3">
          {sugerencias.length > 0 && (
            <div>
              <div className="mb-1.5 flex flex-wrap items-center justify-between gap-2">
                <p className="text-xs font-medium text-slate-600">💡 Más sugerencias para {e.tipo}</p>
                <button
                  type="button"
                  onClick={onAutocompletar}
                  className="rounded-lg border border-primary/40 px-2.5 py-1 text-xs font-medium text-primary hover:bg-primary/10"
                >
                  Sumar todas
                </button>
              </div>
              <div className="grid gap-1.5">
                {sugerencias.map((sug) => {
                  const aplicada = yaAplicada(sug)
                  return (
                    <button
                      key={sug.id}
                      type="button"
                      onClick={() => onSugerencia(sug)}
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
                        <span className="text-xs font-semibold text-slate-700">{sug.etiqueta}</span>
                        {aplicada && (
                          <span className="ml-auto shrink-0 text-xs font-semibold text-success">✓ aplicada</span>
                        )}
                      </div>
                      {CAT_ALTERA_ALCANCE.includes(sug.categoria) && (
                        <p className="mt-1 text-[11px] font-medium text-amber-600">
                          ⚠ Cambia el alcance del aprendizaje: requiere respaldo y coordinación con el
                          CEE.
                        </p>
                      )}
                    </button>
                  )
                })}
              </div>
            </div>
          )}

          {usarLibre ? (
            <Input
              label="Contenido"
              helper="Aún no hay temas en el plan; elígelos arriba para anclar la adaptación."
              value={e.contenido}
              onChange={(ev) => onCambiar({ contenido: ev.target.value })}
              placeholder="Contenido al que se adapta"
            />
          ) : (
            // Un estudiante puede necesitar adaptación en varios temas del
            // trimestre: por eso son casillas y no una lista desplegable.
            <fieldset className="min-w-0">
              <legend className="block text-sm font-medium text-slate-700">
                Temas del plan que se adaptan
              </legend>
              <div className="mt-1.5 space-y-1.5">
                {contenidosDelPlan.map((c, idx) => {
                  const marcado = temasAdaptados.includes(c.titulo)
                  return (
                    <label
                      key={idx}
                      className={`flex cursor-pointer items-start gap-2.5 rounded-lg border-2 px-3 py-2 text-xs transition-colors ${
                        marcado ? 'border-primary bg-primary/5' : 'border-border bg-card hover:border-primary/50'
                      }`}
                    >
                      <input
                        type="checkbox"
                        className="mt-0.5 h-4 w-4 shrink-0 accent-primary"
                        checked={marcado}
                        onChange={() =>
                          onCambiar({ contenido: alternarTemaAdaptado(e, c.titulo, contenidosDelPlan) })
                        }
                      />
                      <span className={marcado ? 'text-primary' : 'text-slate-600'}>
                        {c.area && <span className="font-semibold">{c.area} — </span>}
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
                        onCambiar({ contenido: alternarTemaAdaptado(e, t, contenidosDelPlan) })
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

          <CampoTexto
            etiqueta="Barrera observada o potencialidad"
            valor={e.barrera ?? ''}
            onCambiar={(t) => onCambiar({ barrera: t })}
            placeholder="Ej.: pierde pasos cuando la consigna es larga y sólo oral, aunque comprende el contenido"
            ayuda="Qué se observa en la tarea, no el diagnóstico: «comprende al escuchar, pierde información al leer párrafos largos»."
          />
          <CampoTexto
            etiqueta="Adaptación"
            valor={e.adaptacion ?? ''}
            onCambiar={(t) => onCambiar({ adaptacion: t })}
            placeholder="Qué se adapta y cómo: acceso, contenido, metodología, evaluación…"
          />
          <CampoTexto
            etiqueta="Criterio de evaluación"
            valor={e.criterio ?? ''}
            onCambiar={(t) => onCambiar({ criterio: t })}
            placeholder="Cómo se evaluará a este estudiante"
          />
          <div className="grid gap-3 sm:grid-cols-2">
            <Select
              label="¿En qué momento se aplica?"
              value={e.momento ?? ''}
              onChange={(ev) => onCambiar({ momento: ev.target.value })}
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
              value={e.responsable ?? ''}
              onChange={(ev) => onCambiar({ responsable: ev.target.value })}
              placeholder="Ej.: maestra de área, maestro de apoyo del CEE"
            />
          </div>
          <CampoTexto
            etiqueta="¿Cómo sabremos si funcionó?"
            valor={e.indicador ?? ''}
            onCambiar={(t) => onCambiar({ indicador: t })}
            placeholder="Ej.: ejecuta los tres pasos con una sola señal de apoyo"
          />
        </div>
      )}
    </div>
  )
}

function CampoTexto({ etiqueta, valor, onCambiar, placeholder, ayuda }) {
  const id = useId()
  return (
    <div>
      <label htmlFor={id} className="mb-1.5 block text-sm font-medium text-slate-700">
        {etiqueta}
      </label>
      <textarea
        id={id}
        className={TEXTAREA_CLS}
        rows={2}
        value={valor}
        onChange={(ev) => onCambiar(ev.target.value)}
        placeholder={placeholder}
      />
      {ayuda && <p className="mt-1 text-[11px] text-slate-500">{ayuda}</p>}
    </div>
  )
}
