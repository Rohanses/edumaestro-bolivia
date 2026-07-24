import { createContext, useCallback, useContext, useState } from 'react'
import Modal from './Modal.jsx'
import Button from './Button.jsx'

// Sistema de feedback integrado al diseño: toasts (notificaciones autodescartables)
// y un confirmar() basado en promesa que reemplaza al confirm() nativo del navegador.
const ToastContext = createContext(null)

const ESTILO = {
  exito: 'text-success',
  error: 'text-danger',
  info: 'text-slate-700',
}

let idSeq = 0

export function ToastProvider({ children }) {
  const [toasts, setToasts] = useState([])
  const [confirmState, setConfirmState] = useState(null)

  const quitar = useCallback((id) => setToasts((t) => t.filter((x) => x.id !== id)), [])

  const toast = useCallback(
    (mensaje, tipo = 'exito') => {
      const id = ++idSeq
      setToasts((t) => [...t, { id, mensaje, tipo }])
      setTimeout(() => quitar(id), 3500)
    },
    [quitar],
  )

  // Devuelve una promesa que resuelve true/false según el botón elegido.
  const confirmar = useCallback(
    (opciones) => new Promise((resolve) => setConfirmState({ ...opciones, resolve })),
    [],
  )

  const cerrarConfirm = (valor) => {
    if (confirmState) confirmState.resolve(valor)
    setConfirmState(null)
  }

  return (
    <ToastContext.Provider value={{ toast, confirmar }}>
      {children}

      {/* Modal de confirmación (reemplaza confirm() nativo) */}
      <Modal
        open={!!confirmState}
        onClose={() => cerrarConfirm(false)}
        title={confirmState?.titulo || 'Confirmar'}
        size="sm"
      >
        <p className="text-sm text-slate-600 whitespace-pre-line">{confirmState?.mensaje}</p>
        <div className="mt-5 flex justify-end gap-2">
          <Button variant="secondary" onClick={() => cerrarConfirm(false)}>
            {confirmState?.textoCancelar || 'Cancelar'}
          </Button>
          <Button
            variant={confirmState?.peligro ? 'danger' : 'primary'}
            onClick={() => cerrarConfirm(true)}
          >
            {confirmState?.textoConfirmar || 'Confirmar'}
          </Button>
        </div>
      </Modal>

      {/* Pila de toasts */}
      <div className="pointer-events-none fixed inset-x-0 bottom-20 z-[60] flex flex-col items-center gap-2 px-4 md:bottom-6">
        {toasts.map((t) => (
          // El contenedor conserva role="status" para que el lector de pantalla
          // anuncie el mensaje; descartar es un atajo (además se cierra solo a los
          // 3,5 s), así que va en un <button> real y funciona con teclado.
          <div
            key={t.id}
            role="status"
            className={`glass animar-entrada pointer-events-auto w-full max-w-sm rounded-xl text-sm font-medium ${ESTILO[t.tipo] ?? ESTILO.info}`}
          >
            <button
              type="button"
              onClick={() => quitar(t.id)}
              aria-label={`Descartar aviso: ${t.mensaje}`}
              className="w-full cursor-pointer rounded-xl px-4 py-3 text-left"
            >
              {t.mensaje}
            </button>
          </div>
        ))}
      </div>
    </ToastContext.Provider>
  )
}

// Hook de feedback. Devuelve { toast(mensaje, tipo), confirmar(opciones) }.
export function useToast() {
  return useContext(ToastContext) ?? { toast: () => {}, confirmar: async () => false }
}
