import { useEffect, useId, useState } from 'react'
import Card from './ui/Card.jsx'
import Input from './ui/Input.jsx'
import Select from './ui/Select.jsx'
import { fetchAdaptaciones } from '../lib/catalogoQueries.js'
import { temasDeAdaptacion, alternarTemaAdaptado, etiquetaFila } from '../lib/adaptacionesTemas.js'
import { alternarPlantilla, plantillaMarcada } from '../lib/adaptacionesPlantillas.js'
import {
  alteraAlcance,
  alternarBarrera,
  barreraMarcada,
  barrerasDe,
  deLasAreas,
  elegirNecesidad,
  subtiposDe,
} from '../lib/adaptacionesBanco.js'
import { adaptacionesDelCuaderno, nombreNecesidad, pdcCubre } from '../lib/neeCuaderno.js'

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
 * valor = { general: string, significativas: [{ contenido, tipo, subtipo, tipoOtro, adaptacion, criterio, … }] }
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
  // Visual, auditiva… o dislexia, discalculia…: sin él las barreras de todos los
  // subtipos se mezclaban (braille y lengua de señas para el mismo estudiante).
  subtipo: '',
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
export default function AdaptacionesCurriculares({
  valor,
  onChange,
  contenidosDelPlan = [],
  desdeCuaderno = [],
  autoTraer = false,
}) {
  const [banco, setBanco] = useState([])
  // Hasta que el banco responde (o falla), no se trae nada solo: las filas
  // saldrían sin sus barreras.
  const [bancoListo, setBancoListo] = useState(false)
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
      .finally(() => {
        if (activo) setBancoListo(true)
      })
    return () => {
      activo = false
    }
  }, [])

  // Las áreas del plan: las adaptaciones propias de un área (Educación Física)
  // sólo se ofrecen en su PDC.
  const areas = [...new Set(contenidosDelPlan.map((c) => c?.area).filter(Boolean))]
  const plantillasGenerales = banco.filter((a) => a.ambito === 'general' && deLasAreas(a, areas))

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

  /**
   * Elegir la necesidad (y su subtipo) es lo único obligatorio. Rehace lo que
   * venía del banco, marca las dos barreras que menos alteran y, si no hay temas
   * marcados, marca todos los del plan: el estudiante avanza los mismos temas que
   * el curso. Ver `elegirNecesidad`.
   */
  const elegir = (i, eleccion) => {
    const e = significativas[i]
    const nuevo = elegirNecesidad(e, banco, { ...eleccion, areas })
    if (!temasDeAdaptacion(e).length && contenidosDelPlan.length) {
      nuevo.contenido = todosLosTemas(contenidosDelPlan)
    }
    actualizar(i, nuevo)
    // Sin barreras en el banco para esa elección —«Otro», o un subtipo sin
    // filas— no hay nada que marcar: los detalles se abren porque ahí se escribe.
    const listo = !subtiposDe(banco, nuevo.tipo).length || nuevo.subtipo
    if (listo && !barrerasDe(banco, nuevo.tipo, nuevo.subtipo, { areas }).length) {
      setDetallesAbiertos((d) => ({ ...d, [i]: true }))
    }
  }
  const elegirTipo = (i, tipo) => {
    if (significativas[i]?.tipo === tipo) return
    elegir(i, { tipo, subtipo: '' })
  }
  const elegirSubtipo = (i, subtipo) => elegir(i, { tipo: significativas[i].tipo, subtipo })
  const tocarBarrera = (i, sug) => {
    const e = significativas[i]
    actualizar(i, alternarBarrera(e, sug, barrerasDe(banco, e.tipo, e.subtipo, { areas })))
  }

  const cuantos = (general.trim() ? 1 : 0) + significativas.length

  // Lo anotado en el cuaderno para este curso (ver lib/neeCuaderno.js): se
  // ofrece mientras no se haya traído, y llega sin nombres. `delCuaderno`
  // recuerda que ya se trajo aunque todos fueran de sólo acceso (y no haya
  // ninguna fila significativa que lo diga).
  const yaTraidos = v.delCuaderno || significativas.some((e) => e.origen === 'cuaderno')
  const traerDelCuaderno = ({ solo = false } = {}) => {
    const traido = adaptacionesDelCuaderno(desdeCuaderno, {
      banco,
      temas: todosLosTemas(contenidosDelPlan),
      vacio: estudianteVacio,
      areas,
    })
    onChange({
      ...v,
      general: [general.trim(), traido.general].filter(Boolean).join('\n'),
      significativas: [...significativas, ...traido.significativas],
      delCuaderno: true,
      traidoSolo: solo,
    })
  }

  // Se llena SOLO (pedido del usuario, 01-10-2026: «que se llenen las
  // adaptaciones por curso de acuerdo a las necesidades que ya se saben»): en
  // un PDC nuevo, con la sección vacía y lo del cuaderno a mano. Nunca encima
  // de lo que el maestro escribió, ni otra vez si ya lo quitó.
  const vacia = !general.trim() && significativas.length === 0
  const toca =
    autoTraer && bancoListo && desdeCuaderno.length > 0 && vacia && !yaTraidos && !v.sinCuaderno
  useEffect(() => {
    if (toca) traerDelCuaderno({ solo: true })
    // traerDelCuaderno cambia en cada render; lo que decide es `toca`.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [toca])
  const deshacerTraido = () => onChange({ ...adaptacionesVacias(), sinCuaderno: true })

  const necesidades = desdeCuaderno.filter((n) => !n.ausencia)
  // Ya traídas, pero el cuaderno tiene necesidades que este PDC no cubre: las de
  // otro paralelo cuando el PDC pasó a ser de «4° A, B y C» (05-10-2026), o un
  // estudiante anotado después. Se suman sólo ésas, sin tocar lo escrito.
  const nuevas = yaTraidos ? necesidades.filter((n) => !pdcCubre({ adaptaciones: v }, n)) : []
  const resumenNuevas = [
    ...nuevas
      .reduce((m, n) => {
        const k = `${n.curso}: ${nombreNecesidad(n)}`
        return m.set(k, (m.get(k) ?? 0) + 1)
      }, new Map())
      .entries(),
  ]
    .map(([k, c]) => `${k} (${c})`)
    .join(' · ')
  const agregarNuevas = () => {
    const traido = adaptacionesDelCuaderno(nuevas, {
      banco,
      temas: todosLosTemas(contenidosDelPlan),
      vacio: estudianteVacio,
      areas,
    })
    onChange({
      ...v,
      general: [general.trim(), traido.general].filter(Boolean).join('\n'),
      significativas: [...significativas, ...traido.significativas],
      delCuaderno: true,
    })
  }
  const ausentes = desdeCuaderno.length - necesidades.length
  const cursosCuaderno = [...new Set(desdeCuaderno.map((n) => n.curso))].join(', ')
  const deAcceso = necesidades.filter((n) => n.alcance === 'acceso').length
  const conSignificativa = necesidades.length - deAcceso
  const filasSignificativas =
    new Set(
      necesidades
        .filter((n) => n.alcance !== 'acceso')
        .map((n) => [n.tipo, n.subtipo, n.tipoOtro].join('|')),
    ).size + (ausentes ? 1 : 0)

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

        {desdeCuaderno.length > 0 && !yaTraidos ? (
          <div className="rounded-xl border border-primary/40 bg-primary/5 p-3">
            <p className="text-sm font-medium text-slate-800">
              🧩 En tu cuaderno, {cursosCuaderno}{' '}
              {[
                necesidades.length
                  ? `${necesidades.length === 1 ? 'tiene 1 estudiante' : `tiene ${necesidades.length} estudiantes`} con necesidades educativas`
                  : '',
                ausentes
                  ? `${ausentes} ${ausentes === 1 ? 'estudiante trabaja' : 'estudiantes trabajan'} a distancia en estas fechas`
                  : '',
              ]
                .filter(Boolean)
                .join(' y ')}
            </p>
            <p className="mt-0.5 text-xs text-slate-600">
              {[
                conSignificativa || ausentes
                  ? `${filasSignificativas} ${filasSignificativas === 1 ? 'fila' : 'filas'} en la tabla, una por necesidad${ausentes ? ' (el trabajo a distancia va como «Situación temporal»)' : ''}`
                  : '',
                deAcceso ? `${deAcceso} con sólo apoyos de acceso → a «Para todo el curso»` : '',
              ]
                .filter(Boolean)
                .join(' · ')}
              . Al PDC no pasa ningún nombre.
            </p>
            <button
              type="button"
              onClick={() => traerDelCuaderno()}
              className="mt-2 rounded-lg bg-primary px-3 py-1.5 text-sm font-semibold text-white hover:bg-primary/90"
            >
              Traerlos a este PDC
            </button>
          </div>
        ) : null}
        {nuevas.length ? (
          <div role="alert" className="rounded-xl border border-danger/50 bg-danger/5 p-3">
            <p className="text-sm font-medium text-slate-800">
              🧩 Tu cuaderno tiene{' '}
              {nuevas.length === 1 ? '1 estudiante' : `${nuevas.length} estudiantes`} con
              necesidades que este PDC todavía no cubre
            </p>
            <p className="mt-0.5 text-xs text-slate-600">
              {resumenNuevas}. Al PDC no pasa ningún nombre.
            </p>
            <button
              type="button"
              onClick={agregarNuevas}
              className="mt-2 rounded-lg bg-primary px-3 py-1.5 text-sm font-semibold text-white hover:bg-primary/90"
            >
              Agregarlas a este PDC
            </button>
          </div>
        ) : null}
        {yaTraidos ? (
          <div className="rounded-xl border border-success/40 bg-success/5 px-3 py-2 text-xs text-slate-700">
            <p>
              🧩 {v.traidoSolo ? 'Llenado solo desde tu cuaderno' : 'Traídos de tu cuaderno'}: los
              apoyos de acceso están en «Para todo el curso» y las adaptaciones significativas,
              abajo, una por necesidad y en el orden de la norma
              {significativas.some(
                (e) => e.origen === 'cuaderno' && e.tipo === 'Situación temporal',
              )
                ? ', con el trabajo a distancia al final'
                : ''}
              . Sin nombres. Revísalos.
            </p>
            {v.traidoSolo ? (
              <button
                type="button"
                onClick={deshacerTraido}
                className="mt-1 font-semibold text-danger hover:underline"
              >
                No lo quiero en este PDC
              </button>
            ) : null}
          </div>
        ) : null}

        {/* Para todo el curso: las nueve plantillas SIEMPRE a la vista, se marcan y
            desmarcan. Antes vivían en una lista desplegable que tapaba el texto
            recién escrito, y después detrás de un botón donde nadie las encontraba. */}
        {plantillasGenerales.length > 0 || general.trim() ? (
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
              rows={2}
              value={general}
              onChange={(e) => setGeneral(e.target.value)}
              placeholder="O escribe la tuya: más tiempo en las actividades, apoyo individual, material complementario…"
            />
          </div>
        ) : null}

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
                subtipos={subtiposDe(banco, e.tipo)}
                barreras={barrerasDe(banco, e.tipo, e.subtipo, { areas })}
                detalles={!!detallesAbiertos[i]}
                onDetalles={() => alternarDetalles(i)}
                onQuitar={() => quitar(i)}
                onTipo={(t) => elegirTipo(i, t)}
                onSubtipo={(st) => elegirSubtipo(i, st)}
                onBarrera={(sug) => tocarBarrera(i, sug)}
                onCambiar={(parcial) => actualizar(i, parcial)}
              />
            ))}
          </div>
        )}

        <div>
          {significativas.length === 0 && (
            <p className="mb-2 text-sm text-slate-600">
              ¿Algún estudiante necesita un apoyo propio?
            </p>
          )}
          <button
            type="button"
            onClick={agregar}
            className="w-full rounded-xl border-2 border-dashed border-border px-3 py-2 text-sm font-medium text-slate-600 transition-colors hover:border-primary hover:text-primary"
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
  subtipos,
  barreras,
  detalles,
  onDetalles,
  onQuitar,
  onTipo,
  onSubtipo,
  onBarrera,
  onCambiar,
}) {
  const temasAdaptados = temasDeAdaptacion(e)
  // Los que el maestro eligió y ya no están en el plan: se siguen mostrando para
  // poder desmarcarlos, no se borran solos.
  const fueraDelPlan = temasAdaptados.filter((t) => !contenidosDelPlan.some((c) => c.titulo === t))
  const usarLibre = contenidosDelPlan.length === 0
  const faltaSubtipo = subtipos.length > 0 && !e.subtipo
  const comunes = barreras.filter((b) => !alteraAlcance(b))
  const alteran = barreras.filter(alteraAlcance)
  const marcadas = barreras.filter((b) => barreraMarcada(e, b)).length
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
          {etiquetaFila(e, numero - 1)}
          {e.tipo ? ` · ${e.tipo === 'Otro' && e.tipoOtro ? e.tipoOtro : e.tipo}` : ''}
          {e.subtipo ? ` · ${e.subtipo}` : ''}
        </span>
        <button
          type="button"
          onClick={onQuitar}
          className="text-xs font-medium text-danger hover:underline"
        >
          Quitar
        </button>
      </div>
      {/* Varios estudiantes con la misma necesidad comparten UNA fila: la
          tabla repetía lo mismo por cada uno. Sin nombres, sólo cuántos. */}
      <label className="flex items-center gap-2 text-xs text-slate-600">
        Estudiantes con esta necesidad:
        <input
          type="number"
          min="1"
          inputMode="numeric"
          aria-label="Cuántos estudiantes comparten esta adaptación"
          value={e.cantidad ?? 1}
          onChange={(ev) =>
            onCambiar({ cantidad: Math.max(1, Number(ev.target.value.replace(/\D/g, '')) || 1) })
          }
          className="h-8 w-16 rounded-lg border border-border bg-card px-2 text-center text-sm"
        />
      </label>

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

      {subtipos.length > 0 && (
        <div>
          <p className="mb-1.5 text-sm font-medium text-slate-700">¿Cuál?</p>
          <div className="flex flex-wrap gap-1.5">
            {subtipos.map((st) => (
              <button
                key={st}
                type="button"
                aria-pressed={e.subtipo === st}
                onClick={() => onSubtipo(st)}
                className={`rounded-lg border-2 px-2.5 py-1.5 text-xs font-medium transition-colors ${
                  e.subtipo === st
                    ? 'border-primary bg-primary/5 text-primary'
                    : 'border-border bg-card text-slate-600 hover:border-primary/50'
                }`}
              >
                {st}
              </button>
            ))}
          </div>
        </div>
      )}

      {/* Las barreras: lo que se ve en clase, no el diagnóstico. Vienen marcadas
          las dos que menos alteran; cada una trae su adaptación, su criterio y su
          indicador. */}
      {e.tipo && !faltaSubtipo && barreras.length > 0 && (
        <div>
          <p className="text-sm font-medium text-slate-700">¿Qué le cuesta en clase?</p>
          <p className="mb-1.5 text-xs text-slate-500">
            Marca lo que observas. Cada una trae su adaptación y cómo comprobar si funcionó.
          </p>
          <div className="grid gap-1.5">
            {[...comunes, ...alteran].map((b, idx) => {
              const marcada = barreraMarcada(e, b)
              return (
                <div key={b.id ?? idx}>
                  {idx === comunes.length && (
                    <p className="mb-1.5 mt-2 text-[11px] font-medium text-amber-700">
                      ⚠ Estas cambian el alcance del aprendizaje: sólo con respaldo y coordinación
                      con dirección o el CEE.
                    </p>
                  )}
                  <button
                    type="button"
                    aria-pressed={marcada}
                    onClick={() => onBarrera(b)}
                    className={`flex w-full items-start gap-2.5 rounded-lg border-2 px-3 py-2 text-left transition-colors ${
                      marcada
                        ? 'border-primary bg-primary/5'
                        : 'border-border bg-card hover:border-primary/50'
                    }`}
                  >
                    <span
                      aria-hidden="true"
                      className={`mt-0.5 flex h-4 w-4 shrink-0 items-center justify-center rounded border text-[10px] ${
                        marcada ? 'border-primary bg-primary text-white' : 'border-slate-300'
                      }`}
                    >
                      {marcada ? '✓' : ''}
                    </span>
                    <span className="min-w-0">
                      <span className="block text-xs font-medium text-slate-800">
                        {b.barrera || b.etiqueta}
                      </span>
                      <span className="mt-0.5 block text-[11px] text-slate-500">
                        {CAT_LABEL[b.categoria] ?? b.categoria} · {b.etiqueta}
                      </span>
                    </span>
                  </button>
                </div>
              )
            })}
          </div>
        </div>
      )}

      {/* El resultado en corto: lo que va a salir en el documento. */}
      {e.tipo && (e.adaptacion || e.criterio) && !detalles && (
        <div className="space-y-1.5 rounded-lg border border-success/40 bg-success/5 px-3 py-2">
          <p className="text-xs font-medium text-success">
            ✓{' '}
            {marcadas > 0
              ? `${marcadas} ${marcadas === 1 ? 'adaptación' : 'adaptaciones'} del banco oficial`
              : 'Adaptación escrita'}{' '}
            · se aplica en {alcance}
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
                          onCambiar({
                            contenido: alternarTemaAdaptado(e, c.titulo, contenidosDelPlan),
                          })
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
