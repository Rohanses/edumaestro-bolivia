import { holisticosDelDocumento } from '../lib/holisticoDocumento.js'
import { useRef, useState } from 'react'
import Modal from './ui/Modal.jsx'
import { AREAS_CEA_HUMANISTICA, encabezadoDeNivel, formacionCEA } from '../constants/sep.js'
import { FORMATOS_PDC, formatoPorDefecto } from '../constants/formatosPDC.js'
import SelectorOrientacion from './SelectorOrientacion.jsx'
import { validarCoherenciaArea } from '../lib/coherenciaPDC.js'
import { lineasConVineta } from '../lib/pdcFormato.js'
import { TITULO_VERIFICACION } from '../lib/estrategiaEnMateria.js'
import { unidadesDelPlan } from '../lib/unidadesCEA.js'
import {
  estudiantesConAdaptacion,
  etiquetaFila,
  nombreNecesidad,
} from '../lib/adaptacionesTemas.js'
import { NORMA } from '../lib/normaVigente.js'

/**
 * Vista previa fiel del PDC antes de descargar el .docx.
 * Renderiza exactamente la misma estructura que docxGenerator.js: cabecera del
 * nivel, datos referenciales, objetivo holístico, una tabla principal por área
 * con las 6 columnas oficiales, y la tabla de adaptaciones curriculares.
 *
 * Props:
 *  - open / onClose: control del modal
 *  - datos: { nivel, grado, trimestre, num_pdc, periodos_semana, fechas,
 *             distrito, unidad_educativa, director, maestro,
 *             objetivoHolistico, areas: [{ area, objetivoAprendizaje, semanas, criterios }] }
 *  - onConfirmar: callback "Confirmar y descargar"
 *  - descargando: el documento se está generando; el botón gira y no acepta otro toque
 *  - advertencia: texto opcional (borrador incompleto) mostrado arriba en ámbar
 *  - etiquetaArreglo(idxArea, obs): texto del botón que arregla esa observación,
 *    o null si no tiene arreglo automático (`lib/arreglosPDC.js`)
 *  - onArreglar(idxArea, obs): aplica ese arreglo; con obs = null, todos los del PDC
 *  - enLinea: cuántos recursos del PDC necesitan internet; con onSinInternet, se
 *    ofrece cambiarlos por material impreso (aula sin conexión)
 *  - conIntegrador: cuántas áreas pueden cerrar con un producto que une sus temas;
 *    con onIntegrador, se ofrece agregarlo a la Producción de la última semana
 *  - miniProyectos: los mini proyectos comunitarios que se pueden elegir, el
 *    sugerido primero ([{ id, titulo }], ver lib/sentido/miniProyecto.js). El
 *    maestro elige uno y lo usa como quiera (decisión del usuario, 29-12-2026,
 *    «ambos y elegible»): onMiniProyecto(id) suma su fase a la Producción y
 *    onFichaMiniProyecto(id) baja la hoja aparte
 *  - areasConOficios: las áreas (Secundaria) que tienen ficha de oficios y
 *    carreras; onFichaOficios(area) la baja (lib/sentido/oficiosPorArea.js)
 *  - unidades: fenómenos para la unidad integrada del trimestre ([{ id, titulo }],
 *    lib/sentido/unidadIntegrada.js); onUnidad(id) suma la línea a la
 *    Producción de la primera semana y onFichaUnidad(id) baja la hoja para los colegas
 */

// El ANCHO REAL del papel a 96 dpi: A4 vertical son 210 mm y apaisado 297. Es
// la medida del papel, no una caja cómoda: mantenerla fiel es lo que hace que
// el zoom signifique algo y que aquí se vea si el texto entra en la celda.
//
// Antes era 1123 SIEMPRE, o sea que la hoja vertical se dibujaba con el ancho de
// una apaisada: las celdas salían más holgadas en pantalla que en el papel,
// justo lo contrario de lo que esta pantalla existe para mostrar.
const ANCHO_HOJA = { vertical: 794, horizontal: 1123 }
const ZOOM_MIN = 0.4
const ZOOM_MAX = 1.6

/** El búho dice qué PDC es, para que la maestra sepa que mira el correcto. */
function tituloPrevia(datos) {
  const n = Number(datos?.num_pdc)
  return Number.isFinite(n) && n > 0 ? `Así queda tu PDC N° ${n}` : 'Así queda tu PDC'
}

