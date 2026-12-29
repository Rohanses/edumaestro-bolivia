import { useEffect, useMemo, useState } from 'react'
import { fetchContenidos } from '../lib/catalogoQueries.js'
import { buscarEnCatalogo, terminosDe } from '../lib/buscarTemas.js'
import { expandirModulos } from '../lib/contenidosModulares.js'
import { useCarga } from '../hooks/useCarga.js'
import Logo from './Logo.jsx'
import { EVENTO_FALTA_ARMAR, debePreguntarTemas } from '../lib/editorPlan.js'
import { dondeSeTrabajo, temasYaTrabajados } from '../lib/temasTrabajados.js'
import { nombreTrimestre } from '../lib/misPDC.js'
import {
  MAX_TEMAS,
  temasDeArea,
  alternarTema,
  mapaTemasDelPlan,
  areasSinTemas,
  ventanaDelPdc,
  topeSugerido,
} from '../lib/temasSugeridos.js'
import { useToast } from './ui/Toast.jsx'
import Modal from './ui/Modal.jsx'
import Icono from './ui/Icono.jsx'
import CuantosTemas from './CuantosTemas.jsx'
import { track } from '../lib/analytics.js'
import { esCeaTecnica, modulosDeEtapa } from '../lib/ceaSemestral.js'
import { esCeaHumanistica, moduloHumanistica, temasDelModulo } from '../lib/ceaHumanistica.js'
import CampoBusqueda from './ui/CampoBusqueda.jsx'
import Resaltado from './ui/Resaltado.jsx'

/** Lleva la pantalla hasta el botón de armar el plan (o la pregunta de temas). */
function llevarAlBoton() {
  setTimeout(() => {
    document.getElementById('senal-armar')?.scrollIntoView({ behavior: 'smooth', block: 'center' })
  }, 120)
}

/**
 * La manito que señala el botón que falta pulsar. Rebota sólo si el sistema no
 * pide reducir el movimiento; el texto dice lo mismo para quien no la vea.
 */
function Senal({ texto, fuerte = false }) {
  return (
    <p
      role="status"
      className={`mt-2 flex flex-col items-center gap-0.5 font-semibold ${
        fuerte ? 'text-base text-amber-700' : 'text-sm text-primary'
      }`}
    >
      <span aria-hidden="true" className="text-3xl leading-none motion-safe:animate-bounce">
        👆
      </span>
      {texto}
    </p>
  )
}

/**
 * Las materias del PDC, una por fila, con su botón para elegir temas.
 *
 * Reemplaza a las pestañas (`TabsAreas`) en el editor por niveles: los nombres
 * salían recortados a 160px dentro de una tira con scroll horizontal y los
 * temas —lo único que el maestro decide en esta página— vivían en otra tarjeta
 * más abajo. No veía sus materias ni entendía dónde se elegían los temas.
 *
 * Por qué la lista de temas está en una ventana y no desplegada en la fila: el
 * catálogo puede traer diez temas con descripción, así que una fila desplegable
 * empuja al resto de materias fuera de la pantalla — el problema que veníamos a
 * resolver. La fila mide siempre lo mismo; la ventana crece por dentro.
 *
 * Los temas se SEÑALAN, no se marcan. La ventana abría antes con los cuatro
 * sugeridos ya seleccionados y, como el tope son cuatro, el resto del catálogo
 * salía deshabilitado: para elegir otra cosa había que desmarcar uno a uno, y
 * lo que se olvidaba desmarcar viajaba al PDC sin que nadie lo quisiera. Ahora
 * la sugerencia se ve (borde punteado y etiqueta) y se acepta con un botón,
 * así que elegir libremente es un clic por tema y no hay nada que deshacer.
 *
 * La fila de la materia sí sigue mostrando la sugerencia como texto: es lo que
 * se usará si el maestro no entra a elegir (ver `temasDeArea`).
 *
 * Props:
 *  - areas: pdc.areas — [{ area, temas, temasElegidos, semanas }]
 *  - activa / onCambiar(i): qué materia se está editando abajo (la controla el padre)
 *  - onTemas(i, temas, extra): guarda los temas; `extra` lleva `temasElegidos`
 *  - onGenerarTodo(mapaTemas): arma el plan de todas las materias
 *  - onRehacerArea(i, temas): rearma solo esa materia (ya generada)
 *  - onAgregar() / onEliminar(i): gestión de materias, si el nivel lo permite
 *  - datos: { nivel, grado, trimestre }
 *  - generando: hay una generación en curso
 *  - preguntarTemas: antes de armar, pregunta si usar los temas sugeridos o
 *    elegirlos (ver `debePreguntarTemas`). Lo pide el editor regular.
 */
