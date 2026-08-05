import { createContext, useContext } from 'react'

// Contexto de la guía en vivo. Separado del Provider (useTour.jsx) para que ese
// archivo exporte SÓLO el componente y no dispare react-refresh/only-export.
export const TourContext = createContext(null)

export function useTour() {
  const ctx = useContext(TourContext)
  if (!ctx) throw new Error('useTour debe usarse dentro de <TourProvider>')
  return ctx
}
