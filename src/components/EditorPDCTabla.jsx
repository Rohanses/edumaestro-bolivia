import { useState } from 'react'
import {
  autoCompletarPorTemas,
  fetchSecuenciaCompleta,
  fetchObjetivosAprendizaje,
} from '../lib/catalogoQueries.js'
import { cargaHorariaSemanal } from '../lib/cargaHoraria.js'
import { areaAFormato } from '../lib/pdcFormato.js'
import { validarCoherenciaArea } from '../lib/coherenciaPDC.js'
import { invalidarSecuenciasContenido } from '../hooks/useCatalogoSEP.js'
import {
  AREAS_POR_NIVEL,
  NIVEL_ES_MULTIAREA,
  NOMBRE_AREA_POR_NIVEL,
  OBJETIVOS_HOLISTICOS,
} from '../constants/sep.js'
import CeldaSelector from './CeldaSelector.jsx'
import SemanaCard from './SemanaCard.jsx'
import SelectorObjetivo from './SelectorObjetivo.jsx'
import SelectorContenido from './SelectorContenido.jsx'
import SelectorSecuencia from './SelectorSecuencia.jsx'
import EditorSecuenciaPersonal from './EditorSecuenciaPersonal.jsx'
import TabsAreas from './TabsAreas.jsx'
import AdaptacionesCurriculares from './AdaptacionesCurriculares.jsx'
import GuiaObjetivoHolistico from './GuiaObjetivoHolistico.jsx'
import SelectorTemas from './SelectorTemas.jsx'
import SelectorTemasPlan from './SelectorTemasPlan.jsx'
import { holisticoParaTemas } from '../lib/objetivoHolistico.js'
import Modal from './ui/Modal.jsx'
import Badge from './ui/Badge.jsx'
import Icono from './ui/Icono.jsx'

const SEMANAS_VACIAS = () => [
  { contenido: null, secuencia: null, periodos: null },
  { contenido: null, secuencia: null, periodos: null },
  { contenido: null, secuencia: null, periodos: null },
  { contenido: null, secuencia: null, periodos: null },
]

export const areaVacia = (area) => ({
  area,
  objetivo: null,
  objetivoHolistico: '', // editable; se rellena del catálogo al autocompletar
  temas: [], // contenidos elegidos (1–3) que se desarrollan en el plan
  periodos: null, // períodos/semana del área (auto desde la carga horaria)
  semanas: SEMANAS_VACIAS(),
})

// Índice del paso 2 para saltar entre secciones (la página es larga).
const SECCIONES_INDICE = [
  ['sec-temas', 'libro', 'Temas'],
  ['sec-holistico', 'sol', 'Holístico'],
  ['sec-objetivo', 'bandera', 'Objetivo'],
  ['sec-semanas', 'calendario', 'Semanas'],
  ['sec-adaptaciones', 'corazon', 'Adaptaciones'],
]
const irASeccion = (id) =>
  document.getElementById(id)?.scrollIntoView({ behavior: 'smooth', block: 'start' })

/**
 * Editor visual del PDC en formato "tabla viva" multi-área.
 * - Para Secundaria: una sola área.
 * - Para Primaria / Inicial: pestañas con múltiples áreas (campos).
 *
 * Estado nuevo: pdc = { areas: [{ area, objetivo, semanas }] }
 *
 * Props:
 *  - datos: { nivel, grado, trimestre, num_pdc, fechas, ... } (sin area — vive en pdc.areas)
 *  - pdc: { areas: [...] }
 *  - onChange(nuevoPdc)
 *  - areaActiva / onAreaActiva: pestaña activa, controlada por el padre (así la
 *    validación de NuevoPDC puede saltar al área que le falta algo)
 */
