import { useState } from 'react'
import { track } from '../lib/analytics.js'
import { areasPorRevisar, resumenArea } from '../lib/editorPlan.js'
import {
  autoCompletarPorTemas,
  fetchSecuenciaCompleta,
  fetchObjetivosAprendizaje,
} from '../lib/catalogoQueries.js'
import { cargaHorariaSemanal, periodosDeLaSemana } from '../lib/cargaHoraria.js'
import { areaAFormato } from '../lib/pdcFormato.js'
import { temaDelCuaderno } from '../lib/cuadernoActividades.js'
import {
  bancoSentido,
  marcaSinSentido,
  quitoSentido,
  temaConSentido,
} from '../lib/sentido/index.js'
import { validarCoherenciaArea } from '../lib/coherenciaPDC.js'
import { arregloDe } from '../lib/arreglosPDC.js'
import { invalidarSecuenciasContenido } from '../hooks/useCatalogoSEP.js'
import {
  AREAS_POR_NIVEL,
  NIVEL_ES_MULTIAREA,
  NOMBRE_AREA_POR_NIVEL,
  OBJETIVOS_HOLISTICOS,
  sinCatalogo,
} from '../constants/sep.js'
import AreasSinCatalogo from './AreasSinCatalogo.jsx'
import CeldaSelector from './CeldaSelector.jsx'
import SemanaCard from './SemanaCard.jsx'
import SelectorObjetivo from './SelectorObjetivo.jsx'
import SelectorContenido from './SelectorContenido.jsx'
import SelectorSecuencia from './SelectorSecuencia.jsx'
import EditorSecuenciaPersonal from './EditorSecuenciaPersonal.jsx'
import PanelMaterias from './PanelMaterias.jsx'
import { cuantosDelPlan, recordarCuantos } from '../lib/temasPorPdc.js'
import AdaptacionesCurriculares from './AdaptacionesCurriculares.jsx'
import FortalecimientoPdc from './FortalecimientoPdc.jsx'
import EstrategiaEnMateria from './EstrategiaEnMateria.jsx'
import EstrategiaSecundariaPdc from './EstrategiaSecundariaPdc.jsx'
import GuiaObjetivoHolistico from './GuiaObjetivoHolistico.jsx'
import { holisticoParaTemas } from '../lib/objetivoHolistico.js'
import { esCeaTecnica, nombreDelNumero, rotuloPeriodo } from '../lib/ceaSemestral.js'
import { esCeaHumanistica, holisticoBaseHumanistica } from '../lib/ceaHumanistica.js'
import Modal from './ui/Modal.jsx'
import Icono from './ui/Icono.jsx'