export default function PanelMaterias({
  areas = [],
  activa = 0,
  onCambiar,
  onTemas,
  onGenerarTodo,
  onRehacerArea,
  onAgregar,
  onEliminar,
  nombreSingular = 'Área',
  datos,
  generando = false,
  preguntarTemas = false,
  pdcsDelMaestro = [],
  pdcGuardadoId = null,
  // Cuántos temas se SUGIEREN por PDC (lib/temasPorPdc.js); a mano, hasta 4.
  cuantos = MAX_TEMAS,
  onCuantos = null,
  // PDC con preguntas (lib/terminarPDC.js): «Estos temas te tocan» con un botón
  // grande, «Atrás» y nada más. `{ onAtras, onSeguir }`.
  guiado = null,
}) {
  const { confirmar } = useToast()
  const [temasAbiertos, setTemasAbiertos] = useState(null) // índice del área en la ventana
  // Trimestres ADEMÁS del propio del PDC. Vacío por defecto: traer contenido de
  // otro trimestre es siempre un acto deliberado del maestro, nunca algo que
  // pase solo. Vive aquí y no en el modal para no perderse al cerrarlo.
  const [trimestresExtra, setTrimestresExtra] = useState([])
  const plural = nombreSingular === 'Campo' ? 'campos' : 'áreas'
  // Cuántas veces la página pidió señalar el botón de armar (quiso guardar o
  // descargar sin plan). Cambia la `key` de la señal para repetir la animación.
  const [llamados, setLlamados] = useState(0)
  useEffect(() => {
    const alFaltarArmar = () => {
      setLlamados((n) => n + 1)
      llevarAlBoton()
    }
    window.addEventListener(EVENTO_FALTA_ARMAR, alFaltarArmar)
    return () => window.removeEventListener(EVENTO_FALTA_ARMAR, alFaltarArmar)
  }, [])

  // CEA técnico (06-10-2026): `trimestre` es el semestre de la gestión y
  // `num_pdc` el módulo. Se traen los módulos de todo el año de la etapa y se
  // abre sólo el elegido; sus temas son los del PDC de ese mes.
  const ceaTecnica = esCeaTecnica(datos)
  // La humanística también (06-10-2026), con los módulos de los Planes y
  // Programas: el catálogo reparte sus temas en «trimestres» que no son los
  // módulos, así que se trae todo y manda el módulo (lib/ceaHumanistica.js).
  const ceaHumanistica = esCeaHumanistica(datos)
  const ceaPorModulo = ceaTecnica || ceaHumanistica
  const trimestres = ceaPorModulo ? [1, 2, 3] : [Number(datos.trimestre), ...trimestresExtra]
  // La ventana de temas no se corre por el N°: en CEA ya es el módulo.
  const numVentana = ceaPorModulo ? 1 : datos.num_pdc

  // Los contenidos de TODAS las materias en una sola carga: así cada fila ya
  // muestra sus temas y la ventana abre sin esperar a nada.
  const clave = areas.length
    ? `panel:${datos.nivel}:${datos.grado}:${trimestres.join('-')}:${areas.map((a) => a.area).join('|')}`
    : null
  const { data, loading, error } = useCarga(clave, async () => {
    const pares = await Promise.all(
      areas.map(async (a) => [
        a.area,
        await fetchContenidos({
          nivel: datos.nivel,
          area: a.area,
          grado: datos.grado,
          trimestre: trimestres,
        }),
      ]),
    )
    return Object.fromEntries(pares)
  })
  // En BTH y CEA la unidad del catálogo es el módulo, y un trimestre trae uno o
  // dos: la ventana de temas se veía casi vacía. Los temas que el módulo lleva
  // dentro se abren aquí, para que se puedan elegir como en cualquier área.
  const catalogo = useMemo(() => {
    const crudo = data ?? {}
    return Object.fromEntries(
      Object.entries(crudo).map(([area, lista]) => {
        if (ceaHumanistica) {
          const modulo = moduloHumanistica(area, datos.grado, datos.num_pdc)
          return [area, temasDelModulo(modulo, { area, etapa: datos.grado, catalogo: lista })]
        }
        if (!ceaTecnica) return [area, expandirModulos(lista, datos.nivel)]
        const modulo = modulosDeEtapa(lista)[Number(datos.num_pdc) - 1]
        return [area, modulo ? expandirModulos([modulo.contenido], datos.nivel) : []]
      }),
    )
  }, [data, datos.nivel, datos.grado, datos.num_pdc, ceaTecnica, ceaHumanistica])

  const tienePlan = (a) => !!a?.semanas?.some((s) => s.secuencia)
  const algunPlan = areas.some(tienePlan)

  // Los temas que el maestro ya trabajó en sus otros PDC de este grado, por área:
  // no se proponen y en la ventana salen bloqueados (ver temasTrabajados.js).
  const usadosPorArea = useMemo(
    () =>
      Object.fromEntries(
        areas.map((a) => [
          a.area,
          temasYaTrabajados(pdcsDelMaestro, {
            nivel: datos.nivel,
            area: a.area,
            grado: datos.grado,
            paralelo: datos.paralelo,
            trimestre: datos.trimestre,
            numPdc: datos.num_pdc,
            excluirId: pdcGuardadoId,
          }),
        ]),
      ),
    [
      areas,
      pdcsDelMaestro,
      datos.nivel,
      datos.grado,
      datos.paralelo,
      datos.trimestre,
      datos.num_pdc,
      pdcGuardadoId,
    ],
  )

  const sinTemas = data ? areasSinTemas(areas, catalogo, numVentana, usadosPorArea, cuantos) : []

  const quitar = async (e, a, i) => {
    e.stopPropagation()
    const ok = await confirmar({
      titulo: `Quitar ${nombreSingular.toLowerCase()}`,
      mensaje: `¿Quitar "${a.area}" del PDC? Se perderán sus contenidos.`,
      textoConfirmar: 'Quitar',
      peligro: true,
    })
    if (ok) onEliminar(i)
  }

  const armar = (opciones) =>
    onGenerarTodo(mapaTemasDelPlan(areas, catalogo, cuantos, numVentana, usadosPorArea), opciones)
  const preguntar = preguntarTemas && !generando && debePreguntarTemas(areas)
  // Empieza por la primera materia a la que todavía no le eligió temas.
  const elegirMisTemas = () => {
    const i = areas.findIndex((a) => !a.temasElegidos)
    abrirTemas(i < 0 ? 0 : i)
  }

  // Al cerrar la ventana de temas sin plan armado, lo que sigue es el botón de
  // armar: se lleva la pantalla hasta él (en el celular queda fuera de la vista).
  const cerrarTemas = () => {
    setTemasAbiertos(null)
    if (!algunPlan) llevarAlBoton()
  }

  const abrirTemas = (i) => {
    onCambiar(i)
    setTemasAbiertos(i)
    // Para saber si quien se va sin armar el plan se quedó eligiendo temas.
    track('temas_abiertos', { nivel: datos.nivel, area: areas[i]?.area })
  }

  if (areas.length === 0) return null

  const areaAbierta = temasAbiertos != null ? areas[temasAbiertos] : null

  const modal = (
    <ModalTemas
      key={areaAbierta?.area ?? 'ninguna'}
      area={areaAbierta}
      indice={temasAbiertos}
      numPdc={numVentana}
      contenidos={areaAbierta ? (catalogo[areaAbierta.area] ?? []) : []}
      onTemas={onTemas}
      onRehacer={onRehacerArea}
      generando={generando}
      onClose={guiado ? () => setTemasAbiertos(null) : cerrarTemas}
      trimestrePdc={datos.trimestre}
      datos={datos}
      trimestresExtra={trimestresExtra}
      onTrimestresExtra={setTrimestresExtra}
      cargandoExtra={loading}
      usados={areaAbierta ? usadosPorArea[areaAbierta.area] : null}
      cuantos={cuantos}
    />
  )

  if (guiado) {
    // Con preguntas: «Sí, estos» arma el plan de una vez; «Cambiar» abre la misma
    // ventana de temas de siempre. Si el plan ya está armado (volvió con «Atrás»),
    // el botón sólo sigue: armarlo otra vez pisaría las semanas sin cambiar nada.
    const yaArmado = algunPlan && !guiado.temasCambiados
    const todasSinTemas = !loading && data && sinTemas.length === areas.length
    return (
      <div id="sec-temas" className="space-y-3">
        {error && (
          <p className="rounded-xl border border-amber-300 bg-amber-50 p-3 text-sm text-amber-900">
            No pudimos cargar los temas del catálogo. Revisa tu conexión e inténtalo de nuevo.
          </p>
        )}
        {areas.map((a, i) => {
          const contenidos = catalogo[a.area] ?? []
          const { temas } = temasDeArea(a, contenidos, cuantos, numVentana, usadosPorArea[a.area])
          return (
            <div key={`${a.area}-${i}`} className="rounded-2xl border border-border bg-card p-4">
              <div className="flex items-start justify-between gap-3">
                <p className="flex items-center gap-1.5 text-base font-bold leading-tight text-slate-900">
                  {tienePlan(a) && (
                    <span className="text-success" aria-hidden="true">
                      ✓
                    </span>
                  )}
                  {a.area}
                </p>
                <button
                  type="button"
                  onClick={() => abrirTemas(i)}
                  disabled={loading || contenidos.length === 0}
                  className="shrink-0 rounded-lg border border-primary/40 px-3 py-1.5 text-sm font-semibold text-primary hover:bg-primary/10 disabled:cursor-not-allowed disabled:opacity-40"
                >
                  Cambiar
                </button>
              </div>
              {loading ? (
                <div className="mt-3 space-y-2" aria-hidden="true">
                  <span className="block h-4 w-3/4 animate-pulse rounded bg-slate-200" />
                  <span className="block h-4 w-2/3 animate-pulse rounded bg-slate-200" />
                </div>
              ) : temas.length === 0 ? (
                <p className="mt-2 text-sm italic text-slate-500">
                  Sin temas en el catálogo: la llenarás a mano en la tabla.
                </p>
              ) : (
                <ol className="mt-2.5 space-y-1.5">
                  {temas.map((t, k) => (
                    <li
                      key={t.id ?? k}
                      className="flex gap-2.5 text-[15px] leading-snug text-slate-700"
                    >
                      <span className="mt-0.5 flex h-5 w-5 shrink-0 items-center justify-center rounded-full bg-primary/10 text-xs font-bold text-primary">
                        {k + 1}
                      </span>
                      <span className="min-w-0">{t.titulo}</span>
                    </li>
                  ))}
                </ol>
              )}
            </div>
          )
        })}

        <div className="sticky bottom-20 z-10 flex gap-3 md:bottom-4">
          <button
            type="button"
            onClick={guiado.onAtras}
            disabled={generando}
            className="rounded-2xl border border-border bg-card px-5 py-3.5 text-base font-semibold text-slate-700 disabled:opacity-50"
          >
            ‹ Atrás
          </button>
          <button
            type="button"
            disabled={generando || loading || todasSinTemas}
            onClick={() => {
              if (yaArmado) guiado.onSeguir()
              else armar({ automatico: !areas.some((a) => a.temasElegidos) })
            }}
            data-tour="autocompletar"
            className="flex flex-1 items-center justify-center gap-2 rounded-2xl bg-primary px-4 py-3.5 text-center text-base font-bold text-white transition-colors hover:bg-primary-dark active:scale-[0.98] disabled:opacity-50"
          >
            {generando ? (
              <>
                <Logo size={17} girando />
                Armando tu plan…
              </>
            ) : yaArmado ? (
              'Sí, seguir ›'
            ) : algunPlan ? (
              'Armar con estos temas ›'
            ) : (
              'Sí, armar con estos ›'
            )}
          </button>
        </div>
        {todasSinTemas && (
          <button
            type="button"
            onClick={guiado.onTabla}
            className="block w-full text-center text-sm font-semibold text-primary"
          >
            Llenarlo a mano en la tabla
          </button>
        )}
        {modal}
      </div>
    )
  }

  return (
    <div id="sec-temas" className="space-y-3">
      <div className="flex flex-wrap items-end justify-between gap-2">
        <div>
          <h2 className="flex items-center gap-1.5 text-base font-semibold text-slate-900">
            <Icono nombre="libro" className="h-5 w-5 text-primary" />
            {areas.length === 1 ? `Tu ${nombreSingular.toLowerCase()}` : `Tus ${plural}`}
          </h2>
          <p className="text-sm text-slate-500">Revisa los temas de cada una y arma tu plan.</p>
        </div>
        {onAgregar && (
          <button
            type="button"
            onClick={onAgregar}
            className="shrink-0 rounded-xl border-2 border-dashed border-accent bg-accent/5 px-3 py-1.5 text-xs font-medium text-amber-800 hover:bg-accent/10"
          >
            + Agregar {nombreSingular.toLowerCase()}
          </button>
        )}
      </div>

      {error && (
        <p className="rounded-xl border border-amber-300 bg-amber-50 p-3 text-sm text-amber-900">
          No pudimos cargar los temas del catálogo. Revisa tu conexión: puedes seguir llenando el
          plan a mano más abajo.
        </p>
      )}

      {onCuantos && (
        <CuantosTemas
          valor={cuantos}
          onCambiar={onCuantos}
          className="rounded-xl border border-border bg-surface p-2.5"
        />
      )}

      <div className="space-y-1.5">
        {areas.map((a, i) => {
          const seleccionada = i === activa
          const contenidos = catalogo[a.area] ?? []
          const { temas, sugeridos } = temasDeArea(
            a,
            contenidos,
            cuantos,
            numVentana,
            usadosPorArea[a.area],
          )
          return (
            <div
              key={`${a.area}-${i}`}
              className={`flex items-center gap-2 rounded-xl border bg-card p-2.5 transition-colors ${
                seleccionada ? 'border-primary bg-primary/5' : 'border-border'
              }`}
            >
              {/* Seleccionar la materia: las secciones de abajo (holístico,
                  objetivo, semanas) son las de la materia seleccionada. */}
              <button
                type="button"
                onClick={() => onCambiar(i)}
                aria-pressed={seleccionada}
                className="min-w-0 flex-1 text-left"
              >
                <p className="flex items-center gap-1.5 text-sm font-semibold leading-tight text-slate-900">
                  {tienePlan(a) && (
                    <span className="text-success" title="Plan armado" aria-hidden="true">
                      ✓
                    </span>
                  )}
                  {a.area}
                </p>
                {loading ? (
                  <span className="mt-1 block h-3 w-2/3 animate-pulse rounded bg-slate-200" />
                ) : temas.length === 0 ? (
                  <p className="truncate text-xs italic text-slate-400">
                    Sin temas en el catálogo · la llenarás a mano
                  </p>
                ) : (
                  <p className="truncate text-xs text-slate-500">
                    {sugeridos && <span className="text-slate-400">sugeridos: </span>}
                    {temas.map((t) => t.titulo).join(' · ')}
                  </p>
                )}
              </button>
              <button
                type="button"
                onClick={() => abrirTemas(i)}
                disabled={loading || contenidos.length === 0}
                className="shrink-0 rounded-lg border border-primary/40 px-2.5 py-1.5 text-xs font-medium text-primary transition-colors hover:bg-primary/10 disabled:cursor-not-allowed disabled:opacity-40"
              >
                Elegir temas
              </button>
              {onEliminar && areas.length > 1 && (
                <button
                  type="button"
                  onClick={(e) => quitar(e, a, i)}
                  className="shrink-0 rounded-full px-1.5 py-1 text-sm text-slate-300 hover:bg-slate-100 hover:text-danger"
                  title={`Quitar ${a.area}`}
                  aria-label={`Quitar ${nombreSingular.toLowerCase()} ${a.area}`}
                >
                  ✕
                </button>
              )}
            </div>
          )
        })}
      </div>

      {sinTemas.length > 0 && (
        <p className="text-xs text-amber-700">
          Sin temas en el catálogo: {sinTemas.join(', ')}. Esas {plural} quedarán en blanco para que
          las llenes a mano.
        </p>
      )}

      {/* Armar el plan solo al entrar atrasaba al maestro que venía con sus temas
          pensados: tenía que esperar el armado con los sugeridos y rehacerlo.
          Ahora se le pregunta; si no quiere elegir, los sugeridos están a un toque. */}
      {preguntar ? (
        <div
          id="senal-armar"
          data-tour="autocompletar"
          className={`rounded-2xl border bg-primary/5 p-4 text-center ${
            llamados ? 'border-accent ring-4 ring-accent/40' : 'border-primary/30'
          }`}
        >
          <p className="text-sm font-semibold text-slate-800">¿Con qué temas armamos tu plan?</p>
          <p className="mx-auto mt-1 max-w-md text-xs text-slate-500">
            Puedes elegir tus temas del catálogo o usar los que sugerimos para este trimestre.
            Después ajustas lo que quieras.
          </p>
          <div className="mt-3 flex flex-col justify-center gap-2 sm:flex-row">
            <button
              type="button"
              onClick={elegirMisTemas}
              disabled={loading}
              className="rounded-xl border-2 border-primary bg-card px-5 py-2.5 text-sm font-semibold text-primary transition-colors hover:bg-primary/10 disabled:cursor-wait disabled:opacity-60"
            >
              Elegir mis temas
            </button>
            <button
              type="button"
              onClick={() => armar({ automatico: true })}
              disabled={loading}
              className="btn-grad inline-flex items-center justify-center gap-2 rounded-xl px-5 py-2.5 text-sm font-semibold text-white disabled:cursor-wait disabled:opacity-60"
            >
              <Icono nombre="rayo" className="h-4 w-4" />
              Usar los temas sugeridos
            </button>
          </div>
          {llamados > 0 && <Senal key={llamados} texto="Elige una de estas dos opciones" />}
        </div>
      ) : (
        <div id="senal-armar" className="text-center">
          <button
            type="button"
            onClick={() => armar()}
            disabled={generando || loading}
            data-tour="autocompletar"
            className={`inline-flex items-center justify-center gap-2 rounded-xl font-medium text-white transition-[transform,filter] duration-200 disabled:cursor-wait disabled:opacity-60 disabled:hover:translate-y-0
            ${
              algunPlan
                ? 'bg-primary px-4 py-2 text-sm hover:bg-primary-dark'
                : 'btn-grad px-6 py-3 text-base hover:-translate-y-0.5 active:scale-[0.98]'
            } ${!algunPlan && llamados ? 'outline-4 outline-offset-4 outline-amber-400' : ''}`}
          >
            {generando ? (
              <>
                <Logo size={17} girando />
                Armando tu plan…
              </>
            ) : (
              <>
                <Icono nombre="rayo" className={algunPlan ? 'h-4 w-4' : 'h-5 w-5'} />
                {algunPlan
                  ? 'Volver a armar el plan'
                  : preguntarTemas
                    ? 'Armar mi plan'
                    : 'Armar mi plan automáticamente'}
              </>
            )}
          </button>
          {/* Sin plan, la manito señala el botón siempre: elegir temas y pulsar
              «Listo» no arma nada, y un maestro guardó así su PDC vacío. */}
          {!algunPlan && !generando && (
            <Senal key={llamados} texto="Toca aquí para armar tu plan" fuerte={llamados > 0} />
          )}
          <p className="mx-auto mt-2 max-w-md text-xs text-slate-500">
            {algunPlan
              ? 'Reemplaza las semanas con las sugerencias del catálogo. Tu objetivo holístico y tus adaptaciones se conservan.'
              : `Armamos el objetivo y las 4 semanas de ${areas.length === 1 ? 'tu ' + nombreSingular.toLowerCase() : `tus ${areas.length} ${plural}`} con los temas de arriba${areas.length > 1 ? ' (las que no elijas usan los sugeridos)' : ''}. Después ajustas lo que quieras.`}
          </p>
        </div>
      )}

      {modal}
    </div>
  )
}