export default function EditorPDCTabla({ datos, pdc, onChange, areaActiva = 0, onAreaActiva }) {
  const setAreaActiva = onAreaActiva ?? (() => {})
  const [selectorObjetivoAbierto, setSelectorObjetivoAbierto] = useState(false)
  const [selectorTemasAbierto, setSelectorTemasAbierto] = useState(false)
  const [semanaContenidoAbierta, setSemanaContenidoAbierta] = useState(null)
  const [semanaSecuenciaAbierta, setSemanaSecuenciaAbierta] = useState(null)
  const [semanaExpandida, setSemanaExpandida] = useState(1)
  const [selectorAreaAbierto, setSelectorAreaAbierto] = useState(false)
  const [editorPersonalAbierto, setEditorPersonalAbierto] = useState(false)
  const [editorPersonalSemana, setEditorPersonalSemana] = useState(null)
  const [refreshKey, setRefreshKey] = useState(0)
  const [autocompletando, setAutocompletando] = useState(false)
  const [completandoTodas, setCompletandoTodas] = useState(false)
  const [abrirTemasPlan, setAbrirTemasPlan] = useState(false)
  const [avisoAutocomplete, setAvisoAutocomplete] = useState(null)

  const esMultiarea = NIVEL_ES_MULTIAREA[datos.nivel] ?? false
  const nombreSingular = NOMBRE_AREA_POR_NIVEL[datos.nivel] ?? 'Área'
  const areaActual = pdc.areas[areaActiva]
  const contexto = {
    nivel: datos.nivel,
    area: areaActual?.area,
    grado: datos.grado,
    trimestre: Number(datos.trimestre),
  }

  // Revisión de coherencia EN VIVO del área activa (recursos↔momentos, valoración,
  // criterios mínimos, recursos prohibidos). Se muestra una vez que el docente
  // empieza a elegir secuencias, para no molestar con un área vacía.
  const hayAlgunaSecuencia = !!areaActual?.semanas?.some((s) => s.secuencia)
  // Períodos/semana del área: el manual del área, o la carga horaria oficial,
  // o el valor global del PDC como último respaldo.
  const cargaOficial = cargaHorariaSemanal({
    nivel: datos.nivel,
    area: areaActual?.area,
    grado: datos.grado,
  })
  const periodosArea = areaActual?.periodos ?? cargaOficial ?? datos.periodos_semana
  // Temas del plan: los contenidos elegidos por el docente (si los hay) o, como
  // respaldo, los que ya estén puestos en las semanas. Deben quedar inmersos en
  // el objetivo holístico (marco SEP).
  const temasDelArea =
    areaActual?.temas?.length > 0
      ? areaActual.temas.map((t) => t.titulo).filter(Boolean)
      : [
          ...new Set(
            (areaActual?.semanas ?? []).map((s) => s.contenido?.titulo?.trim()).filter(Boolean),
          ),
        ]
  const obsArea = areaActual
    ? validarCoherenciaArea(areaAFormato(areaActual), { periodosSemana: periodosArea })
    : []
  const erroresArea = obsArea.filter((o) => o.tipo === 'error').length
  const avisosArea = obsArea.filter((o) => o.tipo === 'aviso').length

  // ── Helpers de actualización inmutable ────────────────────────────
  const actualizarArea = (parcial) => {
    const nuevas = pdc.areas.map((a, i) => (i === areaActiva ? { ...a, ...parcial } : a))
    onChange({ ...pdc, areas: nuevas })
  }

  const actualizarSemana = (n, parcial) => {
    const nuevasSem = areaActual.semanas.map((s, i) => (i + 1 === n ? { ...s, ...parcial } : s))
    actualizarArea({ semanas: nuevasSem })
  }

  const agregarArea = (nombreArea) => {
    if (!nombreArea) return
    // Evitar duplicados
    if (pdc.areas.some((a) => a.area === nombreArea)) {
      setAreaActiva(pdc.areas.findIndex((a) => a.area === nombreArea))
      return
    }
    const nuevas = [...pdc.areas, areaVacia(nombreArea)]
    onChange({ ...pdc, areas: nuevas })
    setAreaActiva(nuevas.length - 1)
    setSemanaExpandida(1)
  }

  const eliminarArea = (i) => {
    if (pdc.areas.length <= 1) return
    const nuevas = pdc.areas.filter((_, idx) => idx !== i)
    onChange({ ...pdc, areas: nuevas })
    setAreaActiva(
      Math.max(0, areaActiva > i ? areaActiva - 1 : Math.min(areaActiva, nuevas.length - 1)),
    )
    setSemanaExpandida(1)
  }

  const onElegirContenido = (contenido) => {
    actualizarSemana(semanaContenidoAbierta, {
      contenido: {
        id: contenido.id,
        titulo: contenido.titulo,
        descripcion: contenido.descripcion,
      },
      secuencia: null,
    })
    setSemanaExpandida(semanaContenidoAbierta)
    setSemanaContenidoAbierta(null)
  }

  const onElegirSecuencia = async (secuencia) => {
    const completa = await fetchSecuenciaCompleta(secuencia)
    actualizarSemana(semanaSecuenciaAbierta, {
      secuencia: completa,
      periodos: completa.duracion_periodos,
    })
    setSemanaSecuenciaAbierta(null)
  }

  const onAbrirEditorPersonal = () => {
    setEditorPersonalSemana(semanaSecuenciaAbierta)
    setEditorPersonalAbierto(true)
  }

  const onGuardadaSecuenciaPersonal = async (secuenciaGuardada) => {
    const contenidoId = areaActual.semanas[editorPersonalSemana - 1]?.contenido?.id
    invalidarSecuenciasContenido(contenidoId)
    setRefreshKey((k) => k + 1)
    // Marcar la nueva secuencia como elegida para la semana
    const completa = await fetchSecuenciaCompleta(secuenciaGuardada)
    const nuevasSem = areaActual.semanas.map((s, i) =>
      i + 1 === editorPersonalSemana
        ? { ...s, secuencia: completa, periodos: completa.duracion_periodos }
        : s,
    )
    actualizarArea({ semanas: nuevasSem })
    setEditorPersonalAbierto(false)
    setSemanaSecuenciaAbierta(null)
  }

  // Al confirmar los temas: los guarda y auto-deriva los períodos/semana desde la
  // carga horaria oficial (si el docente no los fijó a mano).
  const onConfirmarTemas = (temas) => {
    actualizarArea({ temas, periodos: areaActual.periodos ?? cargaOficial ?? null })
  }

  const onAutocompletarArea = async () => {
    if (!areaActual || autocompletando) return
    // El plan se arma a partir de los temas elegidos: si no hay, pedirlos primero.
    if (!areaActual.temas?.length) {
      setSelectorTemasAbierto(true)
      return
    }
    setAutocompletando(true)
    setAvisoAutocomplete(null)
    try {
      const sugerida = await autoCompletarPorTemas(contexto, areaActual.temas)
      if (!sugerida) {
        setAvisoAutocomplete({
          tipo: 'vacio',
          texto: `No hay secuencias en el catálogo para los temas elegidos. Puedes llenar las semanas a mano o usar "Crea la tuya".`,
        })
        return
      }
      // El holístico se especializa nombrando SOLO los temas del plan: recorta la
      // enumeración trimestral del catálogo a los temas elegidos (fallback: anexa).
      const titulosTemas = areaActual.temas.map((t) => t.titulo).filter(Boolean)
      const baseHolistico = sugerida.objetivoHolistico || OBJETIVOS_HOLISTICOS[datos.nivel] || ''
      const nuevoArea = {
        ...areaActual,
        objetivo: areaActual.objetivo ?? sugerida.objetivo,
        objetivoHolistico:
          areaActual.objetivoHolistico?.trim() || holisticoParaTemas(baseHolistico, titulosTemas),
        periodos: areaActual.periodos ?? cargaOficial ?? null,
        semanas: sugerida.semanas,
      }
      const nuevas = pdc.areas.map((a, i) => (i === areaActiva ? nuevoArea : a))
      onChange({ ...pdc, areas: nuevas })
      const semanasLlenadas = sugerida.semanas.filter((s) => s.secuencia).length
      setAvisoAutocomplete({
        tipo: 'ok',
        texto: `Plan armado en ${areaActual.area}: ${titulosTemas.length} tema${titulosTemas.length === 1 ? '' : 's'}, objetivo + ${semanasLlenadas} ${semanasLlenadas === 1 ? 'semana' : 'semanas'} con secuencia. Puedes ajustar cualquier celda.`,
      })
    } catch (e) {
      console.error('Auto-complete falló:', e)
      setAvisoAutocomplete({
        tipo: 'error',
        texto: 'No pudimos cargar las sugerencias. Intenta de nuevo.',
      })
    } finally {
      setAutocompletando(false)
    }
  }

  // Completa TODAS las áreas del PDC de una sola vez (multi-área). Para cada área
  // con temas elegidos, arma su plan (objetivo + holístico + semanas) como el
  // autocompletar por área; a las que aún no tienen temas al menos les pone un
  // objetivo por defecto del catálogo (así no bloquean la descarga) y las nombra
  // para que el docente vaya a elegir sus temas. Respeta lo que ya se llenó.
  /**
   * Arma el plan de TODAS las áreas.
   *
   * `mapaTemas` ({ [area]: temas }) llega desde la pantalla de temas: son los
   * que el maestro acaba de confirmar. Se pasan por parámetro y no por el
   * estado porque `pdc` todavía no los tiene — el onChange no habría llegado.
   * Sin mapa (llamada directa) usa los temas ya guardados en cada área.
   */
  const onCompletarTodas = async (mapaTemas = null) => {
    if (completandoTodas || autocompletando) return
    setCompletandoTodas(true)
    setAvisoAutocomplete(null)
    try {
      const sinTemas = []
      let conPlan = 0
      const nuevasAreas = await Promise.all(
        pdc.areas.map(async (a) => {
          const ctx = {
            nivel: datos.nivel,
            area: a.area,
            grado: datos.grado,
            trimestre: Number(datos.trimestre),
          }
          const temas = mapaTemas?.[a.area] ?? a.temas
          if (temas?.length) {
            a = { ...a, temas }
            const sugerida = await autoCompletarPorTemas(ctx, temas)
            if (!sugerida) return a
            conPlan++
            const titulos = a.temas.map((t) => t.titulo).filter(Boolean)
            const baseHolistico =
              sugerida.objetivoHolistico || OBJETIVOS_HOLISTICOS[datos.nivel] || ''
            return {
              ...a,
              objetivo: a.objetivo ?? sugerida.objetivo,
              objetivoHolistico:
                a.objetivoHolistico?.trim() || holisticoParaTemas(baseHolistico, titulos),
              periodos:
                a.periodos ??
                cargaHorariaSemanal({ nivel: datos.nivel, area: a.area, grado: datos.grado }) ??
                null,
              semanas: sugerida.semanas,
            }
          }
          // Sin temas: al menos garantizar un objetivo por defecto (no bloquea).
          sinTemas.push(a.area)
          if (!a.objetivo) {
            const objs = await fetchObjetivosAprendizaje(ctx)
            if (objs[0]) return { ...a, objetivo: objs[0] }
          }
          return a
        }),
      )
      onChange({ ...pdc, areas: nuevasAreas })
      const partes = []
      if (conPlan) partes.push(`${conPlan} área${conPlan === 1 ? '' : 's'} con su plan completo`)
      if (sinTemas.length) partes.push(`elige temas en: ${sinTemas.join(', ')}`)
      setAvisoAutocomplete({
        tipo: sinTemas.length ? 'vacio' : 'ok',
        texto: partes.length ? `Listo · ${partes.join(' · ')}.` : 'Todo listo.',
      })
    } catch (e) {
      console.error('Completar todas falló:', e)
      setAvisoAutocomplete({
        tipo: 'error',
        texto: 'No pudimos completar todas las áreas. Intenta de nuevo.',
      })
    } finally {
      setCompletandoTodas(false)
    }
  }

  // ── Progreso por área y global ────────────────────────────────────
  const progresoArea = (a) => {
    if (!a) return 0
    const obj = a.objetivo ? 1 : 0
    const sem = a.semanas.filter((s) => s.secuencia).length
    return Math.round(((obj + sem) / 5) * 100)
  }
  const progresoGlobal =
    pdc.areas.length === 0
      ? 0
      : Math.round(pdc.areas.reduce((acc, a) => acc + progresoArea(a), 0) / pdc.areas.length)

  const areasCompletadas = pdc.areas
    .map((a, i) => (progresoArea(a) === 100 ? i : null))
    .filter((x) => x !== null)

  // Áreas disponibles para agregar (las que aún no están en el PDC)
  const areasDisponibles = (AREAS_POR_NIVEL[datos.nivel] ?? []).filter(
    (a) => !pdc.areas.some((x) => x.area === a),
  )

  // Contenidos/temas del plan: las adaptaciones se anclan a ellos (el estudiante
  // con NEE avanza los MISMOS temas; solo cambian adaptación y criterio). Se toman
  // de los temas elegidos y de lo puesto en las semanas, sin duplicar.
  const contenidosDelPlan = pdc.areas
    .flatMap((a) => {
      const deTemas = (a.temas ?? []).map((t) => ({ area: a.area, titulo: t.titulo }))
      const deSemanas = (a.semanas ?? [])
        .map((s) => s.contenido)
        .filter(Boolean)
        .map((c) => ({ area: a.area, titulo: c.titulo }))
      return [...deTemas, ...deSemanas]
    })
    .filter(
      (c, i, arr) =>
        c.titulo && arr.findIndex((x) => x.area === c.area && x.titulo === c.titulo) === i,
    )

  return (
    <div className="space-y-4">
      {/* Cabecera con datos + progreso global */}
      <div className="rounded-2xl bg-primary text-white p-4 shadow-sm">
        <div className="flex flex-wrap items-start justify-between gap-2 mb-3">
          <div className="min-w-0">
            <p className="text-xs uppercase tracking-wide font-semibold opacity-80">
              PDC N° {datos.num_pdc}
            </p>
            <h2 className="text-lg font-semibold leading-tight">
              {esMultiarea
                ? `${pdc.areas.length} ${pdc.areas.length === 1 ? 'área' : 'áreas'}`
                : areaActual?.area || 'Sin área'}
            </h2>
            <p className="text-sm opacity-90">
              {datos.nivel} · {datos.grado} · {datos.trimestre}° trimestre
            </p>
          </div>
          <Badge variant="amber" className="shrink-0">
            {progresoGlobal}% completo
          </Badge>
        </div>
        {datos.fecha_inicio && datos.fecha_fin && (
          <p className="flex items-center gap-1 text-xs opacity-90">
            <Icono nombre="calendario" className="h-3.5 w-3.5" /> Del {datos.fecha_inicio} al{' '}
            {datos.fecha_fin}
            {periodosArea != null && ` · ${periodosArea} períodos/semana`}
          </p>
        )}
        <div className="mt-3 h-1.5 w-full rounded-full bg-white/20 overflow-hidden">
          <div
            className="h-1.5 rounded-full bg-accent transition-all"
            style={{ width: `${progresoGlobal}%` }}
          />
        </div>
      </div>

      {/* Tabs de áreas — solo si es multi-área */}
      {esMultiarea && (
        <TabsAreas
          areas={pdc.areas.map((a) => a.area)}
          activa={areaActiva}
          onCambiar={(i) => {
            setAreaActiva(i)
            setSemanaExpandida(1)
          }}
          onAgregar={areasDisponibles.length > 0 ? () => setSelectorAreaAbierto(true) : null}
          onEliminar={eliminarArea}
          nombreSingular={nombreSingular}
          completadas={areasCompletadas}
        />
      )}

      {/* Vacío: solicitar agregar primera área */}
      {pdc.areas.length === 0 ? (
        <div className="rounded-2xl border-2 border-dashed border-border bg-surface p-8 text-center space-y-3">
          <p className="text-sm text-slate-600">
            Aún no has agregado ninguna {nombreSingular.toLowerCase()} al PDC.
          </p>
          <button
            type="button"
            onClick={() => setSelectorAreaAbierto(true)}
            className="rounded-xl bg-primary text-white px-4 py-2 text-sm font-medium hover:bg-primary-dark"
          >
            + Agregar {nombreSingular.toLowerCase()}
          </button>
        </div>
      ) : (
        <>
          {/* Índice de secciones (salto rápido en una página larga) */}
          <div className="flex flex-wrap gap-1.5">
            {SECCIONES_INDICE.map(([id, icono, etiqueta]) => (
              <button
                key={id}
                type="button"
                onClick={() => irASeccion(id)}
                className="inline-flex items-center gap-1 rounded-full border border-border bg-card/70 px-2.5 py-1 text-[11px] font-medium text-slate-600 transition-colors hover:border-primary hover:text-primary"
              >
                <Icono nombre={icono} className="h-3 w-3" />
                {etiqueta}
              </button>
            ))}
          </div>

          {/* Temas del plan: 1–3 contenidos del catálogo que se desarrollan */}
          <div id="sec-temas" className="rounded-2xl border border-border bg-card p-4">
            <div className="mb-2 flex items-center justify-between gap-2">
              <p className="flex items-center gap-1.5 text-xs uppercase tracking-wide font-semibold text-slate-500">
                <Icono nombre="libro" className="h-4 w-4" /> Temas del plan · {areaActual.area}
              </p>
              {periodosArea != null && (
                <span className="text-[11px] text-slate-400">{periodosArea} períodos/semana</span>
              )}
            </div>
            {(areaActual.temas?.length ?? 0) === 0 ? (
              <div className="flex flex-wrap items-center justify-between gap-3">
                <p className="text-sm text-slate-500">
                  Elige de 1 a 4 temas del catálogo para armar este plan.
                </p>
                <button
                  type="button"
                  onClick={() => setSelectorTemasAbierto(true)}
                  className="inline-flex shrink-0 items-center gap-1.5 rounded-xl bg-primary px-3 py-2 text-sm font-medium text-white hover:bg-primary-dark"
                >
                  <Icono nombre="libro" /> Elegir temas
                </button>
              </div>
            ) : (
              <div className="space-y-2">
                <div className="flex flex-wrap gap-1.5">
                  {areaActual.temas.map((t) => (
                    <span
                      key={t.id}
                      className="rounded-full bg-primary/10 px-2 py-0.5 text-[11px] font-medium text-primary"
                    >
                      {t.titulo}
                    </span>
                  ))}
                </div>
                <button
                  type="button"
                  onClick={() => setSelectorTemasAbierto(true)}
                  className="text-xs font-medium text-primary hover:underline"
                >
                  Cambiar temas
                </button>
              </div>
            )}
          </div>

          {/* Multi-área: elegir los temas de todas las áreas y armar el PDC de
              una sola pasada. Antes había un botón «Completar todas las áreas»
              que en un PDC nuevo no completaba nada, porque sólo servía para
              las áreas cuyos temas ya se habían elegido una por una. */}
          {esMultiarea && pdc.areas.length > 1 && (
            <div className="flex flex-wrap items-center justify-between gap-3 rounded-2xl border border-primary/30 bg-primary/5 p-3">
              <p className="text-xs leading-snug text-slate-600">
                Elige los temas de tus {pdc.areas.length} áreas en una sola pantalla y{' '}
                <strong>armamos el PDC completo</strong> (respeta lo que ya llenaste).
              </p>
              <button
                type="button"
                onClick={() => setAbrirTemasPlan(true)}
                disabled={completandoTodas || autocompletando}
                className="inline-flex shrink-0 items-center gap-1.5 rounded-xl bg-primary px-3 py-2 text-sm font-medium text-white transition-colors hover:bg-primary-dark disabled:cursor-wait disabled:opacity-60"
              >
                {completandoTodas ? (
                  <>
                    <span className="h-4 w-4 rounded-full border-2 border-current border-t-transparent animate-spin" />
                    Armando…
                  </>
                ) : (
                  <>
                    <Icono nombre="rayo" /> Elegir temas y armar el PDC
                  </>
                )}
              </button>
            </div>
          )}

          <SelectorTemasPlan
            open={abrirTemasPlan}
            onClose={() => setAbrirTemasPlan(false)}
            areas={pdc.areas}
            datos={datos}
            onConfirmar={(mapaTemas) => onCompletarTodas(mapaTemas)}
          />

          {/* Camino rápido: armar el plan desde los temas elegidos (acción principal).
              Se muestra mientras el área no tenga plan (semanas), aunque ya traiga un
              objetivo por defecto precargado. */}
          {!hayAlgunaSecuencia ? (
            // Área vacía → invitación grande y clara
            <div className="rounded-2xl border border-border bg-card p-5 text-center space-y-3">
              <p className="text-2xl" aria-hidden="true">
                🪄
              </p>
              <div>
                <p className="font-semibold text-slate-800">¿Empezamos rápido?</p>
                <p className="text-sm text-slate-500">
                  La app arma el plan de {areaActual.area} a partir de los temas que elijas,
                  repartiendo las semanas por su carga de períodos. Luego ajustas lo que quieras.
                </p>
              </div>
              <button
                type="button"
                onClick={onAutocompletarArea}
                disabled={autocompletando}
                data-tour="autocompletar"
                className="btn-grad inline-flex items-center justify-center gap-2 rounded-xl px-6 py-3 text-base font-medium text-white transition-[transform,filter] duration-200 hover:-translate-y-0.5 active:scale-[0.98] disabled:opacity-60 disabled:cursor-wait disabled:hover:translate-y-0"
              >
                {autocompletando ? (
                  <>
                    <span className="h-4 w-4 rounded-full border-2 border-current border-t-transparent animate-spin" />
                    Generando…
                  </>
                ) : areaActual.temas?.length ? (
                  <>
                    <Icono nombre="rayo" className="h-5 w-5" /> Generar plan con sugerencias
                  </>
                ) : (
                  <>
                    <Icono nombre="libro" className="h-5 w-5" /> Elegir temas y generar
                  </>
                )}
              </button>
              <p className="text-xs text-slate-400">o llena cada semana manualmente más abajo</p>
            </div>
          ) : (
            // Área con contenido → acción secundaria, compacta
            <div className="flex items-center justify-between gap-3 rounded-2xl border border-border bg-card/70 p-3">
              <p className="text-xs text-slate-500 leading-snug">
                Completa lo que falte con el catálogo. <strong>Respeta lo que ya llenaste.</strong>
              </p>
              <button
                type="button"
                onClick={onAutocompletarArea}
                disabled={autocompletando}
                data-tour="autocompletar"
                className="inline-flex shrink-0 items-center gap-1.5 rounded-xl border border-primary/40 px-3 py-2 text-sm font-medium text-primary transition-colors hover:bg-primary/10 disabled:opacity-60 disabled:cursor-wait"
              >
                {autocompletando ? (
                  <>
                    <span className="h-4 w-4 rounded-full border-2 border-current border-t-transparent animate-spin" />
                    Cargando…
                  </>
                ) : (
                  <>
                    <Icono nombre="rayo" /> Completar con sugerencias
                  </>
                )}
              </button>
            </div>
          )}
          {avisoAutocomplete && (
            <div
              className={
                avisoAutocomplete.tipo === 'ok'
                  ? 'rounded-xl border border-success bg-success/10 p-3 text-sm text-success'
                  : avisoAutocomplete.tipo === 'vacio'
                    ? 'rounded-xl border border-amber-300 bg-amber-50 p-3 text-sm text-amber-900'
                    : 'rounded-xl border border-error bg-error/10 p-3 text-sm text-error'
              }
            >
              {avisoAutocomplete.texto}
            </div>
          )}

          {/* Revisión de coherencia en vivo (aparece al elegir secuencias) */}
          {hayAlgunaSecuencia && (
            <div className="rounded-2xl border border-border bg-card/70 p-3 text-sm">
              {obsArea.length === 0 ? (
                <p className="flex items-center gap-2 font-medium text-success">
                  <span aria-hidden="true">✓</span> {areaActual.area}: sin observaciones de
                  coherencia.
                </p>
              ) : (
                <>
                  <p className="mb-1.5 font-medium text-slate-700">
                    Revisión de coherencia ·{' '}
                    {erroresArea > 0 && (
                      <span className="text-danger">{erroresArea} a corregir</span>
                    )}
                    {erroresArea > 0 && avisosArea > 0 && ' · '}
                    {avisosArea > 0 && (
                      <span className="text-amber-600">{avisosArea} sugerencia(s)</span>
                    )}
                  </p>
                  <ul className="space-y-1">
                    {obsArea.map((o, i) => (
                      <li
                        key={i}
                        className={`flex items-start gap-2 ${o.tipo === 'error' ? 'text-danger' : 'text-amber-600'}`}
                      >
                        <span aria-hidden="true">{o.tipo === 'error' ? '⚠' : 'ℹ'}</span>
                        <span>{o.mensaje}</span>
                      </li>
                    ))}
                  </ul>
                </>
              )}
            </div>
          )}

          {/* Objetivo holístico del área activa (por nivel·área·grado·trimestre) */}
          <div id="sec-holistico" className="rounded-2xl border border-border bg-card p-4">
            <div className="flex items-center justify-between gap-2 mb-2">
              <p className="flex items-center gap-1.5 text-xs uppercase tracking-wide font-semibold text-slate-500">
                <Icono nombre="sol" className="h-4 w-4" /> Objetivo holístico · {areaActual.area}
              </p>
              {!areaActual.objetivoHolistico?.trim() && (
                <span className="text-[11px] text-slate-400">
                  Si lo dejas vacío, se usa el de nivel
                </span>
              )}
            </div>
            <textarea
              value={areaActual.objetivoHolistico ?? ''}
              onChange={(e) => actualizarArea({ objetivoHolistico: e.target.value })}
              rows={4}
              placeholder={OBJETIVOS_HOLISTICOS[datos.nivel] ?? 'Redacta el objetivo holístico…'}
              className="w-full resize-y rounded-xl border border-border bg-surface p-3 text-sm leading-relaxed text-slate-800 placeholder:text-slate-400 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
            />
            <GuiaObjetivoHolistico
              texto={areaActual.objetivoHolistico}
              nivel={datos.nivel}
              temas={temasDelArea}
            />
          </div>

          {/* Objetivo de aprendizaje del área activa */}
          <div id="sec-objetivo" className="rounded-2xl border border-border bg-card p-4">
            <p className="mb-2 flex items-center gap-1.5 text-xs uppercase tracking-wide font-semibold text-slate-500">
              <Icono nombre="bandera" className="h-4 w-4" /> Objetivo de aprendizaje ·{' '}
              {areaActual.area}
            </p>
            <CeldaSelector
              vacio={!areaActual.objetivo}
              textoBoton="Elegir el objetivo"
              icono={<Icono nombre="bandera" />}
              onClick={() => setSelectorObjetivoAbierto(true)}
              onQuitar={areaActual.objetivo ? () => actualizarArea({ objetivo: null }) : undefined}
            >
              {areaActual.objetivo && (
                <p className="leading-relaxed">{areaActual.objetivo.texto}</p>
              )}
            </CeldaSelector>
          </div>

          {/* Semanas del área activa */}
          <div id="sec-semanas">
            <h3 className="mb-2 flex items-center gap-1.5 px-1 text-sm font-semibold text-slate-700">
              <Icono nombre="calendario" /> Desarrollo por semanas
            </h3>
            <div className="space-y-2">
              {[1, 2, 3, 4].map((n) => (
                <SemanaCard
                  key={`${areaActiva}-${n}`}
                  numero={n}
                  semana={areaActual.semanas[n - 1]}
                  expandido={semanaExpandida === n}
                  onToggle={() => setSemanaExpandida(semanaExpandida === n ? 0 : n)}
                  onElegirContenido={() => setSemanaContenidoAbierta(n)}
                  onQuitarContenido={() =>
                    actualizarSemana(n, { contenido: null, secuencia: null })
                  }
                  onElegirSecuencia={() => setSemanaSecuenciaAbierta(n)}
                  onQuitarSecuencia={() => actualizarSemana(n, { secuencia: null })}
                  onCambiarPeriodos={(periodos) => actualizarSemana(n, { periodos })}
                />
              ))}
            </div>
          </div>
        </>
      )}

      {/* Adaptaciones curriculares — nivel PDC (una sección para todo el plan) */}
      {pdc.areas.length > 0 && (
        <div id="sec-adaptaciones">
          <AdaptacionesCurriculares
            valor={pdc.adaptaciones}
            onChange={(adaptaciones) => onChange({ ...pdc, adaptaciones })}
            contenidosDelPlan={contenidosDelPlan}
          />
        </div>
      )}

      {/* Modal: agregar nueva área */}
      <Modal
        open={selectorAreaAbierto}
        onClose={() => setSelectorAreaAbierto(false)}
        title={`Agregar ${nombreSingular.toLowerCase()}`}
      >
        <div className="max-h-[60vh] overflow-y-auto -mx-1 px-1">
          <p className="text-sm text-slate-600 mb-3">
            Elige una {nombreSingular.toLowerCase()} de saberes y conocimientos para incluir en este
            PDC:
          </p>
          <div className="grid grid-cols-1 gap-2">
            {areasDisponibles.map((a) => (
              <button
                key={a}
                type="button"
                onClick={() => {
                  agregarArea(a)
                  setSelectorAreaAbierto(false)
                }}
                className="text-left rounded-xl border-2 border-border bg-card p-3 hover:border-primary hover:bg-primary/5 transition-colors text-sm font-medium text-slate-800"
              >
                {a}
              </button>
            ))}
            {areasDisponibles.length === 0 && (
              <p className="text-sm text-slate-500 italic text-center py-4">
                Ya agregaste todas las áreas disponibles para este nivel.
              </p>
            )}
          </div>
        </div>
      </Modal>

      {/* Modal: elegir temas del plan (1–3) */}
      <SelectorTemas
        open={selectorTemasAbierto}
        onClose={() => setSelectorTemasAbierto(false)}
        contexto={contexto}
        seleccionadosIds={(areaActual?.temas ?? []).map((t) => t.id)}
        onConfirmar={onConfirmarTemas}
      />

      {/* Modal: elegir objetivo */}
      <SelectorObjetivo
        open={selectorObjetivoAbierto}
        onClose={() => setSelectorObjetivoAbierto(false)}
        contexto={contexto}
        valor={areaActual?.objetivo}
        onElegir={(o) => actualizarArea({ objetivo: o })}
      />

      {/* Modal: elegir contenido */}
      <SelectorContenido
        open={semanaContenidoAbierta !== null}
        onClose={() => setSemanaContenidoAbierta(null)}
        contexto={contexto}
        valorId={areaActual?.semanas?.[(semanaContenidoAbierta ?? 1) - 1]?.contenido?.id}
        onElegir={onElegirContenido}
      />

      {/* Modal: elegir secuencia */}
      <Modal
        open={semanaSecuenciaAbierta !== null}
        onClose={() => setSemanaSecuenciaAbierta(null)}
        title={`Secuencia para Semana ${semanaSecuenciaAbierta}`}
      >
        <div className="max-h-[70vh] overflow-y-auto -mx-1 px-1">
          <SelectorSecuencia
            key={refreshKey}
            contenido={areaActual?.semanas?.[(semanaSecuenciaAbierta ?? 1) - 1]?.contenido}
            seleccionadaId={areaActual?.semanas?.[(semanaSecuenciaAbierta ?? 1) - 1]?.secuencia?.id}
            onElegir={onElegirSecuencia}
            onCrearPersonal={onAbrirEditorPersonal}
          />
        </div>
      </Modal>

      {/* Modal: editor de secuencia propia */}
      <EditorSecuenciaPersonal
        open={editorPersonalAbierto}
        onClose={() => setEditorPersonalAbierto(false)}
        contenido={areaActual?.semanas?.[(editorPersonalSemana ?? 1) - 1]?.contenido}
        contexto={contexto}
        onGuardada={onGuardadaSecuenciaPersonal}
      />
    </div>
  )
}
