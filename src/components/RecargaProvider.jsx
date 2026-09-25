import { useCallback, useEffect, useMemo, useState } from 'react'
import { RecargaContext } from '../hooks/recargaContext.js'
import { useAuth } from '../hooks/useAuth.js'
import { fetchConfigPago, fetchPaquetes, subirComprobante } from '../lib/pagosQueries.js'
import { creditosDe } from '../lib/planes.js'
import { hrefContactoAdmin } from '../constants/legal.js'
import { track } from '../lib/analytics.js'
import Modal from './ui/Modal.jsx'
import Button from './ui/Button.jsx'
import PaquetesCreditos from './PaquetesCreditos.jsx'
import { useToast } from './ui/Toast.jsx'

/**
 * La recarga, encima de lo que el maestro estaba haciendo.
 *
 * POR QUÉ UN MODAL Y NO LA PÁGINA. Hasta ahora, quedarse sin créditos a mitad
 * de un PDC significaba `navigate('/suscripcion')`: la app lo sacaba de su
 * trabajo y lo dejaba en otra pantalla, con el plan a medias detrás. De 63
 * maestros que agotaron el saldo, UNO llegó a subir un comprobante. Comprar
 * tiene que poder hacerse sin soltar lo que se está haciendo, y terminar
 * devolviéndolo exactamente donde estaba.
 *
 * TRES PASOS Y NO UNO. La pantalla anterior mostraba a la vez el precio, el QR,
 * el campo de cantidad y el de la foto: todo lo que hay que hacer, junto, antes
 * de haber decidido nada. Aquí cada paso pide una sola cosa —elegir, pagar,
 * subir la foto— y el monto exacto viaja hasta el final, que es el dato que el
 * maestro necesita tener delante mientras teclea en su app bancaria.
 */
export default function RecargaProvider({ children }) {
  const [origen, setOrigen] = useState(null) // string = abierto, null = cerrado

  const abrirRecarga = useCallback((desde = 'directo') => {
    track('recarga_abierta', { origen: desde })
    setOrigen(desde)
  }, [])

  const valor = useMemo(() => ({ abrirRecarga }), [abrirRecarga])

  return (
    <RecargaContext.Provider value={valor}>
      {children}
      <ModalRecarga origen={origen} onClose={() => setOrigen(null)} />
    </RecargaContext.Provider>
  )
}

const PASOS = ['elegir', 'pagar', 'comprobante', 'listo']

