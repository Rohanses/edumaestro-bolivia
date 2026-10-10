import { useEffect, useState } from 'react'
import { useAuth } from '../hooks/useAuth.js'
import { useRecarga } from '../hooks/recargaContext.js'
import { fetchConfigPago, fetchMiComprobante, fetchPaquetes } from '../lib/pagosQueries.js'
import { CREDITOS_BIENVENIDA, CREDITOS_POR_PAQUETE, creditosDe, esIlimitado, formatoFecha } from '../lib/planes.js'
import { hrefContactoAdmin } from '../constants/legal.js'
import { fetchMisReferidos, enlaceReferido, mensajeReferido } from '../lib/referidosQueries.js'
import Card from '../components/ui/Card.jsx'
import Button from '../components/ui/Button.jsx'
import Badge from '../components/ui/Badge.jsx'
import PaquetesCreditos from '../components/PaquetesCreditos.jsx'
import { useToast } from '../components/ui/Toast.jsx'
import { traducirError } from '../lib/traducirError.js'

// Lo que compra cada crédito (no prometer features inexistentes).
const BENEFICIOS = [
  '1 crédito = 1 PDC de una materia · 2 créditos hasta 3 materias · 4 como máximo, por completo que sea',
  'Sus evaluaciones, actividades por tema, cuadernillo y re-descargas: GRATIS',
  'Plan sugerido automáticamente desde el catálogo curricular oficial',
  'Adaptaciones curriculares sugeridas según la necesidad educativa',
  'Descarga en Word lista para presentar y compartir por WhatsApp',
  'Tus créditos no vencen nunca: úsalos cuando los necesites',
]

const ESTADO_BADGE = {
  // «Pendiente» es el estado del comprobante, no el del saldo: los créditos ya
  // están puestos. Decirle «en revisión» al maestro le haría pensar que todavía
  // no puede usarlos, que es justo lo que se quería quitar de en medio.
  pendiente: { variant: 'green', texto: 'Créditos acreditados' },
  aprobado: { variant: 'green', texto: 'Aprobado' },
  rechazado: { variant: 'gray', texto: 'Rechazado' },
  anulado: { variant: 'gray', texto: 'Anulada' },
}

/**
 * La página de créditos: el escaparate.
 *
 * Ya no lleva formulario. Pagar —elegir paquete, ver el QR, subir la foto— pasó
 * al modal de recarga, que se abre igual desde aquí que desde el saldo o desde
 * el momento en que se acaban los créditos a mitad de un PDC. Tener el mismo
 * flujo en dos sitios era garantía de que uno de los dos envejecería.
 */
