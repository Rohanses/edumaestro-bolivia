import { useEffect, useId } from 'react'

const ANCHO_POR_SIZE = {
  sm: 'max-w-sm',
  md: 'max-w-md',
  lg: 'max-w-2xl',
  xl: 'max-w-5xl',
  // Para la vista previa del PDC: la hoja va apaisada y en 5xl obligaba a
  // desplazarse en horizontal para ver una tabla que en el papel entra.
  full: 'max-w-[95vw]',
}

export default function Modal({ open, onClose, title, children, size = 'md' }) {
  const tituloId = useId()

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
    <div className="fixed inset-0 z-50 flex items-center justify-center p-4">
      {/* Fondo: hermano del panel (no su contenedor), así el clic para cerrar no
          necesita stopPropagation. Va aria-hidden porque es decorativo: quien usa
          teclado o lector de pantalla cierra con Escape (ver useEffect) o con el
          botón «Cerrar». */}
      <div
        className="absolute inset-0 bg-black/40 backdrop-blur-sm"
        onClick={onClose}
        aria-hidden="true"
      />
      <div
        role="dialog"
        aria-modal="true"
        aria-labelledby={title ? tituloId : undefined}
        className={`glass glass-strong animar-entrada relative w-full ${ANCHO_POR_SIZE[size] ?? ANCHO_POR_SIZE.md} rounded-2xl p-6`}
      >
        <div className="flex items-start justify-between mb-4">
          {title && (
            <h2 id={tituloId} className="text-lg font-semibold text-slate-900">
              {title}
            </h2>
          )}
          <button
            type="button"
            onClick={onClose}
            className="rounded-lg p-1 text-slate-400 hover:bg-slate-100 hover:text-slate-600"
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
        {children}
      </div>
    </div>
  )
}
