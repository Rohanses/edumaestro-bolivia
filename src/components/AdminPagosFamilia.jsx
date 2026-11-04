import { useState } from 'react'
import Card from './ui/Card.jsx'
import Badge from './ui/Badge.jsx'
import Select from './ui/Select.jsx'
import { useToast } from './ui/Toast.jsx'
import { useCarga } from '../hooks/useCarga.js'
import { fetchPagosFamilia, revisarPagoFamilia, urlComprobante } from '../lib/adminQueries.js'
import { PLANES_PASE } from '../lib/paseFamilia.js'
import MiniaturaComprobante from './MiniaturaComprobante.jsx'

const fecha = (iso) =>
  iso
    ? new Date(iso).toLocaleDateString('es-BO', { day: 'numeric', month: 'short', year: 'numeric' })
    : '—'

/**
 * Comprobantes del Pase familia (por hijo, Bs 5 la semana / Bs 10 el mes).
 *
 * Van aparte de los de los maestros porque no suman créditos: mueven el
 * `pase_hasta` de un hijo. Si se adelantó al subirlo, confirmar no cambia
 * nada y rechazar le quita esos días.
 */
export default function AdminPagosFamilia({ onRevisado = () => {} }) {
  const { toast, confirmar } = useToast()
  const [estado, setEstado] = useState('pendiente')
  const [version, setVersion] = useState(0)
  const [procesando, setProcesando] = useState(null)
  const { data: filas, error } = useCarga(`adm-pagos-familia:${estado}|${version}`, () =>
    fetchPagosFamilia(estado),
  )

  const verFoto = async (path) => {
    try {
      window.open(await urlComprobante(path), '_blank', 'noopener')
    } catch (e) {
      toast(e.message, 'error')
    }
  }

  const revisar = async (p, aprobar) => {
    if (!aprobar) {
      const ok = await confirmar({
        titulo: 'Rechazar pago del Pase familia',
        mensaje: p.adelantado
          ? `Se le quitan a ${p.hijo} los ${PLANES_PASE[p.plan]?.dias} días que se activaron al subirlo.`
          : '¿Rechazar este comprobante?',
        textoConfirmar: 'Rechazar',
        peligro: true,
      })
      if (!ok) return
    }
    setProcesando(p.id)
    try {
      await revisarPagoFamilia(p.id, aprobar)
      toast(aprobar ? 'Pago confirmado' : 'Pago rechazado')
      setVersion((v) => v + 1)
      onRevisado()
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setProcesando(null)
    }
  }

  if (error) {
    return (
      <Card className="p-4 text-sm text-slate-500">
        Los pagos de familias todavía no están disponibles ({error.message}).
      </Card>
    )
  }

  return (
    <div className="space-y-3">
      <Select
        label=""
        name="estado-familia"
        value={estado}
        onChange={(e) => setEstado(e.target.value)}
      >
        <option value="pendiente">Pendientes</option>
        <option value="aprobado">Confirmados</option>
        <option value="rechazado">Rechazados</option>
      </Select>
      {!filas ? (
        <Card className="p-4 text-sm text-slate-500">Cargando…</Card>
      ) : filas.length === 0 ? (
        <Card className="p-6 text-center text-sm text-slate-500">
          {estado === 'pendiente' ? '✅ Sin pagos de familias pendientes.' : 'Nada por aquí.'}
        </Card>
      ) : (
        filas.map((p) => (
          <Card key={p.id} className="space-y-2 p-4">
            <div className="flex items-start justify-between gap-3">
              <div className="min-w-0">
                <p className="truncate text-sm font-semibold text-slate-800">
                  {p.padre || 'Sin nombre'}
                </p>
                <p className="truncate text-xs text-slate-500">{p.email}</p>
              </div>
              <Badge variant="blue" className="shrink-0">
                {PLANES_PASE[p.plan]?.nombre ?? p.plan} · Bs. {p.monto}
              </Badge>
            </div>
            <p className="text-xs text-slate-600">
              Para <strong>{p.hijo}</strong> ({p.curso}) · pase hasta {fecha(p.pase_hasta)}
            </p>
            <div className="flex flex-wrap items-center gap-2 text-xs text-slate-400">
              <span>{fecha(p.creado)}</span>
            </div>
            <MiniaturaComprobante
              path={p.imagen_path}
              onAbrir={(url) =>
                url ? window.open(url, '_blank', 'noopener') : verFoto(p.imagen_path)
              }
            />
            {estado === 'pendiente' && p.adelantado ? (
              <p className="text-xs text-slate-600">Ya se activó al subirlo.</p>
            ) : null}
            {estado === 'pendiente' ? (
              <div className="flex gap-2 pt-1">
                <button
                  type="button"
                  disabled={procesando === p.id}
                  onClick={() => revisar(p, false)}
                  className="flex-1 rounded-xl border border-border py-2 text-sm font-medium text-danger disabled:opacity-60"
                >
                  Rechazar
                </button>
                <button
                  type="button"
                  disabled={procesando === p.id}
                  onClick={() => revisar(p, true)}
                  className="flex-1 rounded-xl bg-primary py-2 text-sm font-medium text-white hover:bg-primary-dark disabled:opacity-60"
                >
                  {procesando === p.id ? '…' : p.adelantado ? 'Confirmar' : 'Aprobar y activar'}
                </button>
              </div>
            ) : null}
          </Card>
        ))
      )}
    </div>
  )
}