export default function Suscripcion() {
  const { profile } = useAuth()
  const { abrirRecarga } = useRecarga()
  const { toast } = useToast()
  const [cfg, setCfg] = useState(null)
  const [paquetes, setPaquetes] = useState(null)
  const [mio, setMio] = useState(undefined) // undefined = cargando, null = ninguno
  const [error, setError] = useState('')
  const [referidos, setReferidos] = useState(null) // {codigo, registrados, premiados}

  useEffect(() => {
    fetchConfigPago()
      .then((c) => {
        setCfg(c)
        return fetchPaquetes(c)
      })
      .then(setPaquetes)
      .catch((e) => setError(traducirError(e)))
    fetchMiComprobante()
      .then((d) => setMio(d ?? null))
      .catch((e) => setError(traducirError(e)))
    // Referidos: si la migración aún no está aplicada, la tarjeta no se muestra.
    fetchMisReferidos()
      .then(setReferidos)
      .catch(() => setReferidos(null))
  }, [])

  const ilimitado = esIlimitado(profile)
  const creditos = creditosDe(profile)
  // Los comprobantes anteriores al catálogo no guardaban los créditos.
  const creditosDelMio = mio ? (mio.creditos ?? mio.meses * CREDITOS_POR_PAQUETE) : 0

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
            Tu saldo:{' '}
            <strong>
              ⚡ {creditos} crédito{creditos === 1 ? '' : 's'}
            </strong>
          </span>
          {creditos === 0 && <span className="font-medium">Recarga para seguir generando</span>}
        </div>
      )}

      {/* Elegir paquete: tocar cualquiera abre el pago ya con ese elegido. */}
      <Card className="p-5 space-y-4">
        <div>
          <h2 className="text-sm font-semibold text-slate-700">Elige tu paquete</h2>
          <p className="text-xs text-slate-500">
            Cuanto más grande, menos cuesta cada crédito. Entran al instante, apenas subes el
            comprobante del pago.
          </p>
        </div>

        {error && !paquetes ? (
          <p className="text-sm text-danger">Error: {error}</p>
        ) : !paquetes ? (
          <div className="h-32 animate-pulse rounded-xl bg-slate-100" />
        ) : (
          <>
            <PaquetesCreditos
              paquetes={paquetes}
              valor={null}
              onElegir={() => abrirRecarga('pagina-creditos')}
            />
            <Button className="w-full" size="lg" onClick={() => abrirRecarga('pagina-creditos')}>
              Recargar créditos
            </Button>
            <p className="text-center text-xs text-slate-500">
              ¿Prefieres WhatsApp?{' '}
              <a
                href={hrefContactoAdmin(
                  'Hola, quiero recargar créditos en PDCFast Bolivia y enviar mi comprobante.',
                )}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-block py-1.5 font-medium text-primary hover:underline"
              >
                Escríbenos y coordinamos →
              </a>
            </p>
          </>
        )}
      </Card>

      {/* Estado de la última solicitud */}
      {mio && (
        <Card className="p-4 text-sm">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <span className="text-slate-600">
              Última recarga: <strong>⚡ {creditosDelMio} créditos</strong>
              {mio.monto != null && ` · Bs. ${mio.monto}`} ·{' '}
              {formatoFecha(mio.created_at?.slice(0, 10))}
            </span>
            <Badge variant={ESTADO_BADGE[mio.estado]?.variant ?? 'gray'}>
              {ESTADO_BADGE[mio.estado]?.texto ?? mio.estado}
            </Badge>
          </div>
          {mio.estado === 'rechazado' && mio.motivo_rechazo && (
            <p className="mt-1 text-xs text-danger">{mio.motivo_rechazo}</p>
          )}
          {mio.estado === 'pendiente' && (
            <p className="mt-1 text-xs text-slate-500">
              Tus créditos ya están en el saldo. Nos queda verificar el pago con el banco; si
              hubiera algo raro te escribimos.
            </p>
          )}
        </Card>
      )}

      {/* Qué compra cada crédito */}
      <Card className="p-5">
        <h2 className="mb-3 text-sm font-semibold text-slate-700">¿Qué incluye?</h2>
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
            Comparte tu enlace: tu colega recibe <strong>{CREDITOS_BIENVENIDA} créditos gratis</strong> al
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

      {/* Cómo se cobra. Antes ocupaba el centro de la pantalla como «novedad»
          del 16-08; hoy es sólo la referencia que se consulta una vez. */}
      <Card className="p-5">
        <h2 className="mb-2 text-sm font-semibold text-slate-800">Cuánto cuesta cada PDC</h2>
        <div className="overflow-x-auto">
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
        <p className="mt-2 text-sm text-slate-600">
          Un plan completo de Primaria con todas sus materias cuesta <strong>4 créditos</strong>,
          por muchas que sean. Antes de guardar siempre te decimos cuánto va a usar, y volver a
          descargar un PDC que ya guardaste no cuesta nada.
        </p>
      </Card>

      {cfg?.instrucciones && (
        <p className="rounded-xl bg-surface p-3 text-xs text-slate-500">{cfg.instrucciones}</p>
      )}
    </div>
  )
}