export default function VistaPreviaPDC({
  open,
  onClose,
  datos,
  onConfirmar,
  descargando = false,
  advertencia = '',
  formato,
  orientacion = 'vertical',
  onCambiarOrientacion = null,
  etiquetaArreglo = null,
  onArreglar = null,
  enLinea = 0,
  onSinInternet = null,
  conIntegrador = 0,
  onIntegrador = null,
  miniProyectos = [],
  onMiniProyecto = null,
  onFichaMiniProyecto = null,
  miniProyectoPuesto = false,
  proyectoDelTrimestre = null,
  areasConOficios = [],
  onFichaOficios = null,
  unidades = [],
  onUnidad = null,
  onFichaUnidad = null,
}) {
  const anchoHoja = ANCHO_HOJA[orientacion] ?? ANCHO_HOJA.vertical
  // En pantalla chica la hoja entera no cabe: se arranca alejado para ver la
  // tabla completa y que el maestro decida si quiere acercarse.
  // En el celular, a lo ancho de la pantalla: al 50 % la hoja vertical se salía
  // por la derecha y la maestra tenía que arrastrarla para ver la tabla.
  const [zoom, setZoom] = useState(() => {
    if (typeof window === 'undefined' || window.innerWidth >= 900) return 1
    const z = (window.innerWidth - 64) / anchoHoja
    return Math.min(0.5, Math.max(ZOOM_MIN, Number(z.toFixed(2))))
  })
  const [obsAbiertas, setObsAbiertas] = useState(false)
  const [extrasAbiertos, setExtrasAbiertos] = useState(false)
  // El mini proyecto que eligió el maestro; si no eligió (o ya no está en la
  // lista), el sugerido por sus temas.
  const [elegidoMP, setProyectoElegido] = useState('')
  // Mientras se arma la hoja aparte el botón lo dice: antes no pasaba nada a la
  // vista y el maestro volvía a tocar (30-12-2026).
  const [preparandoHoja, setPreparandoHoja] = useState(false)
  const pedirHojaMP = async () => {
    if (preparandoHoja) return
    setPreparandoHoja(true)
    try {
      await onFichaMiniProyecto(proyectoElegido)
    } finally {
      setPreparandoHoja(false)
    }
  }
  const [elegidaUI, setUnidadElegida] = useState('')
  const unidadElegida = unidades.some((u) => u.id === elegidaUI)
    ? elegidaUI
    : (unidades[0]?.id ?? '')
  const proyectoElegido = miniProyectos.some((p) => p.id === elegidoMP)
    ? elegidoMP
    : (miniProyectos[0]?.id ?? '')
  const marcoRef = useRef(null)
  const cuantosExtras = [
    conIntegrador > 0 && onIntegrador,
    miniProyectos.length > 0 && (onMiniProyecto || onFichaMiniProyecto),
    unidades.length > 0 && (onUnidad || onFichaUnidad),
    areasConOficios.length > 0 && onFichaOficios,
  ].filter(Boolean).length

  if (!datos) return null

  const ajustarAlAncho = () => {
    const disponible = marcoRef.current?.clientWidth
    if (!disponible) return
    const z = (disponible - 32) / anchoHoja
    setZoom(Math.min(ZOOM_MAX, Math.max(ZOOM_MIN, Number(z.toFixed(2)))))
  }

  const irAlArea = (idx) => {
    document
      .getElementById(`previa-area-${idx}`)
      ?.scrollIntoView({ behavior: 'smooth', block: 'nearest' })
  }
  const areas = datos.areas?.length
    ? datos.areas
    : [
        {
          area: datos.area,
          objetivoAprendizaje: datos.objetivoAprendizaje,
          semanas: datos.semanas ?? [],
          criterios: datos.criterios ?? { ser: [], saber: [], hacer: [] },
          perfilSalida: datos.perfilSalida,
        },
      ]
  // El formato viaja dentro de `datos` (lo pone aFormatoPDC); el prop queda de
  // respaldo para quien monte el modal sin pasar por ahi.
  const formatoId = datos.formato || formato || formatoPorDefecto(datos.nivel)
  // CEA no entrega un PDC: su documento tiene otros datos referenciales, lleva
  // el Objetivo General del POA y no lleva adaptaciones curriculares.
  const esModularCEA = formatoId === 'modulos'
  // El formato OFICIAL de la Guia Metodologica: por campo de saberes y con el
  // producto del modulo, que es lo que cierra la formacion productiva.
  const esModularSemestre = formatoId === 'modular_semestre'
  const esAulaTaller = formatoId === 'aula_taller'
  const objetivoHolistico = datos.objetivoHolistico?.trim() || ''
  // Plantilla oficial 2026: «Objetivo holístico de nivel» arriba; el del área
  // aparte (una vez si todas lo comparten). Igual que el Word y el PDF.
  const hol = holisticosDelDocumento({ nivel: datos.nivel, objetivoHolistico, areas })
  // La nota de adaptaciones generales es única del plan: va en la PRIMERA área con
  // contenido (no en una área vacía agregada sin llenar).
  const areaTieneContenido = (a) =>
    Boolean(a.objetivoAprendizaje?.trim()) ||
    (a.semanas ?? []).some((s) => s?.contenido?.trim() || s?.momentos?.trim())
  const idxNotaAdapt = Math.max(0, areas.findIndex(areaTieneContenido))
  // Temas elegidos pero plan sin armar: la tabla sale con los temas y el resto
  // en blanco. Se dice con todas las letras en vez de dejar que el maestro
  // piense que la vista previa está rota, que es lo que parecía.
  const semanasDe = (a) => a.semanas ?? []
  const hayTemas = areas.some((a) => semanasDe(a).some((s) => s?.contenido?.trim()))
  const hayMomentos = areas.some((a) => semanasDe(a).some((s) => s?.momentos?.trim()))
  const hayObjetivo = areas.some((a) => a.objetivoAprendizaje?.trim())
  const sinArmar = hayTemas && !hayMomentos
  // Ni temas, ni momentos, ni objetivo: no hay nada que enseñar. Sin esto la
  // previa dibujaba la tabla en blanco y parecía estar rota.
  const vacioTotal = !hayTemas && !hayMomentos && !hayObjetivo
  const adaptGeneral = datos.adaptaciones?.general?.trim() || ''
  const adaptSignificativas = estudiantesConAdaptacion(datos.adaptaciones?.significativas)
  const tipoNEE = nombreNecesidad

  // Revisión de coherencia (recursos↔momentos, valoración, criterios, etc.)
  // Con los periodos DEL ÁREA, que son los que fijan cuántos criterios imprime el
  // documento: con los del PDC, un área de 2 h pedía un tercer criterio que
  // después no salía.
  const obsPorArea = areas.map((a) =>
    validarCoherenciaArea(a, { periodosSemana: a.periodos ?? datos.periodos_semana }),
  )
  const todas = obsPorArea.flat()
  const arreglo = (idx, o) => (onArreglar && etiquetaArreglo ? etiquetaArreglo(idx, o) : null)
  const arreglables = obsPorArea.reduce(
    (n, obs, idx) => n + obs.filter((o) => arreglo(idx, o)).length,
    0,
  )
  const errores = todas.filter((o) => o.tipo === 'error').length
  const avisos = todas.filter((o) => o.tipo === 'aviso').length

  const filaDatos = (et1, v1, et2, v2) => (
    <tr>
      <td className="border border-[#cbd5e1] bg-blue-100 px-2 py-1.5 font-semibold w-[18%]">
        {et1}
      </td>
      <td className="border border-[#cbd5e1] px-2 py-1.5 w-[32%]">{v1 || ''}</td>
      <td className="border border-[#cbd5e1] bg-blue-100 px-2 py-1.5 font-semibold w-[18%]">
        {et2}
      </td>
      <td className="border border-[#cbd5e1] px-2 py-1.5 w-[32%]">{v2 || ''}</td>
    </tr>
  )

  return (
    <Modal
      open={open}
      onClose={onClose}
      title={tituloPrevia(datos)}
      size="full"
      buho
      footer={
        // En movil los botones van a lo ancho y DESCARGAR primero: es la accion
        // a la que se vino, y en una pantalla estrecha lo primero es lo que se
        // toca. En pantalla grande vuelve al orden de siempre, a la derecha.
        <div className="flex flex-col-reverse gap-2 sm:flex-row sm:items-center sm:justify-end">
          <p className="buho-suave hidden text-xs font-semibold sm:mr-auto sm:block">
            Así se verá tu PDC en Word, al tamaño del papel. Revisa antes de descargar.
          </p>
          <button type="button" onClick={onClose} className="arcilla w-full px-6 sm:w-auto">
            ← Volver al editor
          </button>
          <button
            type="button"
            onClick={onConfirmar}
            disabled={descargando}
            className="arcilla-principal w-full px-6 text-lg sm:w-auto"
          >
            {descargando ? 'Preparando…' : '⬇️ Descargar .docx'}
          </button>
        </div>
      }
    >
      {/* Barra de control: en qué formato va a salir, a qué área saltar y
          cuánto acercarse. */}
      <div className="mb-3 flex flex-wrap items-center gap-2 pb-1">
        <span className="burbuja-del-buho buho-tinta px-3 py-1.5 text-xs font-bold">
          Formato {FORMATOS_PDC[formatoId]?.letra ?? ''} · {FORMATOS_PDC[formatoId]?.nombre ?? ''}
        </span>

        {/* Cómo va la hoja. Va aquí y no en el paso de datos porque no cambia
            el documento —son las mismas columnas con más espacio— así que lo
            único que hace falta para decidir es VERLO, y aquí se ve girar. */}
        {onCambiarOrientacion && (
          <SelectorOrientacion
            valor={orientacion}
            onCambiar={onCambiarOrientacion}
            etiqueta=""
            buho
          />
        )}

        {areas.length > 1 && (
          <div className="flex flex-wrap items-center gap-1">
            <span className="buho-suave text-xs font-semibold">Ir a:</span>
            {areas.map((a, idx) => (
              <button
                key={idx}
                type="button"
                onClick={() => irAlArea(idx)}
                className="arcilla arcilla-chica px-3 text-xs"
              >
                {a.area || `Área ${idx + 1}`}
              </button>
            ))}
          </div>
        )}

        <div className="ml-auto flex items-center gap-1">
          <button
            type="button"
            onClick={() => setZoom((z) => Math.max(ZOOM_MIN, Number((z - 0.1).toFixed(2))))}
            className="arcilla arcilla-chica w-9 text-base"
            aria-label="Alejar"
          >
            −
          </button>
          <span className="buho-suave w-11 text-center text-xs font-bold tabular-nums">
            {Math.round(zoom * 100)}%
          </span>
          <button
            type="button"
            onClick={() => setZoom((z) => Math.min(ZOOM_MAX, Number((z + 0.1).toFixed(2))))}
            className="arcilla arcilla-chica w-9 text-base"
            aria-label="Acercar"
          >
            +
          </button>
          <button
            type="button"
            onClick={ajustarAlAncho}
            className="arcilla arcilla-chica px-3 text-xs"
          >
            Ajustar
          </button>
        </div>
      </div>

      {advertencia && (
        <div className="mb-3 rounded-[24px] border border-amber-300 bg-amber-50 p-4 text-sm text-amber-900">
          {advertencia}
        </div>
      )}

      {vacioTotal && (
        <div className="mb-3 rounded-[24px] border border-amber-300 bg-amber-50 p-4 text-sm text-amber-900">
          <p className="font-semibold">Todavía no hay nada que previsualizar.</p>
          <p className="mt-0.5">
            Este PDC no tiene temas ni objetivo cargados. Vuelve al editor, elige los temas de cada
            materia y pulsa «✨ Arma el plan»; entonces esta vista mostrará tu documento.
          </p>
        </div>
      )}

      {sinArmar && (
        <div className="mb-3 rounded-[24px] border border-amber-300 bg-amber-50 p-4 text-sm text-amber-900">
          <p className="font-semibold">
            Tus temas están elegidos, pero el plan aún no está armado.
          </p>
          <p className="mt-0.5">
            Por eso ves los temas y el resto de la tabla en blanco: los momentos, los recursos y los
            criterios se llenan cuando vuelves al editor y pulsas «✨ Arma el plan». Si descargas
            así, el documento saldrá igual de vacío.
          </p>
        </div>
      )}

      {/* ── Revisión de coherencia, plegada ─────────────────────
          Abierta ocupaba media pantalla y empujaba el documento fuera de la
          vista; ahora es una línea que se abre si se quiere el detalle. */}
      <div className="tarjeta-buho mb-3 px-4 py-3 text-sm">
        {todas.length === 0 ? (
          <p className="flex items-center gap-2 font-medium text-success">
            <span aria-hidden="true">✓</span> Revisé tu PDC y está todo en orden.
          </p>
        ) : (
          <>
            <div className="flex flex-wrap items-center gap-2">
              <button
                type="button"
                onClick={() => setObsAbiertas((v) => !v)}
                aria-expanded={obsAbiertas}
                className="buho-tinta flex flex-1 items-center gap-1.5 text-left font-bold"
              >
                <span aria-hidden="true" className="text-xs">
                  {obsAbiertas ? '▾' : '▸'}
                </span>
                <span>
                  Revisé tu PDC:{' '}
                  {errores > 0 && (
                    <span className="text-danger">
                      {errores === 1 ? '1 cosa por corregir' : `${errores} cosas por corregir`}
                    </span>
                  )}
                  {errores > 0 && avisos > 0 && ' y '}
                  {avisos > 0 && (
                    <span className="text-amber-600">
                      {avisos === 1 ? '1 sugerencia' : `${avisos} sugerencias`}
                    </span>
                  )}
                </span>
              </button>
              {/* Un toque arregla todo lo que no necesita una decisión del maestro;
                  lo demás queda en la lista, con su explicación. */}
              {arreglables > 0 && (
                <button
                  type="button"
                  onClick={() => onArreglar(null, null)}
                  className="arcilla-principal arcilla-chica px-4 text-sm"
                >
                  ✨ Arreglar {arreglables === 1 ? 'esto' : `estas ${arreglables}`}
                </button>
              )}
            </div>
            {obsAbiertas &&
              obsPorArea.map((obs, idx) =>
                obs.length === 0 ? null : (
                  <div key={idx} className="mb-2 last:mb-0">
                    {areas.length > 1 && (
                      <p className="text-xs font-semibold text-slate-500">
                        {areas[idx].area || `Área ${idx + 1}`}
                      </p>
                    )}
                    <ul className="space-y-1">
                      {obs.map((o, i) => (
                        <li
                          key={i}
                          className={`flex items-start gap-2 ${o.tipo === 'error' ? 'text-danger' : 'text-amber-600'}`}
                        >
                          <span aria-hidden="true">{o.tipo === 'error' ? '⚠' : 'ℹ'}</span>
                          <span className="flex-1">{o.mensaje}</span>
                          {arreglo(idx, o) && (
                            <button
                              type="button"
                              onClick={() => onArreglar(idx, o)}
                              className="arcilla arcilla-chica shrink-0 px-3 text-xs"
                            >
                              {arreglo(idx, o)}
                            </button>
                          )}
                        </li>
                      ))}
                    </ul>
                  </div>
                ),
              )}
          </>
        )}
      </div>

      {/* Aula sin internet: no es una falta, así que va aparte de la revisión y
          sólo aparece si el PDC trae videos o páginas web. */}
      {enLinea > 0 && onSinInternet && (
        <div className="tarjeta-buho mb-3 flex flex-wrap items-center gap-2 px-4 py-3 text-sm">
          <span className="buho-tinta flex-1 font-semibold">
            <span aria-hidden="true">📵 </span>
            {enLinea === 1
              ? 'Un recurso de este PDC necesita internet.'
              : `${enLinea} recursos de este PDC necesitan internet.`}{' '}
            ¿Tu aula no tiene?
          </span>
          <button
            type="button"
            onClick={onSinInternet}
            className="arcilla arcilla-chica shrink-0 px-3 text-xs"
          >
            Cambiar por material impreso
          </button>
        </div>
      )}

      {/* Lo que se puede sumar va plegado: abierto empujaba la hoja dos
          pantallas abajo en el celular, y a la vista previa se viene a VER el
          PDC (dueño, 30-12-2026, estilo del búho). */}
      {cuantosExtras > 0 && (
        <div className="tarjeta-buho mb-3 px-4 py-3 text-sm">
          <button
            type="button"
            onClick={() => setExtrasAbiertos((v) => !v)}
            aria-expanded={extrasAbiertos}
            className="buho-tinta flex w-full items-center gap-2 text-left font-bold"
          >
            <span aria-hidden="true">🧩</span>
            <span className="flex-1">
              ¿Quieres sumar algo más?{' '}
              {cuantosExtras === 1 ? 'Hay 1 idea' : `Hay ${cuantosExtras} ideas`}
            </span>
            <span aria-hidden="true" className="buho-suave text-xs">
              {extrasAbiertos ? '▾' : '▸'}
            </span>
          </button>
          {extrasAbiertos && (
            <div className="mt-3 [&>div]:mb-2 [&>div]:shadow-none [&>div]:bg-[var(--buho-nota)]">
              {/* Producto que une los temas: va en la Producción de la última semana, no
          en un apartado nuevo (la RM 0001/2026 no lo trae; ver arreglosPDC.js). */}
              {conIntegrador > 0 && onIntegrador && (
                <div className="tarjeta-buho mb-3 flex flex-wrap items-center gap-2 px-4 py-3 text-sm">
                  <span className="buho-tinta flex-1 font-semibold">
                    <span aria-hidden="true">🧩 </span>
                    ¿Cerrar el PDC con un producto que une sus temas? Se suma a la Producción de la
                    última semana.
                  </span>
                  <button
                    type="button"
                    onClick={onIntegrador}
                    className="arcilla arcilla-chica shrink-0 px-3 text-xs"
                  >
                    Agregar producto
                  </button>
                </div>
              )}

              {/* Mini proyecto comunitario del trimestre: una fase por PDC, en la
          Producción y no en un apartado (Art. 5, RM 0001/2026: el PSP pasó al POA). */}
              {miniProyectos.length > 0 && (onMiniProyecto || onFichaMiniProyecto) && (
                <div className="tarjeta-buho mb-3 space-y-2 px-4 py-3 text-sm">
                  <p className="buho-tinta font-semibold">
                    <span aria-hidden="true">🏘️ </span>
                    Mini proyecto comunitario del trimestre, articulado al POA. Elige el proyecto y
                    úsalo como prefieras: dentro de la Producción de la última semana, como hoja
                    aparte para el curso, o las dos.
                  </p>
                  <div className="flex flex-wrap items-center gap-2">
                    <select
                      aria-label="Mini proyecto"
                      value={proyectoElegido}
                      onChange={(event) => setProyectoElegido(event.target.value)}
                      // En su propia fila: al lado de los botones el celular
                      // cortaba el nombre del proyecto («Antes de firr…»).
                      className="arcilla arcilla-chica w-full min-w-0 basis-full px-3 text-xs"
                    >
                      {miniProyectos.map((p, i) => (
                        <option key={p.id} value={p.id}>
                          {p.titulo}
                          {p.id === proyectoDelTrimestre
                            ? ' (el de este trimestre)'
                            : i === 0 && !proyectoDelTrimestre
                              ? ' (sugerido por tus temas)'
                              : ''}
                        </option>
                      ))}
                    </select>
                    {onMiniProyecto && (
                      <button
                        type="button"
                        onClick={() => onMiniProyecto(proyectoElegido)}
                        className="arcilla arcilla-chica shrink-0 px-3 text-xs"
                      >
                        Agregar a la Producción
                      </button>
                    )}
                    {onFichaMiniProyecto && (
                      <button
                        type="button"
                        onClick={pedirHojaMP}
                        disabled={preparandoHoja}
                        aria-busy={preparandoHoja}
                        className="arcilla arcilla-chica shrink-0 px-3 text-xs"
                      >
                        {preparandoHoja ? 'Preparando la hoja…' : 'Hoja aparte para el curso'}
                      </button>
                    )}
                  </div>
                  {proyectoDelTrimestre && proyectoElegido === proyectoDelTrimestre && (
                    <p className="buho-suave text-xs">
                      <span aria-hidden="true">📌 </span>
                      Es el proyecto que ya elegiste para este trimestre: así las tres fases siguen
                      el mismo proyecto. Puedes cambiarlo si quieres.
                    </p>
                  )}
                  {/* Antes el botón desaparecía sin decir nada y parecía que no
                      había hecho caso. */}
                  {miniProyectoPuesto && !onMiniProyecto && (
                    <p className="buho-suave text-xs" role="status">
                      <span aria-hidden="true">✅ </span>
                      Ya está en la Producción de la última semana del PDC. La hoja aparte se puede
                      bajar las veces que quieras.
                    </p>
                  )}
                </div>
              )}

              {/* Unidad integrada: una línea en la Producción de la primera semana,
          nunca un apartado (Art. 5, RM 0001/2026), y una hoja para los colegas. */}
              {unidades.length > 0 && (onUnidad || onFichaUnidad) && (
                <div className="tarjeta-buho mb-3 space-y-2 px-4 py-3 text-sm">
                  <p className="buho-tinta font-semibold">
                    <span aria-hidden="true">🔗 </span>
                    Unidad integrada del trimestre: un fenómeno de la comunidad que trabajan dos o
                    tres áreas a la vez. Ponlo en la Producción de la primera semana y comparte la
                    hoja con los maestros de las otras áreas.
                  </p>
                  <div className="flex flex-wrap items-center gap-2">
                    <select
                      aria-label="Unidad integrada"
                      value={unidadElegida}
                      onChange={(event) => setUnidadElegida(event.target.value)}
                      className="arcilla arcilla-chica min-w-0 flex-1 px-3 text-xs"
                    >
                      {unidades.map((u, i) => (
                        <option key={u.id} value={u.id}>
                          {u.titulo}
                          {i === 0 ? ' (sugerida por tus áreas)' : ''}
                        </option>
                      ))}
                    </select>
                    {onUnidad && (
                      <button
                        type="button"
                        onClick={() => onUnidad(unidadElegida)}
                        className="arcilla arcilla-chica shrink-0 px-3 text-xs"
                      >
                        Agregar a la Producción
                      </button>
                    )}
                    {onFichaUnidad && (
                      <button
                        type="button"
                        onClick={() => onFichaUnidad(unidadElegida)}
                        className="arcilla arcilla-chica shrink-0 px-3 text-xs"
                      >
                        Hoja para los colegas
                      </button>
                    )}
                  </div>
                </div>
              )}

              {/* Oficios y carreras: una hoja aparte para orientar (Ley 070, BTH), no
          parte del PDC. */}
              {areasConOficios.length > 0 && onFichaOficios && (
                <div className="tarjeta-buho mb-3 space-y-2 px-4 py-3 text-sm">
                  <p className="buho-tinta font-semibold">
                    <span aria-hidden="true">🧰 </span>
                    ¿En qué trabajan quienes usan esta materia? Una hoja para el curso con oficios
                    de Bolivia y las carreras técnicas del BTH que siguen ese camino.
                  </p>
                  <div className="flex flex-wrap gap-2">
                    {areasConOficios.map((area) => (
                      <button
                        key={area}
                        type="button"
                        onClick={() => onFichaOficios(area)}
                        className="arcilla arcilla-chica px-3 text-xs"
                      >
                        Oficios y carreras · {area}
                      </button>
                    ))}
                  </div>
                </div>
              )}
            </div>
          )}
        </div>
      )}

      {/* ── La hoja ─────────────────────────────────────────────
          El documento se dibuja sobre una hoja del ancho real del papel y se
          escala con el zoom. A ancho de pantalla la tabla se veía más holgada
          de lo que sale impresa, y eso engañaba justo en lo que el maestro
          viene a mirar aquí: si el texto entra en la celda. */}
      <div
        ref={marcoRef}
        className="tarjeta-buho overflow-auto p-2 sm:p-4"
        style={{ maxHeight: '60vh' }}
      >
        <div style={{ width: 'fit-content', margin: '0 auto' }}>
          <div
            style={{
              width: anchoHoja,
              // `zoom` y no `transform: scale`: scale no cambia el espacio que
              // ocupa el elemento, así que el contenedor no reservaba el alto de
              // la hoja escalada y no se podía desplazar hasta el final. Medirlo
              // a mano pedía un ResizeObserver, que sólo se entrega si la página
              // está pintando: en una pestaña de fondo no dispara nunca.
              zoom,
              // Márgenes del documento (≈2 cm): el ancho útil de la tabla tiene
              // que ser el de verdad, no el del contenedor.
              padding: '38px 45px',
            }}
            className="bg-white text-[12px] leading-snug text-[#0f172a] font-serif shadow-xl"
          >
            {esModularSemestre || esAulaTaller ? (
              <PreviaPlanificacionCEA
                datos={datos}
                area={areas[0] ?? {}}
                aulaTaller={esAulaTaller}
              />
            ) : esModularCEA ? (
              <PreviaModularCEA datos={datos} area={areas[0] ?? {}} formatoId={formatoId} />
            ) : (
              <>
                <h2 className="text-center font-bold text-sm mb-1">
                  {encabezadoDeNivel(datos.nivel, datos.grado)}
                </h2>
                <h3 className="text-center font-bold text-sm mb-4">
                  PLAN DE DESARROLLO CURRICULAR N° {datos.num_pdc || 1}
                </h3>

                <p className="font-bold mb-2">1. Datos referenciales</p>
                <table className="w-full border-collapse mb-4 text-[11px]">
                  <tbody>
                    {filaDatos(
                      'Distrito',
                      datos.distrito,
                      'Unidad Educativa',
                      datos.unidad_educativa,
                    )}
                    {/* Director/a debajo de Unidad Educativa, en TODOS los niveles:
                    Secundaria no lo llevaba y la rejilla quedaba coja. */}
                    {filaDatos('Maestra/o', datos.maestro, 'Director/a', datos.director)}
                    {filaDatos(
                      datos.esGlobalizado ? 'Nivel' : 'Área',
                      datos.esGlobalizado
                        ? 'Inicial en Familia Comunitaria'
                        : areas.length === 1
                          ? areas[0]?.area || ''
                          : `${areas.length} áreas`,
                      'Grado y paralelo',
                      datos.grado,
                    )}
                    {filaDatos(
                      'Trimestre',
                      datos.trimestre ? `${datos.trimestre}° Trimestre` : '',
                      'Carga horaria',
                      // La carga REAL del área, la misma con la que se llenó la
                      // columna de períodos. Antes aquí salía el valor global del
                      // formulario y el documento se contradecía solo.
                      datos.carga_horaria_texto || datos.periodos_semana
                        ? `${datos.carga_horaria_texto || datos.periodos_semana} períodos/semana`
                        : '',
                    )}
                    <tr>
                      <td className="border border-[#cbd5e1] bg-blue-100 px-2 py-1.5 font-semibold">
                        Período
                      </td>
                      <td
                        className="border border-[#cbd5e1] px-2 py-1.5"
                        colSpan={datos.esGlobalizado ? 1 : 3}
                      >
                        Del: {datos.fecha_inicio || '___________'} &nbsp;&nbsp; Al:{' '}
                        {datos.fecha_fin || '___________'}
                      </td>
                      {datos.esGlobalizado && (
                        <>
                          <td className="border border-[#cbd5e1] bg-blue-100 px-2 py-1.5 font-semibold">
                            {String(datos.campos || '').includes(' / ') ? 'Campos' : 'Campo'}
                          </td>
                          <td className="border border-[#cbd5e1] px-2 py-1.5">
                            {datos.campos || ''}
                          </td>
                        </>
                      )}
                    </tr>
                  </tbody>
                </table>

                <p className="font-bold mb-1">2. Desarrollo</p>

                {/* Sólo si el maestro tiene el objetivo del POA de su colegio
                    (lib/poa/poa.js): sin él, el PDC sale igual que siempre. */}
                {datos.objetivoPOA?.trim() && (
                  <>
                    <p className="font-semibold mb-1">
                      Objetivo general del POA de la unidad educativa
                    </p>
                    <p className="mb-3 text-justify whitespace-pre-line">{datos.objetivoPOA}</p>
                  </>
                )}

                {datos.esGlobalizado ? (
                  <>
                    <p className="font-semibold mb-1">Objetivo holístico de nivel</p>
                    <p className="mb-3 text-justify whitespace-pre-line">{objetivoHolistico}</p>
                    {datos.objetivoPeriodo?.trim() && (
                      <>
                        <p className="font-semibold mb-1">Objetivo del periodo</p>
                        <p className="mb-3 text-justify whitespace-pre-line">
                          {datos.objetivoPeriodo}
                        </p>
                      </>
                    )}
                  </>
                ) : (
                  [hol.deNivel, hol.delAreaUnico].filter(Boolean).map((h) => (
                    <div key={h.rotulo}>
                      <p className="font-semibold mb-1">{h.rotulo}</p>
                      <p className="mb-3 text-justify whitespace-pre-line">{h.texto}</p>
                    </div>
                  ))
                )}

                {datos.esGlobalizado ? (
                  <TablaGlobalizado
                    semanas={datos.semanasGlobalizado ?? []}
                    campos={datos.camposGlobalizado ?? ''}
                    general={adaptGeneral}
                  />
                ) : (
                  areas.map((a, idx) => (
                    <div key={idx} id={`previa-area-${idx}`} className="mb-5 scroll-mt-2">
                      {areas.length > 1 && (
                        <p className="font-bold mb-2 text-blue-900">
                          Área de saberes y conocimientos: {a.area || `Área ${idx + 1}`}
                        </p>
                      )}
                      {hol.delArea(a) && (
                        <>
                          <p className="font-semibold mb-1">{hol.delArea(a).rotulo}</p>
                          <p className="mb-3 text-justify whitespace-pre-line">
                            {hol.delArea(a).texto}
                          </p>
                        </>
                      )}
                      <TablaPrincipal
                        area={a}
                        formatoId={formatoId}
                        general={adaptGeneral}
                        incluirAdaptacion={idx === idxNotaAdapt}
                      />
                    </div>
                  ))
                )}

                {datos.fortalecimiento?.length ? (
                  <PreviaFortalecimiento lista={datos.fortalecimiento} />
                ) : null}

                {/* Como en el Word: sin estudiantes, la tabla no se imprime. */}
                {adaptSignificativas.length > 0 && (
                  <>
                    <p className="font-bold text-center bg-blue-900 text-white py-1.5 rounded-t-md text-[11px]">
                      ADAPTACIONES CURRICULARES SIGNIFICATIVAS
                    </p>
                    <table className="w-full border-collapse text-[10px]">
                      <thead>
                        <tr>
                          <th className="border border-[#cbd5e1] bg-blue-100 px-1.5 py-1 w-[22%]">
                            CONTENIDO
                          </th>
                          <th className="border border-[#cbd5e1] bg-blue-100 px-1.5 py-1 w-[24%]">
                            Discapacidad/TEA/talento/otros
                          </th>
                          <th className="border border-[#cbd5e1] bg-blue-100 px-1.5 py-1">
                            Adaptación
                          </th>
                          <th className="border border-[#cbd5e1] bg-blue-100 px-1.5 py-1 w-[22%]">
                            Criterio de evaluación
                          </th>
                        </tr>
                      </thead>
                      <tbody>
                        {adaptSignificativas.map((e, i) => (
                          <tr key={i} className="align-top">
                            <td className="border border-[#cbd5e1] px-1.5 py-2 whitespace-pre-line">
                              {e.contenido}
                            </td>
                            <td className="border border-[#cbd5e1] px-1.5 py-2 whitespace-pre-line">
                              <span className="font-semibold">{etiquetaFila(e, i)}:</span>{' '}
                              {tipoNEE(e)}
                            </td>
                            <td className="border border-[#cbd5e1] px-1.5 py-2 whitespace-pre-line">
                              {e.adaptacion}
                            </td>
                            <td className="border border-[#cbd5e1] px-1.5 py-2 whitespace-pre-line">
                              {e.criterio}
                            </td>
                          </tr>
                        ))}
                      </tbody>
                    </table>
                  </>
                )}
              </>
            )}
          </div>
        </div>
      </div>
    </Modal>
  )
}

