import { useEffect, useId, useState } from 'react'
import { useAuth } from '../hooks/useAuth.js'
import { fetchConfigPago, fetchMiComprobante, subirComprobante } from '../lib/pagosQueries.js'
import {
  CREDITOS_POR_PAQUETE,
  creditosDe,
  esIlimitado,
  formatoFecha,
} from '../lib/planes.js'
import { hrefContactoAdmin } from '../constants/legal.js'
import { fetchMisReferidos, enlaceReferido, mensajeReferido } from '../lib/referidosQueries.js'
import { track } from '../lib/analytics.js'
import Card from '../components/ui/Card.jsx'
import Input from '../components/ui/Input.jsx'
import Button from '../components/ui/Button.jsx'
import Badge from '../components/ui/Badge.jsx'
import { useToast } from '../components/ui/Toast.jsx'

// Lo que compra cada crédito (no prometer features inexistentes).
const BENEFICIOS = [
  '1 crédito = 1 PDC de una materia · 2 créditos hasta 3 materias · 4 como máximo, por completo que sea',
  'Sus evaluaciones, actividades por tema, cuadernillo y re-descargas: GRATIS',
  'Plan sugerido automáticamente desde el catálogo curricular oficial',
  'Adaptaciones curriculares sugeridas según la necesidad educativa',
  'Descarga en Word lista para presentar y compartir por WhatsApp',
  'Tus créditos no vencen nunca: úsalos cuando los necesites',
]

const PASOS_PAGO = [
  { n: 1, texto: 'Escanea el QR con tu app bancaria y paga los paquetes que quieras.' },
  { n: 2, texto: 'Sube aquí la foto del comprobante (o envíala por WhatsApp).' },
  { n: 3, texto: 'Tus créditos entran al instante. Verificamos el pago después.' },
]

const ESTADO_BADGE = {
  // «Pendiente» es el estado del comprobante, no el del saldo: los créditos ya
  // están puestos. Decirle «en revisión» al maestro le haría pensar que todavía
  // no puede usarlos, que es justo lo que se quería quitar de en medio.
  pendiente: { variant: 'green', texto: 'Créditos acreditados' },
  aprobado: { variant: 'green', texto: 'Aprobado' },
  rechazado: { variant: 'gray', texto: 'Rechazado' },
}

const TEXTAREA_CLS =
  'w-full rounded-xl border border-border bg-card px-3.5 py-2.5 text-sm text-slate-800 ' +
  'placeholder:text-slate-400 resize-y focus:outline-none focus:ring-2 focus:ring-primary/40 focus:border-primary'

