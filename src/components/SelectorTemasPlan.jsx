import { useState } from 'react'
import { fetchContenidos } from '../lib/catalogoQueries.js'
import { seleccionInicialTemas, areasEnBlanco, MAX_TEMAS } from '../lib/temasSugeridos.js'
import { useCarga } from '../hooks/useCarga.js'
import Modal from './ui/Modal.jsx'

/**
 * Elección de temas de TODAS las áreas del PDC en una sola pantalla.
 *
 * Por qué existe: antes había que abrir un modal por área para elegir sus
 * temas, y recién entonces «Completar todas las áreas» servía de algo — con 5
 * áreas eran 5 vueltas antes de ver nada. Aquí el maestro ve todo junto y
 * decide de una pasada.
 *
 * Viene con los temas YA MARCADOS: `fetchContenidos` los devuelve ordenados por
 * `semana_sugerida`, así que los primeros son la secuencia que definió el
 * catálogo, no una elección al azar. El maestro parte de algo armado y sólo
 * cambia lo que no corresponda a su curso.
 *
 * Props:
 *  - open, onClose
 *  - areas: pdc.areas (cada una con { area, temas })
 *  - datos: { nivel, grado, trimestre }
 *  - onConfirmar(mapaTemas): { [nombreArea]: [contenidos elegidos] }
 */
export default function SelectorTemasPlan({ open, onClose, areas = [], datos, onConfirmar }) {
  const nombres = areas.map((a) => a.area)
  const clave = open
    ? `plan:${datos.nivel}:${datos.grado}:${datos.trimestre}:${nombres.join('|')}`
    : null

  // Los contenidos de todas las áreas en una sola carga. `useCarga` deriva el
  // loading de la clave, así que aquí no hay setState dentro de un efecto.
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

  // La selección se deriva de los datos recién cargados. Se ajusta durante el
  // render comparando con el valor anterior — el patrón que recomienda React
  // para "sincronizar estado con props" sin un efecto extra, el mismo que usa
  // SelectorTemas. https://react.dev/learn/you-might-not-need-an-effect
  const [seleccion, setSeleccion] = useState({})
  const [prevData, setPrevData] = useState(null)
  if (data !== prevData) {
    setPrevData(data)
    if (data) setSeleccion(seleccionInicialTemas(areas, data))
  }

  if (!open) return null

  const toggle = (area, id) => {
    setSeleccion((prev) => {
      const sel = prev[area] ?? []
      const ya = sel.includes(id)
      if (!ya && sel.length >= MAX_TEMAS) return prev
      return { ...prev, [area]: ya ? sel.filter((x) => x !== id) : [...sel, id] }
    })
  }

  const totalElegidos = Object.values(seleccion).reduce((n, sel) => n + sel.length, 0)
  const enBlanco = areasEnBlanco(areas, data ?? {}, seleccion)

  const confirmar = () => {
    const mapa = {}
    for (const a of areas) {
      const ids = seleccion[a.area] ?? []
      mapa[a.area] = (data?.[a.area] ?? []).filter((c) => ids.includes(c.id))
    }
    onConfirmar(mapa)
    onClose?.()
  }

  return (
    <Modal open={open} onClose={onClose} title="Los temas de tu plan">
      <div className="flex max-h-[75vh] flex-col">
        <p className="mb-3 text-sm text-slate-600">
          Ya marcamos los temas que sugiere el catálogo para cada área, en el orden en que se
          dictan. <strong>Revisa y cambia lo que no sea tu caso</strong> — hasta {MAX_TEMAS} por
          área.
        </p>

        <div className="-mx-1 flex-1 space-y-5 overflow-y-auto px-1">
          {loading ? (
            <div className="grid gap-2">
              {[1, 2, 3].map((i) => (
                <div key={i} className="h-24 animate-pulse rounded-xl bg-slate-100" />
              ))}
            </div>
          ) : error ? (
            <p className="py-6 text-center text-sm text-red-600">
              No pudimos cargar los temas. Revisa tu conexión e intenta de nuevo.
            </p>
          ) : (
            areas.map((a) => {
              const contenidos = data?.[a.area] ?? []
              const sel = seleccion[a.area] ?? []
              return (
                <section key={a.area}>
                  <div className="mb-2 flex items-baseline justify-between gap-2">
                    <h3 className="text-sm font-semibold text-slate-900">{a.area}</h3>
                    <span
                      className={`text-xs ${sel.length === 0 ? 'text-amber-600' : 'text-slate-500'}`}
                    >
                      {sel.length}/{MAX_TEMAS}
                    </span>
                  </div>
                  {contenidos.length === 0 ? (
                    <p className="rounded-xl border border-dashed border-border p-3 text-xs italic text-slate-500">
                      El catálogo todavía no tiene temas para esta área en {datos.grado} · T
                      {datos.trimestre}. Podrás llenarla a mano en el editor.
                    </p>
                  ) : (
                    <div className="space-y-2">
                      {contenidos.map((c) => {
                        const activo = sel.includes(c.id)
                        const bloqueado = !activo && sel.length >= MAX_TEMAS
                        return (
                          <button
                            key={c.id}
                            type="button"
                            onClick={() => toggle(a.area, c.id)}
                            disabled={bloqueado}
                            className={`w-full text-left rounded-xl border-2 p-3 transition-colors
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
                  )}
                </section>
              )
            })
          )}
        </div>

        <div className="mt-3 space-y-2 border-t border-border pt-3">
          {enBlanco.length > 0 && (
            <p className="text-xs text-amber-700">
              Sin temas: {enBlanco.join(', ')}. Esas áreas quedarán en blanco para que las llenes a
              mano.
            </p>
          )}
          <div className="flex items-center justify-between gap-3">
            <span className="text-xs text-slate-500">
              {totalElegidos} tema{totalElegidos === 1 ? '' : 's'} en {areas.length} áreas
            </span>
            <button
              type="button"
              onClick={confirmar}
              disabled={loading || totalElegidos === 0}
              className="rounded-xl bg-primary px-4 py-2 text-sm font-medium text-white hover:bg-primary-dark disabled:opacity-50"
            >
              Armar el PDC
            </button>
          </div>
        </div>
      </div>
    </Modal>
  )
}
