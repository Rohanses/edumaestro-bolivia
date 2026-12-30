import { useContext, useEffect, useId } from 'react'
import { Buho } from '../buho/Buho.jsx'
import { EstiloBuho } from './estiloBuho.js'

const ANCHO_POR_SIZE = {
  sm: 'max-w-sm',
  md: 'max-w-md',
  lg: 'max-w-2xl',
  xl: 'max-w-5xl',
  // Para la vista previa del PDC: la hoja va apaisada y en 5xl obligaba a
  // desplazarse en horizontal para ver una tabla que en el papel entra.
  full: 'max-w-[95vw]',
}

/**
 * `buho`: el panel con el estilo «Conversación con el búho» (fondo violeta a
 * durazno, el título lo dice el búho en su burbuja). Sin blur: en un Android de
 * gama media el backdrop-filter de `glass` sobre una hoja entera se nota.
 */
export default function Modal({
  open,
  onClose,
  title,
  children,
  footer,
  size = 'md',
  buho: buhoPedido,
}) {
  const tituloId = useId()
  const enPantallaBuho = useContext(EstiloBuho)
  const buho = buhoPedido ?? enPantallaBuho

  useEffect(() => {
    if (!open) return
    const onEsc = (e) => e.key === 'Escape' && onClose?.()
    document.addEventListener('keydown', onEsc)
    document.body.style.overflow = 'hidden'
    return () => {
      document.removeEventListener('keydown', onEsc)
      document.body.style.overflow = ''
    }
  }, [open, onClose])

  if (!open) return null

  return (
    // `items-start` en movil y centrado desde `sm`: un panel mas alto que la
    // pantalla y centrado se desborda por ARRIBA y por ABAJO a la vez, y como el
    // useEffect deja el body en `overflow:hidden` no habia forma de alcanzar lo
    // que quedaba fuera. En la vista previa eso escondia el boton de descargar.
    <div className="fixed inset-0 z-50 flex items-start justify-center overflow-y-auto p-4 sm:items-center">
      {/* Fondo: hermano del panel (no su contenedor), así el clic para cerrar no
          necesita stopPropagation. Va aria-hidden porque es decorativo: quien usa
          teclado o lector de pantalla cierra con Escape (ver useEffect) o con el
          botón «Cerrar». */}
      <div
        className="absolute inset-0 bg-black/40 backdrop-blur-sm"
        onClick={onClose}
        aria-hidden="true"
      />
      {/* `dvh` y no `vh`: en el navegador movil la barra de direcciones entra y
          sale al desplazarse, y con `vh` el panel cambia de alto en pleno gesto
          —era lo que hacia «desaparecer» el boton de volver al editor—. */}
      <div
        role="dialog"
        aria-modal="true"
        aria-labelledby={title ? tituloId : undefined}
        className={`${buho ? 'chat-buho rounded-[28px]' : 'glass glass-strong rounded-2xl'} animar-entrada relative flex max-h-[calc(100dvh-2rem)] w-full flex-col ${ANCHO_POR_SIZE[size] ?? ANCHO_POR_SIZE.md}`}
      >
        <div
          className={`flex items-start justify-between ${buho ? 'gap-2 p-4 pb-3 sm:p-6 sm:pb-4' : 'p-6 pb-4'}`}
        >
          {title && buho && (
            <div className="flex min-w-0 items-end gap-2">
              <Buho tamano={40} />
              <h2
                id={tituloId}
                className="burbuja-del-buho buho-tinta min-w-0 px-4 py-2.5 text-[17px] font-extrabold leading-snug"
              >
                {title}
              </h2>
            </div>
          )}
          {title && !buho && (
            <h2 id={tituloId} className="text-lg font-semibold text-slate-900">
              {title}
            </h2>
          )}
          <button
            type="button"
            onClick={onClose}
            className="ml-auto rounded-lg p-1 text-slate-400 hover:bg-slate-100 hover:text-slate-600"
            aria-label="Cerrar"
          >
            <svg
              className="h-5 w-5"
              fill="none"
              viewBox="0 0 24 24"
              stroke="currentColor"
              strokeWidth={2}
            >
              <path strokeLinecap="round" strokeLinejoin="round" d="M6 18 18 6M6 6l12 12" />
            </svg>
          </button>
        </div>
        {/* El cuerpo es lo unico que se desplaza: asi el `footer` —las acciones—
            se queda SIEMPRE a la vista, que es lo que en movil no ocurria. */}
        <div
          className={`min-h-0 flex-1 overflow-y-auto ${buho ? 'px-3 sm:px-6' : 'px-6'} ${footer ? '' : 'pb-6'}`}
        >
          {children}
        </div>
        {footer && (
          <div
            className={`shrink-0 ${buho ? 'px-4 py-3 sm:px-6 sm:py-4' : 'border-t border-border px-6 py-4'}`}
          >
            {footer}
          </div>
        )}
      </div>
    </div>
  )
}