export default function Suscripcion() {
  const { profile, refreshProfile } = useAuth()
  const { toast } = useToast()
  const idBase = useId()
  const [cfg, setCfg] = useState(null)
  const [mio, setMio] = useState(undefined) // undefined = cargando, null = ninguno
  const [paquetes, setPaquetes] = useState(1)
  const [nota, setNota] = useState('')
  const [file, setFile] = useState(null)
  const [enviando, setEnviando] = useState(false)
  const [descargandoQR, setDescargandoQR] = useState(false)
  const [error, setError] = useState('')
  const [referidos, setReferidos] = useState(null) // {codigo, registrados, premiados}

  const cargarComprobante = () => {
    fetchMiComprobante()
      .then((d) => setMio(d ?? null))
      .catch((e) => setError(e.message))
  }

  useEffect(() => {
    fetchConfigPago()
      .then(setCfg)
      .catch((e) => setError(e.message))
    cargarComprobante()
    // Referidos: si la migración aún no está aplicada, la tarjeta no se muestra.
    fetchMisReferidos()
      .then(setReferidos)
      .catch(() => setReferidos(null))
  }, [])

  const ilimitado = esIlimitado(profile)
  const creditos = creditosDe(profile)
  const enRevision = mio?.estado === 'pendiente'
  const nPaquetes = Math.max(1, Number(paquetes || 1))

  // Descarga la imagen del QR (fetch → blob para forzar la descarga, la URL
  // pública del bucket se abriría en el navegador en vez de descargarse).
  const descargarQR = async () => {
    if (!cfg?.qrUrl || descargandoQR) return
    setDescargandoQR(true)
    try {
      const resp = await fetch(cfg.qrUrl)
      if (!resp.ok) throw new Error('No se pudo obtener el QR')
      const blob = await resp.blob()
      const url = URL.createObjectURL(blob)
      const a = document.createElement('a')
      a.href = url
      a.download = 'QR-pago-PDCFast.png'
      document.body.appendChild(a)
      a.click()
      a.remove()
      URL.revokeObjectURL(url)
      toast('⬇️ QR descargado: ábrelo desde tu app bancaria', 'info')
    } catch {
      toast('No se pudo descargar el QR. Intenta de nuevo.', 'error')
    } finally {
      setDescargandoQR(false)
    }
  }

  const enviar = async (e) => {
    e.preventDefault()
    if (!file) {
      setError('Adjunta la foto del comprobante.')
      return
    }
    setError('')
    setEnviando(true)
    try {
      const saldoAntes = creditosDe(profile)
      await subirComprobante({
        file,
        meses: nPaquetes, // el campo histórico `meses` hoy significa PAQUETES
        monto: cfg ? cfg.precioMes * nPaquetes : null,
        nota,
      })
      // Los créditos entran al subir el comprobante, no al aprobarlo. Pero no
      // SIEMPRE: quien ya tiene otro pendiente, o tuvo uno anulado, pasa por la
      // revisión de antes. Así que se mira el saldo de verdad en vez de
      // prometer algo que en esos casos no ocurriría.
      const perfil = await refreshProfile()
      const sumados = creditosDe(perfil) - saldoAntes
      toast(
        sumados > 0
          ? `✅ ¡Listo! Ya tienes ${sumados} créditos en tu saldo. Puedes seguir ahora mismo.`
          : '✅ Comprobante enviado. Sumaremos tus créditos apenas verifiquemos el pago.',
      )
      track('recarga_enviada', { paquetes: nPaquetes, acreditado: sumados > 0 })
      setFile(null)
      setNota('')
      cargarComprobante()
    } catch (err) {
      setError(err.message)
    } finally {
      setEnviando(false)
    }
  }

  return (
    <div className="max-w-2xl space-y-5">
      <header>
        <h1 className="text-xl font-semibold text-slate-900">Créditos</h1>
        <p className="text-sm text-slate-500">
          Cada PDC nuevo usa entre 1 y 4 créditos según cuántas materias lleve. Recarga cuando
          quieras: tu saldo no vence.
        </p>
      </header>

      {/* Saldo actual */}
      {ilimitado ? (
        <div className="rounded-xl border border-success/40 bg-success/10 px-4 py-3 text-sm text-success">
          Tienes <strong>acceso ilimitado</strong>
          {profile?.plan_vence ? (
            <>
              {' '}
              hasta el <strong>{formatoFecha(profile.plan_vence)}</strong>
            </>
          ) : null}
          . Cuando termine, tus créditos (⚡ {creditos}) quedan disponibles.
        </div>
      ) : (
        <div
          className={`flex items-center justify-between rounded-xl border px-4 py-3 text-sm ${
            creditos > 0
              ? 'border-primary/30 bg-primary/5 text-slate-700'
              : 'border-amber-200 bg-amber-50 text-amber-800'
          }`}
        >
          <span>
            Tu saldo: <strong>⚡ {creditos} crédito{creditos === 1 ? '' : 's'}</strong>
          </span>
          {creditos === 0 && <span className="font-medium">Recarga para seguir generando</span>}
        </div>
      )}

      {/* Aviso del cambio de cobro (2026-08-16). Retirar pasada la gestión:
          para entonces ya nadie recuerda el esquema anterior. */}
      <Card className="border-primary/30 bg-primary/5 p-5">
        <h2 className="mb-2 text-sm font-semibold text-slate-800">
          🆕 Cambió cómo se cobran los créditos
        </h2>
        <p className="mb-3 text-sm text-slate-600">
          Antes cada PDC costaba 1 crédito, llevara una materia o diez. Ahora el costo{' '}
          <strong>depende de cuántas materias armes</strong>, y tiene tope:
        </p>
        <div className="mb-3 overflow-x-auto">
          <table className="w-full min-w-[320px] border-collapse text-sm">
            <thead>
              <tr className="border-b border-border text-left text-slate-500">
                <th className="py-1.5 pr-3 font-medium">Materias del PDC</th>
                <th className="py-1.5 font-medium">Cuesta</th>
              </tr>
            </thead>
            <tbody className="text-slate-700">
              {[
                ['1 materia', '⚡ 1 crédito'],
                ['2 o 3 materias', '⚡ 2 créditos'],
                ['4 o 5 materias', '⚡ 3 créditos'],
                ['6 o más materias', '⚡ 4 créditos (tope)'],
              ].map(([materias, costo]) => (
                <tr key={materias} className="border-b border-border/50 last:border-0">
                  <td className="py-1.5 pr-3">{materias}</td>
                  <td className="py-1.5 font-medium">{costo}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
        <p className="mb-2 text-sm text-slate-600">
          Un plan completo de Primaria con todas sus materias cuesta <strong>4 créditos</strong>, por
          muchas que sean. Antes de guardar siempre te decimos cuánto va a usar.
        </p>
        <p className="text-sm text-slate-600">
          <strong>Te sumamos 3 créditos de regalo</strong> para que el cambio no te deje a mitad de
          camino. Y lo de siempre sigue gratis: evaluaciones, actividades, cuadernillo y volver a
          descargar un PDC que ya guardaste.
        </p>
      </Card>

      {/* Qué compra cada crédito */}
      <Card className="p-5">
        <div className="mb-3 flex items-center justify-between gap-2">
          <h2 className="text-sm font-semibold text-slate-700">¿Cómo funciona?</h2>
          {cfg?.precioMes > 0 && (
            <Badge variant="amber">
              {CREDITOS_POR_PAQUETE} créditos · Bs. {cfg.precioMes}
            </Badge>
          )}
        </div>
        <ul className="space-y-2">
          {BENEFICIOS.map((b) => (
            <li key={b} className="flex items-start gap-2 text-sm text-slate-700">
              <span
                className="mt-0.5 flex h-5 w-5 shrink-0 items-center justify-center rounded-full bg-success/15 text-xs font-bold text-success"
                aria-hidden="true"
              >
                ✓
              </span>
              {b}
            </li>
          ))}
        </ul>
      </Card>

      {/* Invita y gana: 1 crédito por colega que crea su primer PDC */}
      {referidos?.codigo && (
        <Card className="p-5 space-y-3">
          <div className="flex items-center justify-between gap-2">
            <h2 className="text-sm font-semibold text-slate-700">🎁 Invita y gana créditos</h2>
            <Badge variant={referidos.premiados > 0 ? 'green' : 'gray'}>
              ⚡ {referidos.premiados} ganado{referidos.premiados === 1 ? '' : 's'}
            </Badge>
          </div>
          <p className="text-sm text-slate-600">
            Comparte tu enlace: tu colega recibe <strong>2 créditos gratis</strong> al
            registrarse, y cuando cree su primer PDC, <strong>tú ganas 1 crédito</strong>.
          </p>
          <div className="flex gap-2">
            <input
              readOnly
              value={enlaceReferido(referidos.codigo)}
              onFocus={(e) => e.target.select()}
              className="min-w-0 flex-1 rounded-xl border border-border bg-surface px-3 py-2 text-xs text-slate-600"
            />
            <Button
              variant="secondary"
              onClick={async () => {
                try {
                  await navigator.clipboard.writeText(enlaceReferido(referidos.codigo))
                  toast('Enlace copiado ✓')
                } catch {
                  toast('No se pudo copiar. Mantén presionado el enlace para copiarlo.', 'error')
                }
              }}
            >
              Copiar
            </Button>
          </div>
          <a
            href={`https://wa.me/?text=${encodeURIComponent(mensajeReferido(referidos.codigo))}`}
            target="_blank"
            rel="noopener noreferrer"
            className="block w-full rounded-xl bg-[#25D366] py-2.5 text-center text-sm font-medium text-white hover:opacity-90"
          >
            Compartir por WhatsApp
          </a>
          {referidos.registrados > 0 && (
            <p className="text-center text-xs text-slate-500">
              {referidos.registrados} colega{referidos.registrados === 1 ? '' : 's'} ya se
              registr{referidos.registrados === 1 ? 'ó' : 'aron'} con tu enlace.
            </p>
          )}
        </Card>
      )}

      {error && !cfg ? (
        <Card className="p-5 text-sm text-danger">Error: {error}</Card>
      ) : !cfg ? (
        <Card className="h-40 animate-pulse bg-slate-100" />
      ) : (
        <>
          {/* Cómo pagar */}
          <Card className="p-5 space-y-4">
            <h2 className="text-sm font-semibold text-slate-700">Recarga con QR</h2>
            <ol className="space-y-2">
              {PASOS_PAGO.map((p) => (
                <li key={p.n} className="flex items-start gap-2.5 text-sm text-slate-600">
                  <span className="flex h-6 w-6 shrink-0 items-center justify-center rounded-full bg-primary/10 text-xs font-semibold text-primary">
                    {p.n}
                  </span>
                  {p.texto}
                </li>
              ))}
            </ol>

            {cfg.qrUrl ? (
              <div className="space-y-3 text-center">
                <img
                  src={cfg.qrUrl}
                  alt="QR de pago"
                  className="mx-auto h-56 w-56 rounded-2xl border border-border bg-white object-contain p-2"
                />
                <Button variant="secondary" loading={descargandoQR} onClick={descargarQR}>
                  <svg
                    className="h-4 w-4"
                    fill="none"
                    viewBox="0 0 24 24"
                    stroke="currentColor"
                    strokeWidth={2}
                  >
                    <path
                      strokeLinecap="round"
                      strokeLinejoin="round"
                      d="M3 16.5v2.25A2.25 2.25 0 0 0 5.25 21h13.5A2.25 2.25 0 0 0 21 18.75V16.5M16.5 12 12 16.5m0 0L7.5 12m4.5 4.5V3"
                    />
                  </svg>
                  Descargar QR
                </Button>
              </div>
            ) : (
              <p className="rounded-xl bg-amber-50 border border-amber-200 p-3 text-sm text-amber-800">
                El QR de pago aún no está disponible. Escríbenos por WhatsApp para coordinar tu
                recarga.
              </p>
            )}

            {cfg.instrucciones && (
              <p className="rounded-xl bg-surface p-3 text-sm text-slate-600">
                {cfg.instrucciones}
              </p>
            )}
          </Card>

          {/* Comprobante */}
          <Card className="p-5 space-y-4">
            <h2 className="text-sm font-semibold text-slate-700">Envía tu comprobante</h2>

            {mio && (
              <div className="rounded-xl border border-border bg-surface p-3 text-sm">
                <div className="flex items-center justify-between">
                  <span className="text-slate-600">
                    Solicitud de {mio.meses} paquete{mio.meses === 1 ? '' : 's'} (
                    {mio.meses * CREDITOS_POR_PAQUETE} créditos) ·{' '}
                    {formatoFecha(mio.created_at?.slice(0, 10))}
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
                Ya tienes tus créditos en el saldo y puedes seguir generando. Nos queda
                verificar el pago con el banco; si hubiera algo raro te escribimos.
              </p>
            ) : (
              <form onSubmit={enviar} className="space-y-3">
                <div className="grid grid-cols-[1fr_auto] items-end gap-3">
                  <Input
                    label="¿Cuántos paquetes pagaste?"
                    name="paquetes"
                    type="number"
                    min={1}
                    max={12}
                    helper={`1 paquete = ${CREDITOS_POR_PAQUETE} créditos = Bs. ${cfg.precioMes}`}
                    value={paquetes}
                    onChange={(e) => setPaquetes(e.target.value)}
                  />
                  {cfg.precioMes > 0 && (
                    <p className="pb-7 text-sm text-slate-600">
                      Total: <strong>Bs. {cfg.precioMes * nPaquetes}</strong> ·{' '}
                      <strong>⚡ {nPaquetes * CREDITOS_POR_PAQUETE}</strong>
                    </p>
                  )}
                </div>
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
                  <label
                    htmlFor={`${idBase}-nota`}
                    className="mb-1.5 block text-sm font-medium text-slate-700"
                  >
                    Nota (opcional)
                  </label>
                  <textarea
                    id={`${idBase}-nota`}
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
            )}

            <p className="text-center text-xs text-slate-500">
              ¿Prefieres WhatsApp?{' '}
              <a
                href={hrefContactoAdmin(
                  'Hola, ya pagué mi recarga de créditos de PDCFast Bolivia por QR y quiero enviar mi comprobante.',
                )}
                target="_blank"
                rel="noopener noreferrer"
                className="font-medium text-primary hover:underline"
              >
                Envíanos tu comprobante por chat →
              </a>
            </p>
          </Card>
        </>
      )}
    </div>
  )
}