import { areaVacia } from '../lib/pdcAreasVacias.js'
import { FRECUENCIAS } from '../lib/frecuenciaPruebas.js'
import { extrasDelPDC } from '../lib/terminarPDC.js'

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
export default function EditorPDCTabla({
  datos,
  pdc,
  onChange,
  areaActiva = 0,
  onAreaActiva,
  pdcsDelMaestro = [],
  pdcGuardadoId = null,
  necesidadesCuaderno = [],
  // PDC con preguntas (lib/terminarPDC.js): `{ paso: 'temas' | 'sumar', onAtras,
  // onSeguir, onTabla }`. Muestra sólo lo de esa pregunta; `null` = el editor entero.
  guiado = null,
}) {
  const setAreaActiva = onAreaActiva ?? (() => {})
  const [selectorObjetivoAbierto, setSelectorObjetivoAbierto] = useState(false)
  const [semanaContenidoAbierta, setSemanaContenidoAbierta] = useState(null)
  const [semanaSecuenciaAbierta, setSemanaSecuenciaAbierta] = useState(null)
  const [semanaExpandida, setSemanaExpandida] = useState(1)
  const [selectorAreaAbierto, setSelectorAreaAbierto] = useState(false)
  const [editorPersonalAbierto, setEditorPersonalAbierto] = useState(false)
  const [editorPersonalSemana, setEditorPersonalSemana] = useState(null)
  const [refreshKey, setRefreshKey] = useState(0)
  const [autocompletando, setAutocompletando] = useState(false)
  const [completandoTodas, setCompletandoTodas] = useState(false)
  const [avisoAutocomplete, setAvisoAutocomplete] = useState(null)
  // Sección «Tu plan» (objetivos y semanas). `null` = la decide la app; ver
  // `planVisible` más abajo.
  const [planAbierto, setPlanAbierto] = useState(null)
  // Si ya terminó el primer armado de esta visita: hasta entonces, que falten
  // semanas es lo normal y no hay nada que abrir.
  const [armadoTerminado, setArmadoTerminado] = useState(false)
  // «¿Quieres sumar algo?»: las adaptaciones son un formulario largo; se abren
  // sólo si el maestro las pide.
  // Con preguntas, si cambia temas de un plan ya armado (volvió con «Atrás» y tocó
  // «Cambiar»), «Sí, seguir» tiene que rearmar: si no, el Word salía con los temas
  // de antes aunque la pantalla mostrara los nuevos.
  const [temasCambiados, setTemasCambiados] = useState(false)
  const [verAdaptaciones, setVerAdaptaciones] = useState(
    () => (pdc.adaptaciones?.significativas ?? []).length > 0,
  )

  const esMultiarea = NIVEL_ES_MULTIAREA[datos.nivel] ?? false
  // CEA por módulos: «Módulo II · 1.er semestre», no «PDC N° 2 · 1° trimestre».
  const nivelPorModulo = esCeaTecnica(datos) || esCeaHumanistica(datos)
  // En la humanística del CEA el objetivo parte del de la ETAPA (Planes y
  // Programas EPJA); el del catálogo era el mismo genérico para los cinco años.
  const baseDelHolistico = (sugerida, area) =>
    esCeaHumanistica(datos)
      ? holisticoBaseHumanistica(datos.grado, area)
      : sugerida.objetivoHolistico || OBJETIVOS_HOLISTICOS[datos.nivel] || ''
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
  // ¿Ya se armó algo en el PDC? De esto depende que aparezca el índice de
  // revisión: el maestro sólo necesita esas secciones cuando hay plan que mirar.
  const hayPlanGenerado = pdc.areas.some((a) => a.semanas?.some((s) => s.secuencia))
  // Lo que falta en alguna materia NO se puede plegar: el objetivo es obligatorio
  // para descargar y una semana sin plan sale en blanco. Si todo está completo, la
  // sección queda plegada y el maestro la abre si quiere editar.
  const porRevisar = areasPorRevisar(pdc.areas)
  const generandoAhora = completandoTodas || autocompletando
  const faltaAlgo = !generandoAhora && (armadoTerminado || hayPlanGenerado) && porRevisar.length > 0
  const planVisible = faltaAlgo || (planAbierto ?? false)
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
    ? validarCoherenciaArea(
        areaAFormato(areaActual, {
          nivel: datos.nivel,
          grado: datos.grado,
          periodosSemana: periodosArea,
        }),
        { periodosSemana: periodosArea },
      )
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
      // La carga oficial del área manda sobre lo que declare la secuencia: ver
      // `periodosDeLaSemana`. Esta casilla acaba en el PDC que se entrega.
      periodos: periodosDeLaSemana({
        nivel: datos.nivel,
        area: areaActual.area,
        grado: datos.grado,
        secuencia: completa,
      }),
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
        ? {
            ...s,
            secuencia: completa,
            periodos: periodosDeLaSemana({
              nivel: datos.nivel,
              area: areaActual.area,
              grado: datos.grado,
              secuencia: completa,
            }),
          }
        : s,
    )
    actualizarArea({ semanas: nuevasSem })
    setEditorPersonalAbierto(false)
    setSemanaSecuenciaAbierta(null)
  }

  // Guarda los temas de una materia y auto-deriva sus períodos/semana desde la
  // carga horaria oficial (si el docente no los fijó a mano).
  // `extra` trae `temasElegidos: true` cuando la elección viene del maestro en
  // la ventana de temas. Es lo que distingue «todavía no eligió» de «eligió que
  // ninguno», y sin ello vaciar la lista devolvía la sugerencia del catálogo.
  const setTemasDeArea = (i, temas, extra = {}) => {
    if (pdc.areas[i]?.semanas?.some((s) => s.secuencia)) setTemasCambiados(true)
    const nuevas = pdc.areas.map((a, idx) =>
      idx === i
        ? {
            ...a,
            ...extra,
            temas,
            periodos:
              a.periodos ??
              cargaHorariaSemanal({ nivel: datos.nivel, area: a.area, grado: datos.grado }) ??
              null,
          }
        : a,
    )
    onChange({ ...pdc, areas: nuevas })
  }

  /**
   * Rearma UNA materia ya generada con los temas que el maestro tiene marcados.
   * Los temas llegan por parámetro porque pueden ser los sugeridos por el
   * catálogo, que aún no están guardados en `pdc`.
   */
  const onAutocompletarArea = async (i = areaActiva, temasElegidos = null) => {
    const area = pdc.areas[i]
    if (!area || autocompletando || completandoTodas) return
    const temas = temasElegidos ?? area.temas
    if (!temas?.length) return
    setAutocompletando(true)
    setAvisoAutocomplete(null)
    try {
      const ctx = {
        nivel: datos.nivel,
        area: area.area,
        grado: datos.grado,
        trimestre: Number(datos.trimestre),
      }
      const sugerida = await autoCompletarPorTemas(ctx, temas)
      if (!sugerida) {
        setAvisoAutocomplete({
          tipo: 'vacio',
          texto: `No hay secuencias en el catálogo para los temas elegidos en ${area.area}. Puedes llenar las semanas a mano o usar "Crea la tuya".`,
        })
        return
      }
      // El holístico se especializa nombrando SOLO los temas del plan: recorta la
      // enumeración trimestral del catálogo a los temas elegidos (fallback: anexa).
      const titulosTemas = temas.map((t) => t.titulo).filter(Boolean)
      const baseHolistico = baseDelHolistico(sugerida, area.area)
      const nuevoArea = {
        ...area,
        temas,
        objetivo: area.objetivo ?? sugerida.objetivo,
        objetivoHolistico:
          area.objetivoHolistico?.trim() || holisticoParaTemas(baseHolistico, titulosTemas),
        periodos:
          area.periodos ??
          cargaHorariaSemanal({ nivel: datos.nivel, area: area.area, grado: datos.grado }) ??
          null,
        semanas: sugerida.semanas,
      }
      const nuevas = pdc.areas.map((a, idx) => (idx === i ? nuevoArea : a))
      onChange({ ...pdc, areas: nuevas })
      setTemasCambiados(false)
      const semanasLlenadas = sugerida.semanas.filter((s) => s.secuencia).length
      setAvisoAutocomplete({
        tipo: 'ok',
        texto: `Plan armado en ${area.area}: ${titulosTemas.length} tema${titulosTemas.length === 1 ? '' : 's'}, objetivo + ${semanasLlenadas} ${semanasLlenadas === 1 ? 'semana' : 'semanas'} con secuencia. Puedes ajustar cualquier celda.`,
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
  const onCompletarTodas = async (mapaTemas = null, { automatico = false } = {}) => {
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
            const baseHolistico = baseDelHolistico(sugerida, a.area)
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
      setTemasCambiados(false)
      track('pdc_plan_armado', { nivel: datos.nivel, automatico, areas: nuevasAreas.length })
      if (automatico && conPlan && !sinTemas.length) {
        setAvisoAutocomplete({
          tipo: 'ok',
          texto:
            'Tu plan ya está armado con los temas sugeridos. Si cambias algún tema, vuelve a armarlo; si no, ya puedes descargarlo.',
        })
        return { conPlan, sinTemas }
      }
      const partes = []
      if (conPlan) partes.push(`${conPlan} área${conPlan === 1 ? '' : 's'} con su plan completo`)
      if (sinTemas.length)
        partes.push(`sin temas en el catálogo (llénalas a mano): ${sinTemas.join(', ')}`)
      setAvisoAutocomplete({
        tipo: sinTemas.length ? 'vacio' : 'ok',
        texto: partes.length ? `Listo · ${partes.join(' · ')}.` : 'Todo listo.',
      })
      return { conPlan, sinTemas }
    } catch (e) {
      console.error('Completar todas falló:', e)
      setAvisoAutocomplete({
        tipo: 'error',
        texto: 'No pudimos completar todas las áreas. Intenta de nuevo.',
      })
    } finally {
      setCompletandoTodas(false)
      setArmadoTerminado(true)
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

  // ── Con preguntas: sólo lo de la pregunta en pantalla ──────────────
  if (guiado && pdc.areas.length > 0) {
    if (guiado.paso === 'temas') {
      return (
        <div className="space-y-3">
          <PanelMaterias
            areas={pdc.areas}
            activa={areaActiva}
            onCambiar={setAreaActiva}
            onTemas={setTemasDeArea}
            onGenerarTodo={async (mapa, opciones) => {
              const r = await onCompletarTodas(mapa, opciones)
              if (r?.conPlan) guiado.onSeguir()
            }}
            onRehacerArea={onAutocompletarArea}
            nombreSingular={nombreSingular}
            datos={datos}
            pdcsDelMaestro={pdcsDelMaestro}
            pdcGuardadoId={pdcGuardadoId}
            generando={generandoAhora}
            cuantos={cuantosDelPlan(pdc)}
            guiado={{ ...guiado, temasCambiados }}
          />
          {avisoAutocomplete && avisoAutocomplete.tipo !== 'ok' && (
            <p
              className={`rounded-xl border p-3 text-sm ${
                avisoAutocomplete.tipo === 'vacio'
                  ? 'border-amber-300 bg-amber-50 text-amber-900'
                  : 'border-error bg-error/10 text-error'
              }`}
            >
              {avisoAutocomplete.texto}
            </p>
          )}
        </div>
      )
    }
    // «¿Quieres sumar algo?». Cada bloque ya se esconde solo si no va con ese
    // curso (Estrategia por materia en Primaria, por capacidad en Secundaria,
    // fortalecimiento donde hay banco), así que aquí sólo aparece lo que sirve.
    return (
      <div className="space-y-3">
        <EstrategiaEnMateria
          datos={datos}
          areas={pdc.areas}
          onChangeAreas={(areas) => onChange({ ...pdc, areas })}
        />
        <EstrategiaSecundariaPdc
          datos={datos}
          areas={pdc.areas}
          onChangeAreas={(areas) => onChange({ ...pdc, areas })}
        />
        <FortalecimientoPdc
          datos={datos}
          areas={pdc.areas}
          valor={pdc.fortalecimiento ?? []}
          onChange={(fortalecimiento) => onChange({ ...pdc, fortalecimiento })}
        />
        {/* Cada cuánto toma prueba escrita: el Cuaderno propone las pruebas con
            esa frecuencia (lib/frecuenciaPruebas.js). No va al Word. */}
        <div className="tarjeta-buho p-4">
          <p className="buho-tinta text-base font-extrabold">
            📝 ¿Cada cuánto tomas prueba escrita?
          </p>
          <p className="buho-suave mt-0.5 text-xs font-semibold">
            Tu Cuaderno te las propone con su fecha y su tema.
          </p>
          <div
            className="mt-3 flex flex-wrap gap-2"
            role="group"
            aria-label="Cada cuánto tomas prueba"
          >
            {FRECUENCIAS.map((f) => (
              <button
                key={f.id}
                type="button"
                aria-pressed={pdc.pruebas === f.id}
                onClick={() => onChange({ ...pdc, pruebas: pdc.pruebas === f.id ? null : f.id })}
                className="arcilla px-4 text-sm"
                style={{ minHeight: 42 }}
              >
                {f.texto}
              </button>
            ))}
          </div>
        </div>
        {verAdaptaciones ? (
          <div id="sec-adaptaciones">
            <AdaptacionesCurriculares
              valor={pdc.adaptaciones}
              onChange={(adaptaciones) => onChange({ ...pdc, adaptaciones })}
              contenidosDelPlan={contenidosDelPlan}
              desdeCuaderno={necesidadesCuaderno}
              autoTraer={false}
            />
          </div>
        ) : (
          <div className="tarjeta-buho p-3">
            <button
              type="button"
              onClick={() => setVerAdaptaciones(true)}
              className="arcilla w-full px-4 text-sm"
            >
              🤝 Adaptaciones para estudiantes con NEE
            </button>
            <p className="mt-1.5 text-center text-xs text-slate-500">
              Si tienes estudiantes con necesidades educativas: mismos temas, con su adaptación.
            </p>
          </div>
        )}
        <div className="sticky bottom-20 z-10 flex gap-3 md:bottom-4">
          <button type="button" onClick={guiado.onAtras} className="arcilla px-5 text-base">
            ‹ Atrás
          </button>
          <button
            type="button"
            onClick={guiado.onSeguir}
            className="arcilla-principal flex-1 px-4 text-center text-base"
          >
            {extrasDelPDC(pdc).length ? 'Listo, ver mi PDC ›' : 'Nada más, ver mi PDC ›'}
          </button>
        </div>
      </div>
    )
  }

  return (
    <div className="space-y-4">
      {/* Cabecera con datos + progreso global */}
      <div className="rounded-2xl bg-primary text-white p-4 shadow-sm">
        <div className="flex flex-wrap items-start justify-between gap-2 mb-3">
          <div className="min-w-0">
            <p className="text-xs uppercase tracking-wide font-semibold opacity-80">
              {nivelPorModulo ? nombreDelNumero(datos) : `PDC N° ${datos.num_pdc}`}
            </p>
            <h2 className="text-lg font-semibold leading-tight">
              {esMultiarea
                ? `${pdc.areas.length} ${pdc.areas.length === 1 ? 'área' : 'áreas'}`
                : areaActual?.area || 'Sin área'}
            </h2>
            <p className="text-sm opacity-90">
              {datos.nivel} · {datos.grado} · {rotuloPeriodo(datos)}
            </p>
          </div>
          <span className="shrink-0 rounded-full bg-card/90 px-2.5 py-0.5 text-xs font-semibold text-primary">
            {progresoGlobal}% completo
          </span>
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
          {/* Las materias del PDC y sus temas: lo único que el maestro tiene
              que decidir aquí, y el botón que arma todo lo demás. */}
          <PanelMaterias
            areas={pdc.areas}
            activa={areaActiva}
            onCambiar={(i) => {
              setAreaActiva(i)
              setSemanaExpandida(1)
            }}
            onTemas={setTemasDeArea}
            onGenerarTodo={onCompletarTodas}
            onRehacerArea={onAutocompletarArea}
            onAgregar={
              esMultiarea && areasDisponibles.length > 0 ? () => setSelectorAreaAbierto(true) : null
            }
            onEliminar={esMultiarea ? eliminarArea : null}
            nombreSingular={nombreSingular}
            datos={datos}
            pdcsDelMaestro={pdcsDelMaestro}
            pdcGuardadoId={pdcGuardadoId}
            generando={completandoTodas || autocompletando}
            preguntarTemas
            cuantos={cuantosDelPlan(pdc)}
            onCuantos={(n) => {
              recordarCuantos(n)
              onChange({ ...pdc, temasPorPdc: n })
            }}
          />
          {/* Debajo de «Armar mi plan»: la Estrategia Nacional desde la materia
              (pedido del usuario, 18-10-2026), en cualquier área de Primaria. */}
          <EstrategiaEnMateria
            datos={datos}
            areas={pdc.areas}
            onChangeAreas={(areas) => onChange({ ...pdc, areas })}
          />
          {/* En Secundaria, la Estrategia por capacidades con las actividades
              del Ministerio para cada área (dueño, 19-10-2026). */}
          <EstrategiaSecundariaPdc
            datos={datos}
            areas={pdc.areas}
            onChangeAreas={(areas) => onChange({ ...pdc, areas })}
          />
          {/* El banco de fortalecimiento por estaciones (pedido del usuario,
              15-10-2026), en su propio apartado del PDC. */}
          <FortalecimientoPdc
            datos={datos}
            areas={pdc.areas}
            valor={pdc.fortalecimiento ?? []}
            onChange={(fortalecimiento) => onChange({ ...pdc, fortalecimiento })}
          />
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

          {/* Adaptaciones justo debajo del plan armado: es lo único que el
              maestro suele tener que decidir a mano después de armar. */}
          <div id="sec-adaptaciones">
            <AdaptacionesCurriculares
              valor={pdc.adaptaciones}
              onChange={(adaptaciones) => onChange({ ...pdc, adaptaciones })}
              contenidosDelPlan={contenidosDelPlan}
              desdeCuaderno={necesidadesCuaderno}
              // Nunca se llena solo (05-11-2026): el PDC puede ser para otro colegio. Se ofrece con un botón.
              autoTraer={false}
            />
          </div>

          {/* «Tu plan»: objetivos y semanas, PLEGADO. De 4.936 semanas de 822 PDC
              de un mes, ninguna tenía una secuencia elegida a mano: el maestro
              arma y descarga. Se abre sola si a alguna materia le falta algo. */}
          <div id="sec-plan" className="rounded-2xl border border-border bg-card">
            <button
              type="button"
              onClick={() => !faltaAlgo && setPlanAbierto(!planVisible)}
              aria-expanded={planVisible}
              className="flex w-full items-center justify-between gap-3 px-4 py-3 text-left"
            >
              <span className="min-w-0">
                <span className="flex items-center gap-1.5 text-sm font-semibold text-slate-700">
                  <Icono nombre="calendario" className="h-4 w-4" /> Tu plan · objetivos y semanas
                </span>
                <span
                  className={`mt-0.5 block truncate text-xs ${faltaAlgo ? 'text-amber-700' : 'text-slate-500'}`}
                >
                  {generandoAhora
                    ? 'Armando tu plan…'
                    : faltaAlgo
                      ? `Revisa: ${porRevisar.join(', ')}`
                      : pdc.areas.length === 1
                        ? resumenArea(pdc.areas[0])
                        : `${pdc.areas.length} ${nombreSingular === 'Campo' ? 'campos' : 'áreas'} con objetivo y semanas`}
                </span>
              </span>
              {!faltaAlgo && (
                <span className="shrink-0 text-xs font-medium text-primary">
                  {planVisible ? 'Ocultar' : 'Ver o editar'}
                </span>
              )}
            </button>

            {planVisible && (
              <div className="space-y-4 border-t border-border p-3">
                {esMultiarea && pdc.areas.length > 1 && (
                  <p className="px-1 text-xs text-slate-500">
                    Mostrando <strong>{areaActual.area}</strong>. Para ver otra, tócala en la lista
                    de arriba.
                  </p>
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
                              <span className="flex-1">{o.mensaje}</span>
                              {(() => {
                                // El mismo arreglo de un toque que en la vista previa.
                                const arr = arregloDe(o, areaActual, {
                                  periodosSemana: periodosArea,
                                })
                                return arr ? (
                                  <button
                                    type="button"
                                    onClick={() =>
                                      onChange({
                                        ...pdc,
                                        areas: pdc.areas.map((a, i) =>
                                          i === areaActiva ? arr.aplicar(a) : a,
                                        ),
                                      })
                                    }
                                    className="shrink-0 rounded-lg border border-border bg-card px-2 py-0.5 text-xs font-medium text-primary hover:bg-primary/10"
                                  >
                                    {arr.etiqueta}
                                  </button>
                                ) : null
                              })()}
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
                      <Icono nombre="sol" className="h-4 w-4" /> Objetivo holístico ·{' '}
                      {areaActual.area}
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
                    placeholder={
                      OBJETIVOS_HOLISTICOS[datos.nivel] ?? 'Redacta el objetivo holístico…'
                    }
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
                    onQuitar={
                      areaActual.objetivo ? () => actualizarArea({ objetivo: null }) : undefined
                    }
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
                    {[1, 2, 3, 4].map((n) => {
                      const semana = areaActual.semanas[n - 1]
                      const cuaderno = semana?.contenido
                        ? temaDelCuaderno({
                            nivel: datos.nivel,
                            area: areaActual.area,
                            grado: datos.grado,
                            trimestre: semana.contenido.trimestre ?? datos.trimestre,
                            titulo: semana.contenido.titulo,
                          })
                        : null
                      const bancoDelArea = bancoSentido({
                        nivel: datos.nivel,
                        area: areaActual.area,
                      })
                      const sentido =
                        semana?.contenido && bancoDelArea
                          ? temaConSentido(semana.contenido, bancoDelArea)
                          : null
                      return (
                        <SemanaCard
                          key={`${areaActiva}-${n}`}
                          numero={n}
                          semana={semana}
                          cuaderno={cuaderno}
                          // Se guarda junto al id del tema: si el maestro cambia el
                          // contenido de la semana, la línea no se cuela en el nuevo.
                          incluirCuaderno={
                            !!semana?.cuaderno &&
                            semana.cuaderno.contenidoId === semana?.contenido?.id
                          }
                          onIncluirCuaderno={(si) =>
                            actualizarSemana(n, {
                              cuaderno:
                                si && cuaderno
                                  ? {
                                      contenidoId: semana.contenido.id,
                                      titulo: cuaderno.titulo,
                                      paginas: cuaderno.paginas,
                                    }
                                  : null,
                            })
                          }
                          sentido={sentido}
                          // Va por defecto: sólo se guarda cuando el maestro lo quita.
                          incluirSentido={!quitoSentido(semana)}
                          onIncluirSentido={(si) =>
                            actualizarSemana(n, { sinSentido: marcaSinSentido(semana, si) })
                          }
                          expandido={semanaExpandida === n}
                          onToggle={() => setSemanaExpandida(semanaExpandida === n ? 0 : n)}
                          onElegirContenido={() => setSemanaContenidoAbierta(n)}
                          onQuitarContenido={() =>
                            actualizarSemana(n, { contenido: null, secuencia: null })
                          }
                          onElegirSecuencia={() => setSemanaSecuenciaAbierta(n)}
                          onQuitarSecuencia={() => actualizarSemana(n, { secuencia: null })}
                          onCambiarPeriodos={(periodos) => actualizarSemana(n, { periodos })}
                          periodosPorDefecto={periodosDeLaSemana({
                            nivel: datos.nivel,
                            area: areaActual.area,
                            grado: datos.grado,
                            secuencia: areaActual.semanas[n - 1]?.secuencia,
                          })}
                        />
                      )
                    })}
                  </div>
                </div>
              </div>
            )}
          </div>
        </>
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
            {areasDisponibles
              .filter((a) => !sinCatalogo(a))
              .map((a) => (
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
            <AreasSinCatalogo
              disponibles={areasDisponibles}
              onToggle={(a) => {
                agregarArea(a)
                setSelectorAreaAbierto(false)
              }}
            />
            {areasDisponibles.length === 0 && (
              <p className="text-sm text-slate-500 italic text-center py-4">
                Ya agregaste todas las áreas disponibles para este nivel.
              </p>
            )}
          </div>
        </div>
      </Modal>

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
