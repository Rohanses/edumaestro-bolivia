import { useMemo, useState } from 'react'
import { useContenidos } from '../hooks/useCatalogoSEP.js'
import { buscarEnCatalogo, terminosDe } from '../lib/buscarTemas.js'
import { expandirModulos } from '../lib/contenidosModulares.js'
import Modal from './ui/Modal.jsx'
import CampoBusqueda from './ui/CampoBusqueda.jsx'
import Resaltado from './ui/Resaltado.jsx'

/**
 * Modal para elegir el contenido de UNA semana del PDC.
 * Lista los contenidos del trimestre con su semana sugerida.
 *
 * Busca igual que la ventana de temas del panel: por el título, sin exigir
 * tildes, y —sólo si ningún título responde— en la descripción. Los otros dos
 * trimestres se piden en cuanto se escribe, y salen aparte y rotulados.
 */
export default function SelectorContenido({ open, onClose, contexto, valorId, onElegir }) {
  const { contenidos: crudos, loading } = useContenidos(open ? contexto : null)
  // Igual que en la ventana de temas: en BTH y CEA el módulo se abre en los
  // temas que lleva dentro.
  const contenidos = useMemo(
    () => expandirModulos(crudos, contexto?.nivel),
    [crudos, contexto?.nivel],
  )
  const [busqueda, setBusqueda] = useState('')
  const hayBusqueda = busqueda.trim().length > 0

  const { porTitulo, rescatados } = useMemo(
    () => buscarEnCatalogo(contenidos, busqueda),
    [contenidos, busqueda],
  )
  const terminos = useMemo(() => terminosDe(busqueda), [busqueda])

  // Los otros dos trimestres, sólo cuando se busca: quien no busca no paga la
  // consulta, y la lista por defecto sigue siendo la del trimestre que toca.
  const otrosTrimestres = [1, 2, 3].filter((t) => t !== Number(contexto?.trimestre))
  const { contenidos: deOtros, loading: buscandoEnOtros } = useContenidos(
    open && hayBusqueda ? { ...contexto, trimestre: otrosTrimestres } : null,
  )
  const enOtrosTrimestres = useMemo(() => {
    const yaEstan = new Set(contenidos.map((c) => c.id))
    const encontrados = buscarEnCatalogo(
      deOtros.filter((c) => !yaEstan.has(c.id)),
      busqueda,
    )
    return [...encontrados.porTitulo, ...encontrados.rescatados]
  }, [deOtros, contenidos, busqueda])

  if (!open) return null

  const tarjeta = (c) => (
    <button
      key={c.id}
      type="button"
      onClick={() => {
        onElegir(c)
        onClose?.()
      }}
      className={`text-left w-full rounded-xl border-2 p-3 transition-colors hover:bg-surface
        ${valorId === c.id ? 'border-primary bg-primary/5' : 'border-border bg-card'}`}
    >
      <div className="flex flex-wrap items-center gap-2">
        {c.semana_sugerida && (
          <span className="text-[10px] uppercase tracking-wide text-primary font-semibold">
            Semana sugerida: {c.semana_sugerida}
          </span>
        )}
        {/* Traer contenido de otro trimestre tiene que verse: el PDC se entrega
            a la dirección. */}
        {c.trimestre != null && Number(c.trimestre) !== Number(contexto?.trimestre) && (
          <span className="rounded bg-amber-100 px-1.5 py-0.5 text-[10px] font-semibold text-amber-700">
            T{c.trimestre}
          </span>
        )}
      </div>
      <h3 className="font-semibold text-sm text-slate-900 mt-0.5">
        <Resaltado texto={c.titulo} terminos={terminos} />
      </h3>
      {c.descripcion && (
        <p className="text-xs text-slate-600 mt-1 leading-snug">
          <Resaltado texto={c.descripcion} terminos={terminos} />
        </p>
      )}
      {c.eje_articulador && (
        <p className="text-[11px] text-slate-500 mt-1.5">🧭 {c.eje_articulador}</p>
      )}
    </button>
  )

  const nada = porTitulo.length === 0 && rescatados.length === 0 && enOtrosTrimestres.length === 0

  return (
    <Modal open={open} onClose={onClose} title="Elige el contenido">
      <div className="max-h-[60vh] overflow-y-auto -mx-1 px-1">
        {loading ? (
          <div className="grid gap-2">
            {[1, 2, 3].map((i) => (
              <div key={i} className="h-20 rounded-xl bg-slate-100 animate-pulse" />
            ))}
          </div>
        ) : contenidos.length === 0 ? (
          <p className="text-sm text-slate-500 italic text-center py-6">
            El catálogo todavía no tiene contenidos para este contexto. Próximamente.
          </p>
        ) : (
          <div className="space-y-2">
            {contenidos.length > 5 && (
              <CampoBusqueda
                className="mb-1"
                valor={busqueda}
                onCambiar={setBusqueda}
                etiqueta="Buscar un contenido"
                placeholder="Buscar un contenido…"
                ayuda={`${contenidos.length} contenidos · busca por el título, sin tildes`}
                resultado={
                  hayBusqueda
                    ? `${porTitulo.length} de ${contenidos.length}` +
                      (enOtrosTrimestres.length > 0
                        ? ` · ${enOtrosTrimestres.length} en otros trimestres`
                        : '')
                    : ''
                }
              />
            )}

            {porTitulo.map(tarjeta)}

            {rescatados.length > 0 && (
              <>
                <p className="px-1 pt-2 text-[11px] font-medium text-slate-500">
                  Ningún título dice «{busqueda.trim()}»,{' '}
                  {rescatados.length === 1 ? 'pero éste lo menciona' : 'pero éstos lo mencionan'} en
                  su descripción:
                </p>
                {rescatados.map(tarjeta)}
              </>
            )}

            {buscandoEnOtros && (
              <p className="px-1 pt-2 text-[11px] text-slate-400">
                Buscando también en los otros trimestres…
              </p>
            )}

            {enOtrosTrimestres.length > 0 && (
              <>
                <p className="px-1 pt-2 text-[11px] font-medium text-slate-500">
                  También en otros trimestres ({enOtrosTrimestres.length}):
                </p>
                {enOtrosTrimestres.map(tarjeta)}
              </>
            )}

            {hayBusqueda && nada && !buscandoEnOtros && (
              <p className="py-6 text-center text-sm text-slate-500">
                Ningún contenido dice «{busqueda.trim()}», en ninguno de los tres trimestres.
                Prueba con una palabra sola.
              </p>
            )}
          </div>
        )}
      </div>
    </Modal>
  )
}
