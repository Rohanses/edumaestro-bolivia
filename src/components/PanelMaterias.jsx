import { useState } from 'react'
import { fetchContenidos } from '../lib/catalogoQueries.js'
import { useCarga } from '../hooks/useCarga.js'
import {
  MAX_TEMAS,
  temasDeArea,
  alternarTema,
  mapaTemasDelPlan,
  areasSinTemas,
} from '../lib/temasSugeridos.js'
import { useToast } from './ui/Toast.jsx'
import Modal from './ui/Modal.jsx'
import Icono from './ui/Icono.jsx'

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
 * Los temas vienen YA MARCADOS: `fetchContenidos` los devuelve ordenados por
 * `semana_sugerida`, así que los primeros son la secuencia que definió el
 * catálogo. El maestro parte de algo armado y sólo cambia lo que no sea su caso.
 *
 * Props:
 *  - areas: pdc.areas — [{ area, temas, semanas }]
 *  - activa / onCambiar(i): qué materia se está editando abajo (la controla el padre)
 *  - onTemas(i, temas): guarda los temas de una materia
 *  - onGenerarTodo(mapaTemas): arma el plan de todas las materias
 *  - onRehacerArea(i, temas): rearma solo esa materia (ya generada)
 *  - onAgregar() / onEliminar(i): gestión de materias, si el nivel lo permite
 *  - datos: { nivel, grado, trimestre }
 *  - generando: hay una generación en curso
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
}) {
  const { confirmar } = useToast()
  const [temasAbiertos, setTemasAbiertos] = useState(null) // índice del área en la ventana
  const plural = nombreSingular === 'Campo' ? 'campos' : 'áreas'

  // Los contenidos de TODAS las materias en una sola carga: así cada fila ya
  // muestra sus temas y la ventana abre sin esperar a nada.
  const clave = areas.length
    ? `panel:${datos.nivel}:${datos.grado}:${datos.trimestre}:${areas.map((a) => a.area).join('|')}`
    : null
  const { data, loading, error } = useCarga(clave, async () => {
    const pares = await Promise.all(
      areas.map(async (a) => [
        a.area,
        await fetchContenidos({
          nivel: datos.nivel,
          area: a.area,
          grado: datos.grado,
          trimestre: Number(datos.trimestre),
        }),
      ]),
    )
    return Object.fromEntries(pares)
  })
  const catalogo = data ?? {}

  const tienePlan = (a) => !!a?.semanas?.some((s) => s.secuencia)
  const algunPlan = areas.some(tienePlan)
  const sinTemas = data ? areasSinTemas(areas, catalogo, datos.num_pdc) : []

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

  const abrirTemas = (i) => {
    onCambiar(i)
    setTemasAbiertos(i)
  }

  if (areas.length === 0) return null

  const areaAbierta = temasAbiertos != null ? areas[temasAbiertos] : null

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

      <div className="space-y-1.5">
        {areas.map((a, i) => {
          const seleccionada = i === activa
          const contenidos = catalogo[a.area] ?? []
          const { temas, sugeridos } = temasDeArea(a, contenidos, MAX_TEMAS, datos.num_pdc)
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

      <div className="text-center">
        <button
          type="button"
          onClick={() => onGenerarTodo(mapaTemasDelPlan(areas, catalogo, MAX_TEMAS, datos.num_pdc))}
          disabled={generando || loading}
          data-tour="autocompletar"
          className={`inline-flex items-center justify-center gap-2 rounded-xl font-medium text-white transition-[transform,filter] duration-200 disabled:cursor-wait disabled:opacity-60 disabled:hover:translate-y-0
            ${
              algunPlan
                ? 'bg-primary px-4 py-2 text-sm hover:bg-primary-dark'
                : 'btn-grad px-6 py-3 text-base hover:-translate-y-0.5 active:scale-[0.98]'
            }`}
        >
          {generando ? (
            <>
              <span className="h-4 w-4 animate-spin rounded-full border-2 border-current border-t-transparent" />
              Armando tu plan…
            </>
          ) : (
            <>
              <Icono nombre="rayo" className={algunPlan ? 'h-4 w-4' : 'h-5 w-5'} />
              {algunPlan ? 'Volver a armar el plan' : 'Armar mi plan automáticamente'}
            </>
          )}
        </button>
        <p className="mx-auto mt-2 max-w-md text-xs text-slate-500">
          {algunPlan
            ? 'Reemplaza las semanas con las sugerencias del catálogo. Tu objetivo holístico y tus adaptaciones se conservan.'
            : `Armamos el objetivo y las 4 semanas de ${areas.length === 1 ? 'tu ' + nombreSingular.toLowerCase() : `tus ${areas.length} ${plural}`} con los temas de arriba. Después ajustas lo que quieras.`}
        </p>
      </div>

      <ModalTemas
        area={areaAbierta}
        indice={temasAbiertos}
        numPdc={datos.num_pdc}
        contenidos={areaAbierta ? (catalogo[areaAbierta.area] ?? []) : []}
        onTemas={onTemas}
        onRehacer={onRehacerArea}
        generando={generando}
        onClose={() => setTemasAbiertos(null)}
      />
    </div>
  )
}

/** La lista de temas de UNA materia. Vive en una ventana para que la fila de la
 *  materia no cambie de alto según cuántos temas traiga el catálogo. */
function ModalTemas({ area, indice, numPdc, contenidos, onTemas, onRehacer, generando, onClose }) {
  if (!area) return null
  // La preselección es la del PDC que se está armando: el 2 sigue donde
  // terminó el 1 (ver temasDeArea).
  const { temas } = temasDeArea(area, contenidos, MAX_TEMAS, numPdc)
  const conPlan = !!area.semanas?.some((s) => s.secuencia)

  return (
    <Modal open onClose={onClose} title={area.area} size="lg">
      <div className="flex max-h-[70vh] flex-col">
        <p className="mb-3 text-sm text-slate-600">
          Ya marcamos los que sugiere el catálogo, en el orden en que se dictan.{' '}
          <strong>Cambia lo que no sea tu caso</strong> — de 1 a {MAX_TEMAS} temas ({temas.length}/
          {MAX_TEMAS}).
        </p>

        <div className="-mx-1 flex-1 space-y-2 overflow-y-auto px-1">
          {contenidos.map((c) => {
            const activo = temas.some((t) => t.id === c.id)
            const bloqueado = !activo && temas.length >= MAX_TEMAS
            return (
              <button
                key={c.id}
                type="button"
                onClick={() => onTemas(indice, alternarTema(temas, c, contenidos))}
                disabled={bloqueado}
                className={`w-full rounded-xl border-2 p-3 text-left transition-colors
                  ${activo ? 'border-primary bg-primary/5' : 'border-border bg-card hover:bg-surface'}
                  ${bloqueado ? 'cursor-not-allowed opacity-50' : ''}`}
              >
                <div className="flex items-start gap-2">
                  <span className="mt-0.5" aria-hidden="true">
                    {activo ? '☑' : '☐'}
                  </span>
                  <div className="min-w-0">
                    <h4 className="text-sm font-semibold text-slate-900">{c.titulo}</h4>
                    {c.descripcion && (
                      <p className="mt-1 text-xs leading-snug text-slate-600">{c.descripcion}</p>
                    )}
                    <p className="mt-1.5 flex flex-wrap gap-x-3 text-[11px] text-slate-500">
                      {c.periodos_sugeridos != null && (
                        <span>⏱ {c.periodos_sugeridos} períodos</span>
                      )}
                      {c.eje_articulador && <span>🧭 {c.eje_articulador}</span>}
                    </p>
                  </div>
                </div>
              </button>
            )
          })}
        </div>

        <div className="mt-3 flex flex-wrap items-center justify-end gap-2 border-t border-border pt-3">
          {conPlan && onRehacer && (
            // Cambió los temas de una materia que ya tenía plan: rehacerla aquí
            // le ahorra volver a generar todo el PDC.
            <button
              type="button"
              onClick={() => {
                onRehacer(indice, temas)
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