/** La lista de temas de UNA materia. Vive en una ventana para que la fila de la
 *  materia no cambie de alto según cuántos temas traiga el catálogo. */
/**
 * Lo que se enseña de la descripción al elegir un tema.
 *
 * En Educación Regular es una frase y se muestra tal cual. En CEA es la lista de
 * unidades temáticas del módulo —hasta catorce, cada una con sus contenidos
 * mínimos—, y entera no deja ver la lista de módulos.
 */
function resumenContenido(descripcion) {
  const lineas = String(descripcion || '')
    .split('\n')
    .map((x) => x.trim())
    .filter(Boolean)
  const unidades = lineas.filter((x) => /^Unidad tem[áa]tica/i.test(x))
  if (unidades.length === 0) return descripcion
  return `${unidades.length} unidades temáticas: ${unidades
    .map((u) => u.replace(/^Unidad tem[áa]tica N°\s*\d+\.\s*/i, '').split(' :: ')[0])
    .join(' · ')}`
}

function ModalTemas({
  area,
  indice,
  numPdc,
  contenidos,
  onTemas,
  onRehacer,
  generando,
  onClose,
  trimestrePdc,
  trimestresExtra,
  onTrimestresExtra,
  cargandoExtra,
  datos,
  usados,
  cuantos = MAX_TEMAS,
}) {
  // El buscador: con doce temas por trimestre —y hasta treinta y seis si el
  // maestro suma los otros dos—, quien ya sabe qué busca no tenía forma de
  // escribirlo y le tocaba desplazarse y leer.
  const [busqueda, setBusqueda] = useState('')
  const { confirmar } = useToast()
  const hayBusqueda = busqueda.trim().length > 0
  const { porTitulo, rescatados } = useMemo(
    () => buscarEnCatalogo(contenidos, busqueda),
    [contenidos, busqueda],
  )
  const terminos = useMemo(() => terminosDe(busqueda), [busqueda])

  // Los trimestres que NO están cargados. Se piden en cuanto el maestro escribe
  // la primera letra —no al abrir— para no llenar la lista con contenido que no
  // le toca este trimestre; quien no busca no paga la consulta.
  const otrosTrimestres = [1, 2, 3].filter(
    (t) => t !== Number(trimestrePdc) && !trimestresExtra.includes(t),
  )
  const claveOtros =
    hayBusqueda && area && otrosTrimestres.length > 0
      ? `otrosT:${datos?.nivel}:${datos?.grado}:${area.area}:${otrosTrimestres.join('-')}`
      : null
  const { data: catalogoOtros, loading: buscandoEnOtros } = useCarga(claveOtros, () =>
    fetchContenidos({
      nivel: datos?.nivel,
      area: area.area,
      grado: datos?.grado,
      trimestre: otrosTrimestres,
    }),
  )

  const enOtrosTrimestres = useMemo(() => {
    const yaEstan = new Set((contenidos ?? []).map((c) => c.id))
    const fuera = (catalogoOtros ?? []).filter((c) => !yaEstan.has(c.id))
    const encontrados = buscarEnCatalogo(fuera, busqueda)
    return [...encontrados.porTitulo, ...encontrados.rescatados]
  }, [catalogoOtros, contenidos, busqueda])

  if (!area) return null
  // Lo que el maestro YA eligió. Ojo: aquí no se usa `temasDeArea` a propósito.
  // Antes la ventana abría con los 4 sugeridos MARCADOS, y como el tope es 4,
  // todo lo demás salía deshabilitado: para elegir otra cosa había que desmarcar
  // uno a uno, y lo que se olvidaba desmarcar se colaba en el PDC. Ahora la
  // sugerencia se SEÑALA pero no se marca, y se acepta con un botón.
  const elegidos = (area.temas ?? []).filter((t) => t?.id)
  const sugeridos = ventanaDelPdc(
    contenidos,
    numPdc,
    topeSugerido(area.area, datos?.nivel, cuantos),
    usados,
  )
  const idsSugeridos = new Set(sugeridos.map((c) => c.id))
  const conPlan = !!area.semanas?.some((s) => s.secuencia)

  // Marcar `temasElegidos` en cada guardado: es lo que permite dejar la lista
  // vacía sin que la sugerencia vuelva sola (ver temasDeArea).
  const guardar = (temas) => onTemas(indice, temas, { temasElegidos: true })
  const alternar = (c, catalogo) => guardar(alternarTema(elegidos, c, catalogo))

  /**
   * Elegir un tema que salió de otro trimestre deja ese trimestre ACTIVADO,
   * igual que si el maestro hubiera pulsado su botón: así el panel lo recarga y
   * todo lo que viene después —la propuesta, el orden de las semanas, el plan—
   * trabaja sobre el mismo catálogo que él ve en pantalla.
   */
  const elegirDeOtroTrimestre = (c) => {
    const t = Number(c.trimestre)
    if (Number.isFinite(t) && !trimestresExtra.includes(t)) {
      onTrimestresExtra([...trimestresExtra, t])
    }
    alternar(c, [...contenidos, ...enOtrosTrimestres])
  }

  const alternarExtra = (t) =>
    onTrimestresExtra(
      trimestresExtra.includes(t)
        ? trimestresExtra.filter((x) => x !== t)
        : [...trimestresExtra, t],
    )

  const otrosParaBotones = [1, 2, 3].filter((t) => t !== Number(trimestrePdc))
  const nada = porTitulo.length === 0 && rescatados.length === 0 && enOtrosTrimestres.length === 0

  const tarjeta = (c, onClick) => {
    const activo = elegidos.some((t) => t.id === c.id)
    const trabajadoEn = dondeSeTrabajo(c, usados)
    // Un tema ya trabajado en otro PDC se AVISA y se deja elegir (pedido del
    // usuario, 28-09-2026: bloquearlo perjudicaba —hay temas que se retoman o
    // se refuerzan—). Antes salía deshabilitado.
    const alElegir = async () => {
      if (!activo && trabajadoEn) {
        const ok = await confirmar({
          titulo: 'Este tema ya lo usaste',
          mensaje: `Ya trabajaste «${c.titulo}» en tu PDC ${trabajadoEn.num}${
            trabajadoEn.trimestre
              ? ` del ${nombreTrimestre(trabajadoEn.trimestre).toLowerCase()}`
              : ''
          }. ¿Quieres volver a usarlo en este PDC?`,
          textoConfirmar: 'Sí, usarlo otra vez',
        })
        if (!ok) return
      }
      onClick()
    }
    return (
      <TarjetaTema
        key={c.id}
        contenido={c}
        activo={activo}
        bloqueado={!activo && elegidos.length >= MAX_TEMAS}
        sugerido={!activo && idsSugeridos.has(c.id)}
        trabajadoEn={trabajadoEn}
        trimestrePdc={trimestrePdc}
        terminos={terminos}
        onClick={alElegir}
      />
    )
  }

  return (
    <Modal open onClose={onClose} title={area.area} size="lg">
      <div className="flex max-h-[70vh] flex-col">
        <div className="mb-3 flex flex-wrap items-center justify-between gap-2">
          <p className="text-sm text-slate-600">
            Elige de 1 a {MAX_TEMAS} temas —{' '}
            <strong>
              {elegidos.length}/{MAX_TEMAS}
            </strong>
          </p>
          <div className="flex gap-2">
            {sugeridos.length > 0 && (
              <button
                type="button"
                onClick={() => guardar(sugeridos)}
                className="rounded-lg border border-primary/40 px-2.5 py-1 text-xs font-medium text-primary hover:bg-primary/10"
              >
                Usar los {sugeridos.length} sugeridos
              </button>
            )}
            {elegidos.length > 0 && (
              <button
                type="button"
                onClick={() => guardar([])}
                className="rounded-lg border border-border px-2.5 py-1 text-xs font-medium text-slate-600 hover:bg-surface"
              >
                Limpiar
              </button>
            )}
          </div>
        </div>

        {usados?.size > 0 && (
          <p className="mb-3 rounded-xl bg-surface px-3 py-2 text-xs text-slate-600">
            Los temas que ya trabajaste en tus otros PDC de este grado llevan la marca «Ya
            trabajado». Puedes volver a usarlos: te preguntaremos antes, por si fue sin querer.
          </p>
        )}

        {/* Traer temas de otro trimestre: el calendario del Ministerio es uno y
            el de cada unidad educativa es otro. Cerrado por defecto. */}
        {otrosParaBotones.length > 0 && (
          <div className="mb-3 flex flex-wrap items-center gap-2 rounded-xl bg-surface px-3 py-2">
            <span className="text-xs text-slate-600">
              Trimestre {trimestrePdc}. ¿Traer temas de otro?
            </span>
            {otrosParaBotones.map((t) => (
              <button
                key={t}
                type="button"
                onClick={() => alternarExtra(t)}
                className={`rounded-lg border px-2 py-0.5 text-xs font-medium transition-colors ${
                  trimestresExtra.includes(t)
                    ? 'border-primary bg-primary/10 text-primary'
                    : 'border-border text-slate-600 hover:bg-card'
                }`}
              >
                {trimestresExtra.includes(t) ? '✓ ' : '+ '}T{t}
              </button>
            ))}
            {cargandoExtra && <span className="text-xs text-slate-400">cargando…</span>}
          </div>
        )}

        {/* Con cinco temas o menos el buscador es un estorbo: se ven todos de un
            vistazo. */}
        {contenidos.length > 5 && (
          <CampoBusqueda
            className="mb-3"
            valor={busqueda}
            onCambiar={setBusqueda}
            etiqueta={`Buscar un tema de ${area.area}`}
            placeholder="Buscar un tema…"
            ayuda={`${contenidos.length} temas · busca por el título, sin tildes, o «semana 3»`}
            resultado={
              hayBusqueda
                ? `${porTitulo.length} de ${contenidos.length} temas` +
                  (enOtrosTrimestres.length > 0
                    ? ` · ${enOtrosTrimestres.length} en otros trimestres`
                    : '')
                : ''
            }
          />
        )}

        <div className="-mx-1 flex-1 space-y-2 overflow-y-auto px-1">
          {porTitulo.map((c) => tarjeta(c, () => alternar(c, contenidos)))}

          {/* El rescate: ningún título dice eso, pero alguno lo menciona en su
              descripción, que es donde vive el vocabulario de la norma. Va
              rotulado, o el maestro no entiende por qué salió. */}
          {rescatados.length > 0 && (
            <>
              <p className="px-1 pt-2 text-[11px] font-medium text-slate-500">
                Ningún título dice «{busqueda.trim()}»,{' '}
                {rescatados.length === 1 ? 'pero éste lo menciona' : 'pero éstos lo mencionan'} en
                su descripción:
              </p>
              {rescatados.map((c) => tarjeta(c, () => alternar(c, contenidos)))}
            </>
          )}

          {buscandoEnOtros && (
            <p className="px-1 pt-2 text-[11px] text-slate-400">
              Buscando también en los otros trimestres…
            </p>
          )}

          {/* Lo que existe en el año pero no en este trimestre. Aparte y con su
              etiqueta: el PDC se entrega a la dirección, así que adelantar o
              recuperar contenido tiene que verse. */}
          {enOtrosTrimestres.length > 0 && (
            <>
              <p className="px-1 pt-2 text-[11px] font-medium text-slate-500">
                También en otros trimestres ({enOtrosTrimestres.length}). Al elegir uno se suma su
                trimestre a tu lista.
              </p>
              {enOtrosTrimestres.map((c) => tarjeta(c, () => elegirDeOtroTrimestre(c)))}
            </>
          )}

          {hayBusqueda && nada && !buscandoEnOtros && (
            <div className="rounded-xl border border-dashed border-border p-6 text-center">
              <p className="text-sm text-slate-600">
                Ningún tema de <strong>{area.area}</strong> dice «{busqueda.trim()}», en ninguno de
                los tres trimestres.
              </p>
              <p className="mt-1 text-xs text-slate-500">
                Prueba con una palabra sola: el buscador no distingue tildes ni mayúsculas.
              </p>
              <button
                type="button"
                onClick={() => setBusqueda('')}
                className="mt-3 rounded-lg border border-primary/40 px-3 py-1.5 text-xs font-medium text-primary hover:bg-primary/10"
              >
                Ver los {contenidos.length} temas
              </button>
            </div>
          )}
        </div>

        <div className="mt-3 flex flex-wrap items-center justify-end gap-2 border-t border-border pt-3">
          {conPlan && onRehacer && (
            // Cambió los temas de una materia que ya tenía plan: rehacerla aquí
            // le ahorra volver a generar todo el PDC.
            <button
              type="button"
              onClick={() => {
                onRehacer(indice, elegidos)
                onClose()
              }}
              disabled={generando}
              className="rounded-xl border border-primary/40 px-3 py-2 text-sm font-medium text-primary hover:bg-primary/10 disabled:opacity-50"
            >
              Rehacer las semanas con estos temas
            </button>
          )}
          <button
            type="button"
            onClick={onClose}
            className="rounded-xl bg-primary px-4 py-2 text-sm font-medium text-white hover:bg-primary-dark"
          >
            Listo
          </button>
        </div>
      </div>
    </Modal>
  )
}