const NOMBRE_ESTACION = {
  N: 'No logrado · apoyo intensivo',
  P: 'En proceso · consolidación',
  L: 'Logrado · profundización',
}

/** Igual que `tablasFortalecimiento` del .docx: una tabla por objetivo. */
function PreviaFortalecimiento({ lista }) {
  return (
    <div className="mb-4">
      <p className="text-[12px] font-bold">ACTIVIDADES DE FORTALECIMIENTO</p>
      <p className="mb-2 text-[10px]">
        {NORMA.rm}, Art. 50, y Estrategia Nacional de Fortalecimiento de Logro de Aprendizajes
        2026. El curso trabaja por estaciones según el diagnóstico.
      </p>
      {lista.map((f) => {
        const claves = Object.keys(f.estaciones ?? {})
        const rotulo =
          f.clave === 'ini'
            ? `${f.dominio} · ${f.grado === 1 ? 'Primer' : 'Segundo'} año`
            : `${f.materia} ${f.grado}.° · ${f.dominio}`
        return (
          <table key={f.id} className="mb-3 w-full border-collapse text-[10px]">
            <tbody>
              <tr>
                <td
                  colSpan={claves.length}
                  className="border border-[#cbd5e1] bg-blue-900 px-1.5 py-1 font-bold uppercase text-white"
                >
                  {rotulo}
                </td>
              </tr>
              <tr>
                <td colSpan={claves.length} className="border border-[#cbd5e1] px-1.5 py-1">
                  <p>
                    <span className="font-semibold">Objetivo de fortalecimiento:</span> {f.objetivo}
                  </p>
                  <p>
                    <span className="font-semibold">Propósito:</span> {f.proposito}
                  </p>
                  {f.fuente ? (
                    <p className="text-[9px]">
                      <span className="font-semibold">Fuente:</span> {f.fuente}
                    </p>
                  ) : null}
                </td>
              </tr>
              <tr>
                {claves.map((k) => (
                  <th key={k} className="border border-[#cbd5e1] bg-blue-100 px-1.5 py-1">
                    {NOMBRE_ESTACION[k] ?? k}
                  </th>
                ))}
              </tr>
              <tr className="align-top">
                {claves.map((k) => (
                  <td key={k} className="border border-[#cbd5e1] px-1.5 py-2">
                    <p className="font-semibold">{f.estaciones[k]?.titulo}</p>
                    <p>{f.estaciones[k]?.actividad}</p>
                  </td>
                ))}
              </tr>
              <tr>
                <td colSpan={claves.length} className="border border-[#cbd5e1] px-1.5 py-1">
                  <span className="font-semibold">Verificación al cierre:</span> {f.verificacion}
                </td>
              </tr>
            </tbody>
          </table>
        )
      })}
    </div>
  )
}