function ModalRecarga({ origen, onClose }) {
  const abierto = origen !== null
  const { profile, refreshProfile } = useAuth()
  const { toast } = useToast()

  const [cfg, setCfg] = useState(null)
  const [paquetes, setPaquetes] = useState(null)
  const [elegido, setElegido] = useState(null)
  const [paso, setPaso] = useState('elegir')
  const [file, setFile] = useState(null)
  const [nota, setNota] = useState('')
  const [enviando, setEnviando] = useState(false)
  const [descargandoQR, setDescargandoQR] = useState(false)
  const [error, setError] = useState('')
  const [acreditados, setAcreditados] = useState(0)

  // El catálogo se pide al abrir, no al montar: este provider envuelve toda la
  // app y la mayoría de las sesiones nunca abren la recarga.
  useEffect(() => {
    if (!abierto || paquetes) return
    let vivo = true
    fetchConfigPago()
      .then((c) => {
        if (!vivo) return
        setCfg(c)
        return fetchPaquetes(c)
      })
      .then((ps) => {
        if (!vivo || !ps) return
        setPaquetes(ps)
        setElegido(ps.find((p) => p.destacado) ?? ps[0])
      })
      .catch((e) => vivo && setError(e.message))
    return () => {
      vivo = false
    }
  }, [abierto, paquetes])

  const cerrar = () => {
    // De ~27 maestros sin saldo que abrían la recarga, 6 enviaban comprobante y
    // no se sabía en qué paso se iban: elegir el paquete, pagar o subir la foto.
    // Con saldo se abre mucho por curiosidad (tocar el saldo), así que va aparte.
    if (paso !== 'listo') {
      track('recarga_cerrada', {
        paso,
        origen,
        con_saldo: (profile?.creditos ?? 0) > 0,
        paquete: elegido?.clave ?? null,
      })
    }
    onClose()
    // Se reinicia después de cerrar para que el maestro no vea el modal
    // «rebobinarse» durante la animación de salida.
    setTimeout(() => {
      setPaso('elegir')
      setFile(null)
      setNota('')
      setError('')
      setAcreditados(0)
    }, 200)
  }

  const descargarQR = async () => {
    if (!cfg?.qrUrl || descargandoQR) return
    setDescargandoQR(true)
    try {
      // fetch → blob para forzar la descarga: la URL pública del bucket se
      // abriría en el navegador en vez de guardarse.
      const resp = await fetch(cfg.qrUrl)
      if (!resp.ok) throw new Error('No se pudo obtener el QR')
      const url = URL.createObjectURL(await resp.blob())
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
        meses: 1, // el campo histórico `meses` es la CANTIDAD de paquetes
        monto: elegido?.precio ?? null,
        nota,
        paqueteClave: elegido?.clave ?? null,
      })
      // Los créditos entran al subir el comprobante, pero no SIEMPRE: quien ya
      // tiene otro pendiente, o tuvo uno anulado, pasa por la revisión de
      // antes. Se mira el saldo real en vez de prometer lo que en esos casos no
      // ocurriría.
      const perfil = await refreshProfile()
      const sumados = creditosDe(perfil) - saldoAntes
      setAcreditados(sumados)
      setPaso('listo')
      track('recarga_enviada', {
        paquete: elegido?.clave ?? 'legado',
        creditos: elegido?.creditos ?? 20,
        acreditado: sumados > 0,
        origen,
      })
    } catch (err) {
      setError(
        err.message === 'paquete_no_disponible'
          ? 'Ese paquete ya no está disponible. Vuelve a elegir uno.'
          : err.message,
      )
    } finally {
      setEnviando(false)
    }
  }

  if (!abierto) return null

  const indice = PASOS.indexOf(paso)
  const titulo = {
    elegir: 'Recargar créditos',
    pagar: `Paga Bs. ${elegido?.precio ?? ''} con tu QR`,
    comprobante: 'Sube tu comprobante',
    listo: '¡Listo!',
  }[paso]

  return (
    <Modal open onClose={cerrar} title={titulo} size="lg">
      <div className="space-y-4 pb-2">
        {/* Los tres pasos, siempre a la vista: el maestro sabe cuánto le falta
            para terminar, que es lo que sostiene el impulso de compra. */}
        {paso !== 'listo' && (
          <ol className="flex items-center gap-2 text-[11px] font-medium">
            {['Elige', 'Paga', 'Envía'].map((t, i) => (
              <li key={t} className="flex items-center gap-2">
                <span
                  className={`flex h-5 w-5 items-center justify-center rounded-full text-[10px] font-bold ${
                    i <= indice ? 'bg-primary text-white' : 'bg-slate-200 text-slate-500'
                  }`}
                >
                  {i + 1}
                </span>
                <span className={i <= indice ? 'text-slate-700' : 'text-slate-400'}>{t}</span>
                {i < 2 && <span className="h-px w-4 bg-slate-200" aria-hidden="true" />}
              </li>
            ))}
          </ol>
        )}

        {error && !paquetes ? (
          <p className="text-sm text-danger">Error: {error}</p>
        ) : !paquetes ? (
          <div className="h-32 animate-pulse rounded-xl bg-slate-100" />
        ) : paso === 'elegir' ? (
          <>
            <p className="text-sm text-slate-600">
              Tus créditos <strong>no vencen nunca</strong> y entran al instante, apenas subas el
              comprobante. Cada PDC nuevo usa entre 1 y 4 según cuántas materias lleve.
            </p>
            <PaquetesCreditos
              paquetes={paquetes}
              valor={elegido?.clave ?? null}
              onElegir={setElegido}
            />
            <Button className="w-full" size="lg" onClick={() => setPaso('pagar')}>
              Pagar Bs. {elegido?.precio} · recibir ⚡ {elegido?.creditos}
            </Button>
          </>
        ) : paso === 'pagar' ? (
          <>
            <div className="rounded-xl border border-primary/30 bg-primary/5 p-3 text-center">
              <p className="text-xs text-slate-500">Monto exacto a pagar</p>
              <p className="text-2xl font-bold text-primary">Bs. {elegido?.precio}</p>
              <p className="text-xs text-slate-500">
                {elegido?.nombre} · ⚡ {elegido?.creditos} créditos
              </p>
            </div>

            {cfg?.qrUrl ? (
              <div className="space-y-3 text-center">
                <img
                  src={cfg.qrUrl}
                  alt="QR de pago"
                  className="mx-auto h-52 w-52 rounded-2xl border border-border bg-white object-contain p-2"
                />
                <Button variant="secondary" loading={descargandoQR} onClick={descargarQR}>
                  Descargar QR
                </Button>
                <p className="text-xs text-slate-500">
                  Descárgalo si vas a pagar desde este mismo teléfono: tu app bancaria puede leer el
                  QR desde la galería.
                </p>
              </div>
            ) : (
              <p className="rounded-xl border border-amber-200 bg-amber-50 p-3 text-sm text-amber-800">
                El QR de pago no está disponible ahora mismo.{' '}
                <a
                  href={hrefContactoAdmin(
                    'Hola, quiero recargar créditos en PDCFast Bolivia y el QR no aparece.',
                  )}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="font-medium underline"
                >
                  Escríbenos por WhatsApp
                </a>{' '}
                y coordinamos tu recarga.
              </p>
            )}

            {cfg?.instrucciones && (
              <p className="rounded-xl bg-surface p-3 text-xs text-slate-600">
                {cfg.instrucciones}
              </p>
            )}

            <div className="flex flex-col-reverse gap-2 sm:flex-row">
              <Button variant="secondary" className="sm:w-40" onClick={() => setPaso('elegir')}>
                Cambiar paquete
              </Button>
              <Button className="flex-1" onClick={() => setPaso('comprobante')}>
                Ya pagué → subir comprobante
              </Button>
            </div>
          </>
        ) : paso === 'comprobante' ? (
          <form onSubmit={enviar} className="space-y-3">
            <p className="text-sm text-slate-600">
              Sube la foto o captura del pago de <strong>Bs. {elegido?.precio}</strong>. Tus{' '}
              <strong>⚡ {elegido?.creditos} créditos</strong> entran de inmediato; verificamos el
              pago después.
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
            <label className="block">
              <span className="text-sm font-medium text-slate-700">Nota (opcional)</span>
              <input
                type="text"
                value={nota}
                onChange={(e) => setNota(e.target.value)}
                placeholder="Ej: pagué desde otra cuenta a nombre de…"
                className="mt-1 w-full rounded-xl border border-border bg-card px-3.5 py-2.5 text-sm text-slate-800 placeholder:text-slate-400 focus:border-primary focus:outline-none focus:ring-2 focus:ring-primary/40"
              />
            </label>
            {error && <p className="text-sm text-danger">{error}</p>}
            <div className="flex flex-col-reverse gap-2 sm:flex-row">
              <Button
                type="button"
                variant="secondary"
                className="sm:w-32"
                onClick={() => setPaso('pagar')}
              >
                Volver
              </Button>
              <Button type="submit" className="flex-1" loading={enviando}>
                Enviar y recibir mis créditos
              </Button>
            </div>
            <p className="text-center text-xs text-slate-500">
              ¿Prefieres WhatsApp?{' '}
              <a
                href={hrefContactoAdmin(
                  `Hola, pagué Bs. ${elegido?.precio} por el paquete ${elegido?.nombre} de PDCFast Bolivia y quiero enviar mi comprobante.`,
                )}
                target="_blank"
                rel="noopener noreferrer"
                className="font-medium text-primary hover:underline"
              >
                Envíalo por chat →
              </a>
            </p>
          </form>
        ) : (
          <div className="space-y-3 py-2 text-center">
            <p className="text-5xl" aria-hidden="true">
              {acreditados > 0 ? '⚡' : '📩'}
            </p>
            {acreditados > 0 ? (
              <>
                <p className="text-lg font-semibold text-slate-900">
                  {acreditados} créditos ya están en tu saldo
                </p>
                <p className="text-sm text-slate-600">
                  Puedes seguir donde estabas ahora mismo. Nos queda verificar el pago con el banco;
                  si hubiera algo raro te escribimos.
                </p>
                {/* Al instante entran hasta 20 (tope contra comprobantes falsos
                    en cuentas recién creadas); el resto, al aprobarse. */}
                {elegido?.creditos > acreditados ? (
                  <p className="text-sm text-slate-600">
                    Los otros <strong>{elegido.creditos - acreditados}</strong> llegan apenas
                    confirmemos el pago.
                  </p>
                ) : null}
              </>
            ) : (
              <>
                <p className="text-lg font-semibold text-slate-900">Comprobante recibido</p>
                <p className="text-sm text-slate-600">
                  Sumaremos tus créditos apenas verifiquemos el pago. Suele tomar minutos.
                </p>
              </>
            )}
            <Button className="w-full" onClick={cerrar}>
              Seguir trabajando
            </Button>
          </div>
        )}
      </div>
    </Modal>
  )
}
