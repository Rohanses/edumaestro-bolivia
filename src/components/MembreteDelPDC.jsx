import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { llevaMembrete, obtenerIdentidad } from '../lib/identidadInstitucional.js'

/**
 * Debajo de «Descargar mi PDC»: si el maestro ya configuró su membrete, la
 * casilla para quitarlo SÓLO de este PDC (lo guardado no cambia); si no, el
 * camino corto al Perfil para agregar el escudo de su colegio.
 */
export default function MembreteDelPDC({
  sinMembrete,
  onCambiar,
  documentos = null,
  onDocumentos,
}) {
  const [estado, setEstado] = useState('cargando')
  const [dePerfil, setDePerfil] = useState('bn')

  useEffect(() => {
    let vivo = true
    obtenerIdentidad()
      .then((i) => {
        if (!vivo) return
        setEstado(llevaMembrete(i) ? (i?.imagenes?.ue ? 'con' : 'bolivia') : 'sin')
        setDePerfil(i?.documentos === 'color' ? 'color' : 'bn')
      })
      .catch(() => vivo && setEstado('sin'))
    return () => {
      vivo = false
    }
  }, [])

  if (estado === 'cargando') return null
  // Blanco y negro o a color, a la vista al descargar (pedido del usuario,
  // 16-11-2026: «¿dónde elijo si descargarlo a color?»). Parte de lo elegido en
  // Perfil y vale sólo para este PDC.
  const elegido = documentos ?? dePerfil
  const tinta = onDocumentos ? (
    <div
      className="flex items-center justify-center gap-1.5 px-1 text-xs"
      role="group"
      aria-label="Color del PDC"
    >
      {[
        { id: 'bn', nombre: 'Blanco y negro' },
        { id: 'color', nombre: 'A color' },
      ].map((o) => (
        <button
          key={o.id}
          type="button"
          aria-pressed={elegido === o.id}
          onClick={() => onDocumentos(o.id)}
          className={`rounded-full border px-3 py-1 font-semibold ${elegido === o.id ? 'border-primary bg-primary/10 text-primary' : 'border-border bg-card text-slate-600'}`}
        >
          {o.nombre}
        </button>
      ))}
    </div>
  ) : null
  if (estado === 'sin')
    return (
      <div className="space-y-1.5">
        {tinta}
        <Link
          to="/perfil#identidad"
          className="block px-1 text-center text-xs font-medium text-primary hover:underline"
        >
          🏫 Agrega el escudo de tu colegio a tus PDC
        </Link>
      </div>
    )
  const casilla = (
    <label className="flex cursor-pointer items-center justify-center gap-2 px-1 text-xs text-slate-600">
      <input
        type="checkbox"
        checked={!sinMembrete}
        onChange={(e) => onCambiar(!e.target.checked)}
        className="h-4 w-4 accent-[var(--color-primary)]"
      />
      Con membrete y marca de agua
    </label>
  )
  // Con sólo el escudo de Bolivia (viene incluido), el camino a subir el del colegio sigue a mano.
  if (estado === 'bolivia')
    return (
      <div className="space-y-1.5">
        {tinta}
        {casilla}
        <Link
          to="/perfil#identidad"
          className="block px-1 text-center text-xs font-medium text-primary hover:underline"
        >
          🏫 Agrega el escudo de tu colegio
        </Link>
      </div>
    )
  return (
    <div className="space-y-1.5">
      {tinta}
      {casilla}
    </div>
  )
}