/**
 * Contenido de una celda: una lista con viñetas cuando trae varios elementos,
 * un párrafo cuando trae uno solo. Usa `lineasConVineta`, la misma función que
 * el generador del .docx, para que la previa no separe distinto que el papel.
 */
function Celda({ texto }) {
  const lineas = lineasConVineta(texto)
  if (lineas.length === 0) return null
  if (lineas.length === 1) return <p className="whitespace-pre-line">{lineas[0]}</p>
  return (
    <>
      {lineas.map((l, i) => (
        <p key={i} className="mb-1 last:mb-0 whitespace-pre-line">
          {l}
        </p>
      ))}
    </>
  )
}

// Se exporta para que la ampliación del selector de formato (EjemploFormato)
// dibuje la MISMA tabla que el documento, y no una imitación que se desfase.
export function TablaPrincipal({
  area,
  formatoId,
  general,
  incluirAdaptacion = true,
  legible = false,
}) {
  const sem = area.semanas ?? []
  const criterios = area.criterios ?? { ser: [], saber: [], hacer: [] }
  const objetivo = area.objetivoAprendizaje || ''
  const conPerfiles = formatoId === 'perfiles'
  const esModular = formatoId === 'modulos'
  // Columnas y anchos salen de FORMATOS_PDC, la MISMA fuente que usa
  // docxGenerator: asi la previa no puede quedarse con las columnas de un
  // formato mientras el documento sale con las de otro.
  const columnas = (FORMATOS_PDC[formatoId] ?? FORMATOS_PDC.periodos).columnas
  const totalAncho = columnas.reduce((acc, c) => acc + c.ancho, 0)

  const renderCriterios = () => {
    const bloque = (titulo, items) =>
      items?.length ? (
        <div key={titulo} className="mb-1.5">
          <p className="font-semibold">{titulo}:</p>
          {items.map((c, i) => (
            <p key={i} className="pl-2">
              {i + 1}. {c}
            </p>
          ))}
        </div>
      ) : null
    return (
      <>
        {bloque('SER', criterios.ser)}
        {bloque('SABER', criterios.saber)}
        {bloque('HACER', criterios.hacer)}
        {/* La verificación de la Estrategia Nacional: aparte y sin número,
            como en el Word (no es un criterio con puntaje). */}
        {criterios.verificacion?.length ? (
          <div className="mb-1.5 rounded bg-primary/5 p-1">
            <p className="font-semibold">{TITULO_VERIFICACION}:</p>
            {criterios.verificacion.map((c, i) => (
              <p key={i} className="pl-2">
                {c}
              </p>
            ))}
            {/* Secundaria: la actividad completa va al final del Word. */}
            {area.materialEstrategia?.length ? (
              <p className="pl-2 italic">
                Al final del Word van las páginas del documento del Ministerio con la actividad
                completa: {area.materialEstrategia.map((m) => `«${m.titulo}»`).join(', ')}.
              </p>
            ) : null}
          </div>
        ) : null}
      </>
    )
  }

  // CEA no entrega un PDC sino una planificación modular: otra tabla entera, con
  // los cuatro momentos en filas y la evaluación por dimensiones al lado.
  if (esModular) {
    return (
      <TablaModular area={area} columnas={columnas} totalAncho={totalAncho} legible={legible} />
    )
  }

  return (
    <table
      className={`w-full border-collapse table-fixed ${legible ? 'text-[13px]' : 'text-[10px]'}`}
    >
      <thead>
        <tr>
          {columnas.map((c) => (
            <th
              key={c.etiqueta}
              style={{ width: `${(c.ancho / totalAncho) * 100}%` }}
              className="border border-[#cbd5e1] bg-blue-900 text-white px-1.5 py-1"
            >
              {c.etiqueta}
            </th>
          ))}
        </tr>
      </thead>
      <tbody>
        {[0, 1, 2, 3].map((i) => {
          const s = sem[i] || { contenido: '', momentos: '', recursos: '', periodos: '' }
          return (
            <tr key={i} className="align-top">
              {i === 0 && (
                <td className="border border-[#cbd5e1] px-1.5 py-1.5 text-justify" rowSpan={4}>
                  <Celda texto={objetivo} />
                </td>
              )}
              <td className="border border-[#cbd5e1] px-1.5 py-1.5 whitespace-pre-line">
                <p className="font-bold italic">Semana {i + 1}</p>
                <Celda texto={s.contenido} />
              </td>
              <td className="border border-[#cbd5e1] px-1.5 py-1.5">
                <Celda texto={s.momentos} />
              </td>
              <td className="border border-[#cbd5e1] px-1.5 py-1.5">
                <Celda texto={s.recursos} />
              </td>
              {/* Quinta columna: los periodos de cada semana (A) o el perfil
                  de salida del ano (B), que se fusiona en las 4 semanas porque
                  es del ano y no de la semana, igual que hace el .docx. */}
              {conPerfiles ? (
                i === 0 && (
                  <td
                    className="border border-[#cbd5e1] px-1.5 py-1.5 whitespace-pre-line"
                    rowSpan={4}
                  >
                    <Celda texto={area.perfilSalida || ''} />
                  </td>
                )
              ) : (
                <td className="border border-[#cbd5e1] px-1.5 py-1.5 text-center align-middle">
                  {s.periodos}
                </td>
              )}
              {i === 0 && (
                <td className="border border-[#cbd5e1] px-1.5 py-1.5" rowSpan={4}>
                  {renderCriterios()}
                </td>
              )}
            </tr>
          )
        })}
        {incluirAdaptacion && (
          <tr>
            <td
              className="border border-[#cbd5e1] bg-[#f1f5f9] px-1.5 py-1.5 font-semibold"
              colSpan={6}
            >
              Adaptaciones curriculares:{' '}
              <span className="font-normal italic">
                (Estudiantes con dificultades en el aprendizaje generales y específicos, ritmos
                distintos y otros)
              </span>
              {general && (
                <span className="block font-normal not-italic mt-1 whitespace-pre-line">
                  {general}
                </span>
              )}
            </td>
          </tr>
        )}
      </tbody>
    </table>
  )
}

