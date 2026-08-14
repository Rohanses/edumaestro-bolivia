import { Link } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { PASOS_PERFIL, progresoDe } from '../lib/perfil.js'

/**
 * Medidor «Perfil X% completo»: muestra qué falta por llenar con un empujón
 * concreto (la lógica vive en lib/perfil.js).
 *
 * `compacto`: versión de una línea para el Inicio. Se OCULTA cuando el perfil
 * ya está completo, para no ocupar espacio con un mensaje sin acción.
 */
export default function ProgresoPerfil({ compacto = false }) {
  const { profile } = useAuth()
  const { porcentaje, faltan } = progresoDe(profile)
  const completo = faltan.length === 0

  if (compacto) {
    if (completo) return null
    return (
      <Link
        to="/perfil"
        className="flex items-center gap-3 rounded-2xl border border-border bg-card p-3 transition-colors hover:border-primary/50"
      >
        <div className="min-w-0 flex-1">
          <p className="text-xs font-medium text-slate-700">
            Perfil {porcentaje}% completo ·{' '}
            <span className="font-normal text-slate-500">{faltan[0].etiqueta}</span>
          </p>
          <div className="mt-1.5 h-1.5 w-full overflow-hidden rounded-full bg-surface">
            <div
              className="h-1.5 rounded-full bg-primary transition-all"
              style={{ width: `${porcentaje}%` }}
            />
          </div>
        </div>
        <span className="shrink-0 text-xs font-medium text-primary">Completar →</span>
      </Link>
    )
  }

  return (
    <div className="rounded-2xl border border-border bg-card p-4">
      <div className="mb-2 flex items-center justify-between gap-2">
        <p className="text-sm font-semibold text-slate-700">
          {completo ? '🎉 Perfil completo' : `Perfil ${porcentaje}% completo`}
        </p>
        <span className="text-xs text-slate-400">
          {PASOS_PERFIL.length - faltan.length}/{PASOS_PERFIL.length}
        </span>
      </div>
      <div className="h-2 w-full overflow-hidden rounded-full bg-surface">
        <div
          className="h-2 rounded-full bg-primary transition-all"
          style={{ width: `${porcentaje}%` }}
        />
      </div>
      {completo ? (
        <p className="mt-2 text-xs text-slate-500">
          Todo listo: tus datos se completan solos al crear un PDC.
        </p>
      ) : (
        <ul className="mt-2 space-y-1">
          {faltan.map((p) => (
            <li key={p.key} className="flex items-start gap-2 text-xs text-slate-600">
              <span aria-hidden="true">○</span>
              {p.etiqueta}
            </li>
          ))}
        </ul>
      )}
    </div>
  )
}
