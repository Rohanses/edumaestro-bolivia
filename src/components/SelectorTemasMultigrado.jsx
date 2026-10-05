import { useMemo, useState } from 'react'
import Modal from './ui/Modal.jsx'
import Button from './ui/Button.jsx'
import CampoBusqueda from './ui/CampoBusqueda.jsx'
import Resaltado from './ui/Resaltado.jsx'
import { buscarEnCatalogo, terminosDe } from '../lib/buscarTemas.js'
import { MAX_TEMAS } from '../lib/temasSugeridos.js'

/**
 * Elegir los temas de UN área en UN año del aula multigrado (05-10-2026).
 *
 * Como en el PDC regular: la sugerencia se SEÑALA pero no se impone, se acepta
 * de un toque, y el buscador encuentra el tema por su nombre o por lo que dice
 * su descripción (donde vive el vocabulario de la norma).
 */
export default function SelectorTemasMultigrado({
  abierto,
  area,
  anio,
  contenidos = [],
  elegidos = [],
  sugeridos = [],
  onGuardar,
  onCerrar,
}) {
  const [marcados, setMarcados] = useState(() => elegidos.map((t) => t.id))
  const [busqueda, setBusqueda] = useState('')
  const { porTitulo, rescatados } = useMemo(
    () => buscarEnCatalogo(contenidos, busqueda),
    [contenidos, busqueda],
  )
  const terminos = useMemo(() => terminosDe(busqueda), [busqueda])
  const idsSugeridos = new Set(sugeridos.map((c) => c.id))

  const alternar = (id) =>
    setMarcados((m) =>
      m.includes(id) ? m.filter((x) => x !== id) : m.length >= MAX_TEMAS ? m : [...m, id],
    )
  // En el orden del catálogo, que es el orden en que se enseñan.
  const guardar = (ids) => onGuardar(contenidos.filter((c) => ids.includes(c.id)))

  const fila = (c, rescatado = false) => {
    const activo = marcados.includes(c.id)
    const lleno = !activo && marcados.length >= MAX_TEMAS
    return (
      <li key={c.id}>
        <button
          type="button"
          aria-pressed={activo}
          disabled={lleno}
          onClick={() => alternar(c.id)}
          className={`w-full rounded-xl border p-2.5 text-left text-sm transition-colors disabled:opacity-40 ${
            activo
              ? 'border-primary bg-primary/10'
              : 'border-border bg-card hover:border-primary/50'
          }`}
        >
          <span className="flex items-start gap-2">
            <span aria-hidden="true">{activo ? '☑' : '☐'}</span>
            <span className="min-w-0">
              <Resaltado
                texto={c.titulo}
                terminos={terminos}
                className="font-medium text-slate-800"
              />
              {idsSugeridos.has(c.id) && !activo ? (
                <span className="ml-1.5 rounded-full bg-primary/10 px-1.5 py-0.5 text-[10px] font-semibold text-primary">
                  sugerido
                </span>
              ) : null}
              {c.semana ? (
                <span className="ml-1.5 text-[11px] text-slate-500">semana {c.semana}</span>
              ) : null}
              {rescatado && c.descripcion ? (
                <Resaltado
                  texto={c.descripcion}
                  terminos={terminos}
                  className="mt-0.5 block text-xs text-slate-500"
                />
              ) : null}
            </span>
          </span>
        </button>
      </li>
    )
  }

  return (
    <Modal
      open={abierto}
      onClose={onCerrar}
      title={`${area} · ${anio}`}
      size="lg"
      footer={
        <div className="flex flex-wrap justify-end gap-2">
          <Button variant="secondary" onClick={onCerrar}>
            Cancelar
          </Button>
          <Button onClick={() => guardar(marcados)} disabled={marcados.length === 0}>
            Usar estos {marcados.length}
          </Button>
        </div>
      }
    >
      <div className="flex max-h-[65vh] flex-col gap-3">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <p className="text-sm text-slate-600">
            Elige de 1 a {MAX_TEMAS} temas —{' '}
            <strong>
              {marcados.length}/{MAX_TEMAS}
            </strong>
          </p>
          {sugeridos.length > 0 && (
            <button
              type="button"
              onClick={() => setMarcados(sugeridos.map((c) => c.id))}
              className="rounded-lg border border-primary/40 px-2.5 py-1.5 text-xs font-semibold text-primary hover:bg-primary/10"
            >
              Marcar los {sugeridos.length} sugeridos
            </button>
          )}
        </div>
        {contenidos.length > 6 && (
          <CampoBusqueda
            valor={busqueda}
            onCambiar={setBusqueda}
            etiqueta={`Buscar en ${area} de ${anio}`}
            placeholder="Escribe parte del tema…"
          />
        )}
        <ul className="space-y-1.5 overflow-y-auto pr-1">
          {porTitulo.map((c) => fila(c))}
          {rescatados.length > 0 && (
            <li className="pt-1 text-xs font-semibold text-slate-500">
              Lo mencionan en su descripción:
            </li>
          )}
          {rescatados.map((c) => fila(c, true))}
          {contenidos.length === 0 && (
            <li className="rounded-xl bg-surface p-3 text-sm text-slate-600">
              El catálogo todavía no tiene temas de {area} para {anio} en este trimestre. Puedes
              escribirlos a mano en el plan.
            </li>
          )}
        </ul>
      </div>
    </Modal>
  )
}