/**
 * Las dos planificaciones que usan hoy los CEA, tomadas de documentos reales de
 * la gestión 2025: la MODULAR planifica el módulo del semestre y la de
 * AULA/TALLER cómo se desarrolla en clase. Comparten encabezado.
 *
 * Donde los ejemplos de 2025 ponen «TÍTULO DEL PSP» va el objetivo del POA: en
 * 2026 el PSP ya no se maneja.
 */
function PreviaPlanificacionCEA({ datos, area, aulaTaller }) {
  const dato = (etiqueta, valor) => (
    <li className="flex gap-2">
      <span className="font-semibold">{etiqueta}</span>
      <span>{valor || ''}</span>
    </li>
  )
  // UNA FILA POR UNIDAD TEMÁTICA, con su metodología, sus recursos y su
  // evaluación: en el documento del centro cada unidad tiene su renglón, no van
  // las nueve juntas en una celda.
  const unidades = unidadesDelPlan(area)
  const n = unidades.length || 1
  const TECNICAS = [
    'Exploración de conocimientos previos',
    'Aprendizaje basado en problemas',
    'Aprendizaje basado en el pensamiento',
    'Trabajo comunitario productivo',
  ]
  const MOMENTOS = ['Práctica', 'Teoría', 'Valoración', 'Producción']

  const th = 'border border-[#cbd5e1] bg-blue-900 text-white px-1.5 py-1 text-center'
  const td = 'border border-[#cbd5e1] px-1.5 py-1.5 align-top'

  return (
    <>
      <h2 className="mb-3 text-center font-bold text-sm underline">
        {aulaTaller ? 'PLANIFICACIÓN AULA/TALLER' : 'PLANIFICACIÓN MODULAR'}
      </h2>

      <p className="font-bold">Datos Referenciales:</p>
      <ul className="mb-3 ml-3 list-disc pl-3 text-[11px]">
        {dato('Dirección Distrital de Educación:', datos.distrito)}
        {dato('C.E.A.:', datos.unidad_educativa)}
        {dato('Director/a:', datos.director)}
        {dato('Docente:', datos.maestro)}
        {dato('Nivel:', datos.grado)}
        {dato('Semestre y Gestión:', datos.semestreTexto)}
        {dato('Módulo:', datos.moduloTexto)}
        {aulaTaller && dato('Duración:', datos.tiempoModulo)}
      </ul>

      <table className="w-full border-collapse text-[11px]">
        <tbody>
          <tr>
            <td
              className="border border-[#cbd5e1] bg-blue-100 px-2 py-1.5 text-center font-bold"
              colSpan={2}
            >
              OBJETIVO DEL POA DEL CENTRO
              <p className="font-normal whitespace-pre-line">{datos.objetivoPOA || ''}</p>
            </td>
          </tr>
          <tr>
            <th className={th}>Objetivo Holístico</th>
            <th className={th}>Tema Generador</th>
          </tr>
          <tr className="align-top">
            <td className="border border-[#cbd5e1] px-2 py-1.5 w-1/2 text-justify">
              {area.objetivoHolistico || datos.objetivoHolistico || ''}
            </td>
            <td className="border border-[#cbd5e1] px-2 py-1.5 w-1/2">
              <Celda texto={datos.temaGenerador || ''} />
            </td>
          </tr>
        </tbody>
      </table>

      <table className="mt-3 w-full border-collapse table-fixed text-[10px]">
        <thead>
          {aulaTaller ? (
            <tr>
              <th className={th}>CONTENIDOS</th>
              <th className={th}>MOMENTOS METODOLÓGICOS</th>
              <th className={th}>TÉCNICAS</th>
              <th className={th}>PROCEDIMIENTO</th>
              <th className={th}>RECURSOS MATERIALES</th>
              <th className={th}>CRITERIOS DE EVALUACIÓN</th>
            </tr>
          ) : (
            <tr>
              <th className={th}>CONTENIDOS</th>
              <th className={th}>TEMAS GENERADORES</th>
              <th className={th}>ACTIVIDADES ARTICULADAS AL POA</th>
              <th className={th}>PRODUCTO</th>
              <th className={th}>TIEMPO</th>
            </tr>
          )}
        </thead>
        <tbody>
          {unidades.map((u, i) =>
            aulaTaller ? (
              <tr key={i} className="align-top">
                <td className={td}>{u.titulo}</td>
                <td className={td}>
                  {MOMENTOS.map((m) => (
                    <p key={m} className="font-semibold">
                      • {m}
                    </p>
                  ))}
                </td>
                <td className={td}>
                  {TECNICAS.map((t) => (
                    <p key={t}>• {t}</p>
                  ))}
                </td>
                <td className={td}>
                  <Celda
                    texto={[
                      u.momentos.practica,
                      u.momentos.teoria,
                      u.momentos.valoracion,
                      u.momentos.produccion,
                    ].join(String.fromCharCode(10))}
                  />
                </td>
                <td className={td}>
                  <Celda texto={u.recursos} />
                </td>
                <td className={td}>
                  <Celda texto={u.criterios} />
                </td>
              </tr>
            ) : (
              <tr key={i} className="align-top">
                <td className={td}>{u.titulo}</td>
                {i === 0 && (
                  <>
                    <td className={td} rowSpan={n}>
                      <Celda texto={datos.temaGenerador || ''} />
                    </td>
                    <td className={td} rowSpan={n}>
                      <Celda texto={datos.actividadesPSP || ''} />
                    </td>
                  </>
                )}
                <td className={td}>
                  <Celda texto={u.momentos.produccion} />
                </td>
                {i === 0 && (
                  <td className={td + ' text-center'} rowSpan={n}>
                    {datos.tiempoModulo || ''}
                  </td>
                )}
              </tr>
            ),
          )}
        </tbody>
      </table>

      <div className="mt-8 flex justify-around text-center text-[11px]">
        <div>
          <p>………………………………</p>
          <p className="font-semibold">Firma Facilitador/a</p>
        </div>
        <div>
          <p>………………………………</p>
          <p className="font-semibold">VoBo. Director/a</p>
        </div>
      </div>
    </>
  )
}

