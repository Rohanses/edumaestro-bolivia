import { useCarga } from '../hooks/useCarga.js'
import { urlComprobante } from '../lib/adminQueries.js'

/**
 * La foto del comprobante, en chico, dentro de la tarjeta. Antes había que
 * tocar «Ver comprobante» para saber qué subió el maestro o la familia; ahora
 * se ve de un vistazo y un toque la abre grande.
 *
 * La foto está en un bucket privado: se pide una URL firmada (10 min) por
 * tarjeta. Si falla, queda el enlace de siempre.
 */
export default function MiniaturaComprobante({ path, onAbrir }) {
  const { data: url, error } = useCarga(path ? `miniatura-comprobante:${path}` : null, () =>
    urlComprobante(path),
  )
  if (!path) return null

  const abrir = () => onAbrir(url ?? null)

  if (error) {
    return (
      <button
        type="button"
        onClick={abrir}
        className="text-xs font-medium text-primary hover:underline"
      >
        Ver comprobante
      </button>
    )
  }

  return (
    <button
      type="button"
      onClick={abrir}
      aria-label="Ver comprobante en grande"
      className="block w-full overflow-hidden rounded-xl border border-border bg-surface"
    >
      {url ? (
        <img
          src={url}
          alt="Comprobante"
          loading="lazy"
          className="h-40 w-full object-cover object-top"
        />
      ) : (
        <div className="h-40 w-full animate-pulse bg-slate-100" />
      )}
      <span className="block py-1 text-center text-xs font-medium text-primary">
        Toca para verlo en grande
      </span>
    </button>
  )
}
