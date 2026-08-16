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
import Icono from './ui/Icono.jsx'

/**
 * Las materias del PDC y los temas de cada una, a la vista y en la página.
 *
 * Reemplaza a las pestañas (`TabsAreas`) en el editor por niveles: los nombres
 * salían recortados a 160px dentro de una tira que había que desplazar, y los
 * temas —lo más importante del paso 2— vivían en otra tarjeta más abajo y en un
 * modal. El maestro no veía sus materias ni entendía dónde se elegían los temas.
 *
 * Aquí cada materia es una tarjeta con su nombre completo, su estado y sus
 * temas; al tocarla se abre ahí mismo la lista del catálogo para marcarlos. Y
 * un solo botón grande arma el PDC entero con lo que está viendo.
 *
 * Los temas vienen YA MARCADOS: `fetchContenidos` los devuelve ordenados por
 * `semana_sugerida`, así que los primeros son la secuencia que definió el
 * catálogo. El maestro parte de algo armado y sólo cambia lo que no sea su caso.
 *
 * Props:
 *  - areas: pdc.areas — [{ area, temas, semanas }]
 *  - activa / onCambiar(i): qué materia está abierta (la controla el padre)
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
  const plural = nombreSingular === 'Campo' ? 'campos' : 'áreas'

  // Los contenidos de TODAS las materias en una sola carga: así cada tarjeta ya
  // puede mostrar sus temas sugeridos sin esperar a que la abran.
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
  const sinTemas = data ? areasSinTemas(areas, catalogo) : []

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

  if (areas.length === 0) return null

  return (
    <div id="sec-temas" className="space-y-3">
      <div className="flex flex-wrap items-end justify-between gap-2">
        <div>
          <h2 className="flex items-center gap-1.5 text-base font-semibold text-slate-900">
            <Icono nombre="libro" className="h-5 w-5 text-primary" />
            {areas.length === 1 ? `Tu ${nombreSingular.toLowerCase()}` : `Tus ${plural}`}
          </h2>
          <p className="text-sm text-slate-500">
            {areas.length === 1
              ? 'Revisa los temas del trimestre y cambia los que no sean tu caso.'
              : `Toca una ${nombreSingular.toLowerCase()} para ver y cambiar sus temas.`}
          </p>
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

      <div className="space-y-2">
        {areas.map((a, i) => {
          const abierta = i === activa
          const contenidos = catalogo[a.area] ?? []
          const { temas, sugeridos } = temasDeArea(a, contenidos)
          const lista = tienePlan(a)
          return (
            <div
              key={`${a.area}-${i}`}
              className={`overflow-hidden rounded-2xl border-2 transition-colors ${
                abierta ? 'border-primary bg-primary/5' : 'border-border bg-card'
              }`}
            >
              <div className="flex items-start gap-1">
                <button
                  type="button"
                  onClick={() => onCambiar(i)}
                  aria-expanded={abierta}
                  className="min-w-0 flex-1 p-3 text-left"
                >
                  <div className="flex items-start justify-between gap-2">
                    <h3 className="text-base font-semibold leading-tight text-slate-900">
                      {a.area}
                    </h3>
                    <span
                      className={`mt-0.5 shrink-0 text-[11px] font-medium ${
                        lista ? 'text-success' : 'text-slate-400'
                      }`}
                    >
                      {lista ? '✓ plan armado' : abierta ? 'abierta' : 'ver temas'}
                    </span>
                  </div>
                  {loading ? (
                    <div className="mt-2 h-4 w-2/3 animate-pulse rounded bg-slate-200" />
                  ) : temas.length === 0 ? (
                    <p className="mt-1 text-xs italic text-slate-500">
                      El catálogo todavía no tiene temas para {datos.grado} · T{datos.trimestre}.
                      Podrás llenarla a mano.
                    </p>
                  ) : (
                    <>
                      <div className="mt-1.5 flex flex-wrap gap-1">
                        {temas.map((t) => (
                          <span
                            key={t.id}
                            className="rounded-full bg-primary/10 px-2 py-0.5 text-[11px] font-medium text-primary"
                          >
                            {t.titulo}
                          </span>
                        ))}
                      </div>
                      {sugeridos && (
                        <p className="mt-1 text-[11px] text-slate-500">
                          Temas sugeridos por el catálogo · tócala para cambiarlos
                        </p>
                      )}
                    </>
                  )}
                </button>
                {onEliminar && areas.length > 1 && (
                  <button
                    type="button"
                    onClick={(e) => quitar(e, a, i)}
                    className="m-2 shrink-0 rounded-full px-2 py-1 text-sm text-slate-400 hover:bg-slate-100 hover:text-danger"
                    title={`Quitar ${a.area}`}
                    aria-label={`Quitar ${nombreSingular.toLowerCase()} ${a.area}`}
                  >
                    ✕
                  </button>
                )}
              </div>

              {abierta && contenidos.length > 0 && (
                <div className="border-t border-primary/20 bg-card/60 p-3">
                  <p className="mb-2 text-xs text-slate-500">
                    Marca de 1 a {MAX_TEMAS} temas ({temas.length}/{MAX_TEMAS}).
                  </p>
                  <div className="space-y-2">
                    {contenidos.map((c) => {
                      const activo = temas.some((t) => t.id === c.id)
                      const bloqueado = !activo && temas.length >= MAX_TEMAS
                      return (
                        <button
                          key={c.id}
                          type="button"
                          onClick={() => onTemas(i, alternarTema(temas, c, contenidos))}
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
                                <p className="mt-1 text-xs leading-snug text-slate-600">
                                  {c.descripcion}
                                </p>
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
                  {lista && onRehacerArea && (
                    <button
                      type="button"
                      onClick={() => onRehacerArea(i, temas)}
                      disabled={generando}
                      className="mt-3 text-xs font-medium text-primary hover:underline disabled:opacity-50"
                    >
                      Rehacer las semanas de {a.area} con estos temas
                    </button>
                  )}
                </div>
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

      <div className="rounded-2xl border border-border bg-card p-4 text-center">
        <button
          type="button"
          onClick={() => onGenerarTodo(mapaTemasDelPlan(areas, catalogo))}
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
        <p className="mt-2 text-xs text-slate-500">
          {algunPlan
            ? 'Reemplaza las semanas con las sugerencias del catálogo. Tu objetivo holístico y tus adaptaciones se conservan.'
            : `Con los temas de arriba armamos el objetivo y las 4 semanas de ${areas.length === 1 ? 'tu ' + nombreSingular.toLowerCase() : `tus ${areas.length} ${plural}`}. Después ajustas lo que quieras.`}
        </p>
      </div>
    </div>
  )
}