/**
 * El documento de CEA en la vista previa: el mismo que sale en Word.
 *
 * Se dibuja aparte porque casi nada coincide con el PDC —otros datos
 * referenciales, Objetivo General del POA, sin adaptaciones curriculares y con
 * firmas al pie—, y la previa tiene que enseñar lo que se va a imprimir.
 */
function PreviaModularCEA({ datos, area, formatoId }) {
  const fila = (et1, v1, et2, v2) => (
    <tr>
      <td className="border border-[#cbd5e1] bg-blue-100 px-2 py-1.5 font-semibold w-[22%]">
        {et1}
      </td>
      <td className="border border-[#cbd5e1] px-2 py-1.5 w-[28%]">{v1 || ''}</td>
      <td className="border border-[#cbd5e1] bg-blue-100 px-2 py-1.5 font-semibold w-[22%]">
        {et2}
      </td>
      <td className="border border-[#cbd5e1] px-2 py-1.5 w-[28%]">{v2 || ''}</td>
    </tr>
  )
  return (
    <>
      <h2 className="text-center font-bold text-sm">
        {datos.unidad_educativa || 'Centro de Educación Alternativa'}
      </h2>
      <h3 className="text-center font-bold text-sm">PLANIFICACIÓN MODULAR</h3>
      <p className="mb-4 text-center font-bold text-[11px]">{formacionCEA(datos.grado)}</p>

      <p className="font-bold mb-2">DATOS REFERENCIALES</p>
      <table className="w-full border-collapse mb-4 text-[11px]">
        <tbody>
          {fila(
            'Dirección Distrital de Educación',
            datos.distrito,
            'C.E.A.',
            datos.unidad_educativa,
          )}
          {fila('Director/a', datos.director, 'Facilitador/a', datos.maestro)}
          {fila(
            AREAS_CEA_HUMANISTICA.includes(area.area || datos.area) ? 'Área' : 'Carrera',
            area.area || datos.area,
            'Nivel',
            datos.grado,
          )}
          {fila('Semestre y Gestión', datos.semestreTexto, 'Módulo', datos.moduloTexto)}
        </tbody>
      </table>

      {/* El POA y el holístico van en una fila de dos celdas, como en la
          planificación real. La del POA se dibuja SIEMPRE aunque esté vacía: es
          el espacio donde el facilitador escribe el objetivo de su centro. */}
      <table className="w-full border-collapse mb-4 text-[11px]">
        <tbody>
          <tr className="align-top">
            <td className="border border-[#cbd5e1] px-2 py-2 w-1/2">
              <p className="font-semibold">Objetivo General POA:</p>
              <p className="text-justify whitespace-pre-line">{datos.objetivoPOA || ''}</p>
            </td>
            <td className="border border-[#cbd5e1] px-2 py-2 w-1/2">
              <p className="font-semibold">Objetivo Holístico:</p>
              <p className="text-justify whitespace-pre-line">
                {area.objetivoHolistico?.trim() || datos.objetivoHolistico || ''}
              </p>
            </td>
          </tr>
        </tbody>
      </table>

      <TablaPrincipal area={area} formatoId={formatoId} general="" incluirAdaptacion={false} />

      <div className="mt-8 flex justify-around text-center text-[11px]">
        <div>
          <p>_____________________</p>
          <p>Facilitador/a</p>
        </div>
        <div>
          <p>_____________________</p>
          <p>Director/a</p>
        </div>
      </div>
    </>
  )
}

