import { useEffect, useState } from 'react'
import { useAuth } from '../hooks/useAuth.js'
import { fetchConfigPago, fetchMiComprobante, subirComprobante } from '../lib/pagosQueries.js'
import { planVigente, formatoFecha } from '../lib/planes.js'
import Card from './ui/Card.jsx'
import Input from './ui/Input.jsx'
import Button from './ui/Button.jsx'
import Badge from './ui/Badge.jsx'
import { useToast } from './ui/Toast.jsx'

const ESTADO_BADGE = {
  pendiente: { variant: 'amber', texto: 'En revisión' },
  aprobado: { variant: 'green', texto: 'Aprobado' },
  rechazado: { variant: 'gray', texto: 'Rechazado' },
}

const TEXTAREA_CLS =
  'w-full rounded-xl border border-border bg-card px-3.5 py-2.5 text-sm text-slate-800 ' +
  'placeholder:text-slate-400 resize-y focus:outline-none focus:ring-2 focus:ring-primary/40 focus:border-primary'

// Flujo de pago del docente: ve el QR, sube el comprobante y consulta su estado.
export default function HazteProCard() {
  const { profile } = useAuth()
  const { toast } = useToast()
  const [cfg, setCfg] = useState(null)
  const [mio, setMio] = useState(undefined) // undefined = cargando, null = ninguno
  const [meses, setMeses] = useState(1)
  const [nota, setNota] = useState('')
  const [file, setFile] = useState(null)
  const [enviando, setEnviando] = useState(false)
  const [error, setError] = useState('')

  const cargar = () => {
    fetchMiComprobante()
      .then((d) => setMio(d ?? null))
      .catch((e) => setError(e.message))
  }

  useEffect(() => {
    fetchConfigPago()
      .then(setCfg)
      .catch((e) => setError(e.message))
    cargar()
  }, [])

  const esProVigente = planVigente(profile) && profile?.plan === 'pro'

  const enviar = async (e) => {
    e.preventDefault()
    if (!file) {
      setError('Adjunta la foto del comprobante.')
      return
    }
    setError('')
    setEnviando(true)
    try {
      await subirComprobante({
        file,
        meses: Number(meses),
        monto: cfg ? cfg.precioMes * Number(meses) : null,
        nota,
      })
      toast('Comprobante enviado. Lo revisaremos pronto.')
      setFile(null)
      setNota('')
      cargar()
    } catch (err) {
      setError(err.message)
    } finally {
      setEnviando(false)
    }
  }

  if (error && !cfg) return <Card className="p-5 text-sm text-danger">Error: {error}</Card>
  if (!cfg) return <Card className="p-5 text-sm text-slate-500">Cargando…</Card>

  const enRevision = mio?.estado === 'pendiente'

  return (
    <Card className="p-5 space-y-4">
      <div className="flex items-center justify-between">
        <h2 className="text-sm font-semibold text-slate-700">
          {esProVigente ? 'Renovar plan Pro' : 'Pásate a Pro'}
        </h2>
        <Badge variant="amber">Bs. {cfg.precioMes}/mes</Badge>
      </div>

      {esProVigente && profile?.plan_vence && (
        <p className="rounded-xl bg-success/10 px-3 py-2 text-sm text-success">
          Tu plan Pro está activo hasta el <strong>{formatoFecha(profile.plan_vence)}</strong>.
        </p>
      )}

      {/* Estado del último comprobante */}
      {mio && (
        <div className="rounded-xl border border-border bg-surface p-3 text-sm">
          <div className="flex items-center justify-between">
            <span className="text-slate-600">
              Solicitud de {mio.meses} mes(es) · {formatoFecha(mio.created_at?.slice(0, 10))}
            </span>
            <Badge variant={ESTADO_BADGE[mio.estado]?.variant ?? 'gray'}>
              {ESTADO_BADGE[mio.estado]?.texto ?? mio.estado}
            </Badge>
          </div>
          {mio.estado === 'rechazado' && mio.motivo_rechazo && (
            <p className="mt-1 text-xs text-danger">{mio.motivo_rechazo}</p>
          )}
        </div>
      )}

      {enRevision ? (
        <p className="text-sm text-slate-500">
          Tu comprobante está en revisión. Te activaremos el plan Pro apenas verifiquemos el pago.
        </p>
      ) : (
        <>
          {cfg.instrucciones && <p className="text-sm text-slate-600">{cfg.instrucciones}</p>}

          {cfg.qrUrl ? (
            <img
              src={cfg.qrUrl}
              alt="QR de pago"
              className="mx-auto h-48 w-48 rounded-xl border border-border object-contain"
            />
          ) : (
            <p className="text-sm text-slate-400 italic">
              El QR de pago aún no está disponible. Inténtalo más tarde.
            </p>
          )}

          <form onSubmit={enviar} className="space-y-3">
            <Input
              label="¿Cuántos meses pagaste?"
              name="meses"
              type="number"
              min={1}
              max={12}
              value={meses}
              onChange={(e) => setMeses(e.target.value)}
            />
            <p className="text-xs text-slate-500">
              Total a pagar: <strong>Bs. {cfg.precioMes * Number(meses || 0)}</strong>
            </p>
            <label className="block">
              <span className="text-sm font-medium text-slate-700">Foto del comprobante</span>
              <input
                type="file"
                accept="image/*"
                onChange={(e) => setFile(e.target.files?.[0] ?? null)}
                className="mt-1 block w-full text-sm text-slate-600 file:mr-3 file:rounded-lg file:border-0 file:bg-primary file:px-3 file:py-1.5 file:text-white"
              />
            </label>
            <div>
              <label className="block text-sm font-medium text-slate-700 mb-1.5">
                Nota (opcional)
              </label>
              <textarea
                className={TEXTAREA_CLS}
                rows={2}
                value={nota}
                onChange={(e) => setNota(e.target.value)}
                placeholder="Ej: pagué desde otra cuenta a nombre de…"
              />
            </div>
            {error && <p className="text-sm text-danger">{error}</p>}
            <Button type="submit" className="w-full" loading={enviando}>
              Enviar comprobante
            </Button>
          </form>
        </>
      )}
    </Card>
  )
}