/**
 * Una opción de la lista de temas. Sale de la ventana porque ahora se pinta en
 * tres sitios: los temas del trimestre, los rescatados por su descripción y los
 * de otros trimestres.
 */
function TarjetaTema({
  contenido: c,
  activo,
  bloqueado,
  sugerido,
  trimestrePdc,
  terminos,
  onClick,
  trabajadoEn = null,
}) {
  const deOtroTrimestre = c.trimestre != null && Number(c.trimestre) !== Number(trimestrePdc)
  return (
    <button
      type="button"
      onClick={onClick}
      disabled={bloqueado}
      className={`w-full rounded-xl border-2 p-3 text-left transition-colors
        ${activo ? 'border-primary bg-primary/5' : sugerido ? 'border-dashed border-primary/40 bg-card hover:bg-surface' : 'border-border bg-card hover:bg-surface'}
        ${bloqueado ? 'cursor-not-allowed opacity-50' : ''}
        ${c.esModulo ? 'border-dashed bg-surface/60' : ''}
        ${c.idModulo ? 'ml-4 w-[calc(100%-1rem)]' : ''}`}
    >
      <div className="flex items-start gap-2">
        <span className="mt-0.5" aria-hidden="true">
          {activo ? '☑' : '☐'}
        </span>
        <div className="min-w-0">
          <div className="flex flex-wrap items-center gap-1.5">
            <h4 className="text-sm font-semibold text-slate-900">
              <Resaltado texto={c.titulo} terminos={terminos} />
            </h4>
            {/* En BTH y CEA la unidad de la norma es el módulo y los temas van
                dentro: sin distinguirlos, el maestro elige el contenedor
                creyendo que elige un tema. */}
            {c.esModulo && (
              <span className="rounded bg-slate-200 px-1.5 py-0.5 text-[10px] font-semibold text-slate-700">
                MÓDULO · {c.temasDentro} temas dentro
              </span>
            )}
            {/* El PDC se entrega a la dirección: adelantar o recuperar contenido
                tiene que verse, no colarse. */}
            {deOtroTrimestre && (
              <span className="rounded bg-amber-100 px-1.5 py-0.5 text-[10px] font-semibold text-amber-700">
                T{c.trimestre}
              </span>
            )}
            {sugerido && (
              <span className="text-[10px] font-medium uppercase tracking-wide text-primary/70">
                sugerido
              </span>
            )}
            {trabajadoEn && (
              <span className="rounded bg-slate-200 px-1.5 py-0.5 text-[10px] font-semibold text-slate-700">
                Ya trabajado · PDC {trabajadoEn.num}
                {trabajadoEn.trimestre ? ` · ${nombreTrimestre(trabajadoEn.trimestre)}` : ''}
              </span>
            )}
            {/* Aquí iba «sin plan sugerido» en los temas sin secuencia propia en el
                catálogo. Confundía (lo señaló el usuario, 2026-09-13) y además era
                falso: al armar, esa semana se llena con los momentos formativos del
                área (`secuenciasSinteticasSinCatalogo`), que tienen todas las áreas
                de Primaria y Secundaria. El maestro no tiene nada distinto que hacer. */}
          </div>
          {c.modulo && <p className="mt-0.5 text-[11px] text-slate-500">del módulo: {c.modulo}</p>}
          {c.descripcion && (
            // En CEA la descripción es la lista completa de unidades temáticas
            // del módulo con su desglose: mostrarla entera convertía cada opción
            // del selector en un muro de texto. Se resume por lo que el maestro
            // necesita para elegir —cuántas unidades trae— y el detalle ya lo ve
            // en el documento.
            <p className="mt-1 text-xs leading-snug text-slate-600">
              <Resaltado texto={resumenContenido(c.descripcion)} terminos={terminos} />
            </p>
          )}
          <p className="mt-1.5 flex flex-wrap gap-x-3 text-[11px] text-slate-500">
            {c.periodos_sugeridos != null && <span>⏱ {c.periodos_sugeridos} períodos</span>}
            {c.eje_articulador && <span>🧭 {c.eje_articulador}</span>}
          </p>
        </div>
      </div>
    </button>
  )
}