/**
 * La planificación modular de CEA: cuatro filas, una por momento, con su
 * dimensión de evaluación al lado. DECIDIR incluido, que en el PDC de Educación
 * Regular no lleva criterio pero en EPJA tiene sus propios 10 puntos.
 */
function TablaModular({ area, columnas, totalAncho, legible }) {
  // UNA FILA POR UNIDAD TEMÁTICA, como los otros formatos de CEA: antes la
  // unidad iba fusionada y los momentos ocupaban cuatro filas del módulo entero,
  // así que con varias unidades no se sabía cuál correspondía a cuál.
  const unidades = unidadesDelPlan(area)
  const n = unidades.length || 1
  const MOMENTOS = ['Práctica', 'Teoría', 'Valoración', 'Producción']
  const ancho = (i) => `${((columnas[i]?.ancho ?? 0) / totalAncho) * 100}%`
  const td = 'border border-[#cbd5e1] px-1.5 py-1.5 align-top'

  return (
    <table
      className={`w-full border-collapse table-fixed ${legible ? 'text-[13px]' : 'text-[10px]'}`}
    >
      <thead>
        <tr>
          {columnas.map((col, i) => (
            <th
              key={col.etiqueta}
              style={{ width: ancho(i) }}
              className="border border-[#cbd5e1] bg-blue-900 text-white px-1.5 py-1"
            >
              {col.etiqueta}
            </th>
          ))}
        </tr>
      </thead>
      <tbody>
        {unidades.map((u, i) => {
          const m = u.momentos
          const textos = [m.practica, m.teoria, m.valoracion, m.produccion]
          return (
            <tr key={i} className="align-top">
              <td className={td + ' font-semibold'}>{u.titulo}</td>
              <td className={td}>
                <Celda texto={u.contenidosMinimos || ''} />
              </td>
              <td className={td}>
                {MOMENTOS.map((etiqueta, k) => (
                  <p key={etiqueta} className="mb-1">
                    <span className="font-semibold">{etiqueta}:</span> {textos[k]}
                  </p>
                ))}
              </td>
              <td className={td}>
                <Celda texto={u.recursos} />
              </td>
              {i === 0 && (
                <td className={td + ' text-center'} rowSpan={n}>
                  {area.tiempoModulo || ''}
                </td>
              )}
              <td className={td}>
                <Celda texto={u.criterios} />
              </td>
            </tr>
          )
        })}
      </tbody>
    </table>
  )
}

// Tabla de desarrollo GLOBALIZADO (Inicial): una fila por semana con su rótulo
// (campo o componente), la primera columna agrupa los campos con rowSpan, y los
// criterios son cualitativos (sin puntajes).
function TablaGlobalizado({ semanas, campos = '', general }) {
  const n = semanas.length || 1
  const criteriosDe = (c) => {
    const bloque = (titulo, items) =>
      items?.length ? (
        <div key={titulo} className="mb-1.5">
          <p className="font-semibold">{titulo}:</p>
          {items.map((x, i) => (
            <p key={i} className="pl-2">
              {i + 1}. {x}
            </p>
          ))}
        </div>
      ) : null
    return (
      <>
        {bloque('SER', c?.ser)}
        {bloque('SABER', c?.saber)}
        {bloque('HACER', c?.hacer)}
      </>
    )
  }

  return (
    <table className="w-full border-collapse text-[10px] table-fixed mb-5">
      <thead>
        <tr>
          <th className="border border-[#cbd5e1] bg-blue-900 text-white px-1.5 py-1 w-[22%]">
            Campos y sus áreas de saberes y conocimientos
          </th>
          <th className="border border-[#cbd5e1] bg-blue-900 text-white px-1.5 py-1 w-[17%]">
            Perfiles de salida
          </th>
          <th className="border border-[#cbd5e1] bg-blue-900 text-white px-1.5 py-1 w-[32%]">
            Momentos del proceso formativo
          </th>
          <th className="border border-[#cbd5e1] bg-blue-900 text-white px-1.5 py-1 w-[14%]">
            Recursos
          </th>
          <th className="border border-[#cbd5e1] bg-blue-900 text-white px-1.5 py-1 w-[15%]">
            Criterios de evaluación
          </th>
        </tr>
      </thead>
      <tbody>
        {semanas.map((s, i) => (
          <tr key={i} className="align-top">
            {i === 0 && (
              <td className="border border-[#cbd5e1] px-1.5 py-1.5 whitespace-pre-line" rowSpan={n}>
                {campos}
              </td>
            )}
            <td className="border border-[#cbd5e1] px-1.5 py-1.5 whitespace-pre-line">
              {s.perfil}
            </td>
            <td className="border border-[#cbd5e1] px-1.5 py-1.5 whitespace-pre-line">
              <p className="font-bold">
                Semana {i + 1} · {s.rotulo}
              </p>
              {s.momentos}
            </td>
            <td className="border border-[#cbd5e1] px-1.5 py-1.5 whitespace-pre-line">
              {s.recursos}
            </td>
            <td className="border border-[#cbd5e1] px-1.5 py-1.5">{criteriosDe(s.criterios)}</td>
          </tr>
        ))}
        <tr>
          <td
            className="border border-[#cbd5e1] bg-[#f1f5f9] px-1.5 py-1.5 font-semibold"
            colSpan={5}
          >
            Adaptaciones curriculares:{' '}
            <span className="font-normal italic">
              (Estudiantes con dificultades en el aprendizaje generales y específicos, ritmos
              distintos y otros)
            </span>
            {general && (
              <span className="block font-normal not-italic mt-1 whitespace-pre-line">
                {general}
              </span>
            )}
          </td>
        </tr>
      </tbody>
    </table>
  )
}
