import { useCallback, useEffect, useMemo, useState } from 'react'
import { descargarArchivo } from '../lib/descargarArchivo.js'
import { RecargaContext } from '../hooks/recargaContext.js'
import { useAuth } from '../hooks/useAuth.js'
import { fetchConfigPago, fetchPaquetes, subirComprobante } from '../lib/pagosQueries.js'
import { creditosDe, esIlimitado } from '../lib/planes.js'
import {
  VENCE_TEXTO,
  VENCE_FAMILIA_TEXTO,
  esCuentaFamilia,
  esPaquetePromo,
  esHermanosDespues,
  esPromoFamilia,
  hijosDePromo,
  separarPromo,
  textoHijos,
} from '../lib/promoIlimitado.js'
import { hrefContactoAdmin } from '../constants/legal.js'
import { track } from '../lib/analytics.js'
import Modal from './ui/Modal.jsx'
import Button from './ui/Button.jsx'
import PaquetesCreditos from './PaquetesCreditos.jsx'
import TarjetaPromo from './TarjetaPromo.jsx'
import { useToast } from './ui/Toast.jsx'
import { traducirError } from '../lib/traducirError.js'
import {
  borrarPagoPendiente,
  guardarPagoPendiente,
  leerPagoPendiente,
} from '../lib/pagoPendiente.js'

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
  // El paquete de un pago que quedó a medias (ver lib/pagoPendiente.js). Se
  // lee al montar porque es justo lo que pasa al volver de la app del banco.
  const [pendiente, setPendiente] = useState(() => leerPagoPendiente())
  const [reanudar, setReanudar] = useState(null)
  // Cuántos hijos tiene registrados la familia: la promo por estudiante
  // (15-11-2026) abre con ese número ya elegido.
  const [hijos, setHijos] = useState(1)
  // Hijos que ya abrió la promo pagada: el que se agrega después se paga
  // aparte, Bs 20 cada uno (dueño, 15-11-2026).
  const [pagados, setPagados] = useState(0)

  const abrirRecarga = useCallback((desde = 'directo', opciones = {}) => {
    track('recarga_abierta', { origen: desde })
    setHijos(Math.max(1, Number(opciones?.hijos) || 1))
    setPagados(Math.max(0, Number(opciones?.pagados) || 0))
    setReanudar(null)
    setOrigen(desde)
  }, [])

  const retomarPago = () => {
    track('recarga_abierta', { origen: 'pago-pendiente' })
    setReanudar(pendiente)
    setOrigen('pago-pendiente')
  }

  const descartarPago = () => {
    track('pago_pendiente_descartado', { paquete: pendiente?.clave ?? null })
    borrarPagoPendiente()
    setPendiente(null)
  }

  const valor = useMemo(() => ({ abrirRecarga }), [abrirRecarga])

  return (
    <RecargaContext.Provider value={valor}>
      {children}
      {origen === null && pendiente && (
        <AvisoPagoPendiente pago={pendiente} onRetomar={retomarPago} onDescartar={descartarPago} />
      )}
      <ModalRecarga
        origen={origen}
        hijos={hijos}
        pagados={pagados}
        reanudar={reanudar}
        onClose={() => {
          setOrigen(null)
          setPendiente(leerPagoPendiente())
        }}
      />
    </RecargaContext.Provider>
  )
}

/**
 * «¿Ya pagaste?» al volver del banco. Una barra y no un modal: quien todavía
 * no pagó, o pagó por WhatsApp, sigue trabajando sin tener que cerrar nada.
 */
function AvisoPagoPendiente({ pago, onRetomar, onDescartar }) {
  return (
    <div
      role="status"
      className="glass fixed inset-x-3 bottom-20 z-30 flex items-center gap-3 rounded-2xl p-3 shadow-lg md:inset-x-auto md:bottom-6 md:right-6 md:max-w-sm"
    >
      <p className="flex-1 text-sm text-slate-700">
        ¿Ya pagaste
        {pago.precio ? (
          <>
            {' '}
            los <strong>Bs. {pago.precio}</strong>
          </>
        ) : null}
        ?{' '}
        {esPaquetePromo(pago)
          ? 'Sube tu comprobante y activamos tu acceso ilimitado.'
          : 'Sube tu comprobante y tus créditos entran al instante.'}
      </p>
      <Button size="sm" onClick={onRetomar}>
        Subir comprobante
      </Button>
      <button
        type="button"
        onClick={onDescartar}
        aria-label="Ya no voy a pagar"
        className="shrink-0 rounded-full px-1.5 text-lg leading-none text-slate-400 hover:text-slate-600"
      >
        ×
      </button>
    </div>
  )
}

const PASOS = ['elegir', 'pagar', 'comprobante', 'listo']

function ModalRecarga({ origen, reanudar, hijos = 1, pagados = 0, onClose }) {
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

  // Quien vuelve del banco va directo a subir la foto, con el paquete que había
  // elegido. Se ajusta durante el render, al abrirse, como en AvisoSaldoAgotado.
  const [abiertoAntes, setAbiertoAntes] = useState(false)
  if (abierto !== abiertoAntes) {
    setAbiertoAntes(abierto)
    if (abierto && reanudar) {
      setPaso('comprobante')
      const mismo = paquetes?.find((p) => p.clave === reanudar.clave)
      if (mismo) setElegido(mismo)
    }
  }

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
        const { promo, paquetes: normales } = separarPromo(ps, {
          familia: esCuentaFamilia(profile),
          hijos,
          pagados,
        })
        setElegido(
          ps.find((p) => reanudar && p.clave === reanudar.clave) ??
            (promo && (String(origen).startsWith('promo') || esCuentaFamilia(profile))
              ? promo
              : null) ??
            normales.find((p) => p.destacado) ??
            normales[0],
        )
      })
      .catch((e) => vivo && setError(traducirError(e)))
    return () => {
      vivo = false
    }
  }, [abierto, paquetes, reanudar, origen, profile, hijos, pagados])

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
      descargarArchivo(await resp.blob(), 'QR-pago-PDCFast.png')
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
      // tiene otro pendiente, o tuvo uno anulado o rechazado, pasa por la revisión de
      // antes. Se mira el saldo real en vez de prometer lo que en esos casos no
      // ocurriría.
      const perfil = await refreshProfile()
      const sumados = creditosDe(perfil) - saldoAntes
      setAcreditados(sumados)
      borrarPagoPendiente()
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

  // La promo ilimitada va en su propia tarjeta, y sólo a quien todavía no es
  // ilimitado (ver lib/promoIlimitado.js).
  const {
    promo: promoCatalogo,
    opciones: opcionesPromo,
    paquetes: deCreditos,
  } = separarPromo(paquetes, {
    familia: esCuentaFamilia(profile),
    hijos,
    pagados,
  })
  // Quien ya es ilimitado no vuelve a ver la promo, salvo la familia que suma
  // hermanos después de pagarla.
  const promo = esIlimitado(profile) && !(pagados > 0) ? null : promoCatalogo
  // Las familias pagan sólo la promo hasta el 31-12, sin créditos (dueño,
  // 15-11-2026): con la promo a la vista no se les muestran paquetes.
  const soloPromo = Boolean(promo) && esCuentaFamilia(profile)
  const esPromo = esPaquetePromo(elegido)
  const queRecibe = esPromoFamilia(elegido)
    ? `♾️ Juegos ilimitados para ${textoHijos(hijosDePromo(elegido?.clave))}${esHermanosDespues(elegido?.clave) ? ' más' : ''} hasta el ${VENCE_FAMILIA_TEXTO}`
    : esPromo
      ? `♾️ Todo ilimitado hasta el ${VENCE_TEXTO}`
      : `${elegido?.nombre ?? ''} · ⚡ ${elegido?.creditos ?? ''} créditos`

  const indice = PASOS.indexOf(paso)
  const titulo = {
    elegir: soloPromo ? 'Juegos ilimitados' : 'Recargar créditos',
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
            {soloPromo ? (
              <p className="text-sm text-slate-600">
                Todos los juegos abiertos hasta el {VENCE_FAMILIA_TEXTO}. Elige para cuántos hijos,
                paga con el QR y sube el comprobante.
              </p>
            ) : (
              <p className="text-sm text-slate-600">
                Tus créditos <strong>no vencen nunca</strong> y entran al instante, apenas subas el
                comprobante.{' '}
                {String(origen).includes('familia') || esCuentaFamilia(profile)
                  ? 'El pase de cada hijo usa 5 créditos la semana o 10 el mes.'
                  : 'Cada PDC nuevo usa entre 1 y 4 según cuántas materias lleve.'}
              </p>
            )}
            {promo && (
              <TarjetaPromo
                promo={esPromoFamilia(elegido) ? elegido : promo}
                opciones={opcionesPromo}
                elegida={esPromo}
                onElegir={setElegido}
              />
            )}
            {soloPromo ? null : (
              <PaquetesCreditos
                paquetes={deCreditos}
                valor={elegido?.clave ?? null}
                onElegir={setElegido}
              />
            )}
            <Button
              className="w-full"
              size="lg"
              onClick={() => {
                // Se recuerda ANTES de mostrar el QR: lo que sigue es irse a la
                // app del banco, y de ahí muchas veces no se vuelve a esta pestaña.
                guardarPagoPendiente(elegido)
                setPaso('pagar')
              }}
            >
              {esPromo
                ? `Pagar Bs. ${elegido?.precio} · ${
                    esPromoFamilia(elegido)
                      ? `${textoHijos(hijosDePromo(elegido?.clave))}${esHermanosDespues(elegido?.clave) ? ' más' : ''}`
                      : 'todo ilimitado'
                  }`
                : `Pagar Bs. ${elegido?.precio} · recibir ⚡ ${elegido?.creditos}`}
            </Button>
          </>
        ) : paso === 'pagar' ? (
          <>
            <div className="rounded-xl border border-primary/30 bg-primary/5 p-3 text-center">
              <p className="text-xs text-slate-500">Monto exacto a pagar</p>
              <p className="text-2xl font-bold text-primary">Bs. {elegido?.precio}</p>
              <p className="text-xs text-slate-500">{queRecibe}</p>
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
                  QR desde la galería. Al volver te esperamos para subir el comprobante.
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
              Sube la foto o captura del pago de <strong>Bs. {elegido?.precio}</strong>.{' '}
              {esPromo ? (
                <>
                  Activamos tu <strong>acceso ilimitado</strong> apenas verifiquemos el pago; suele
                  tomar minutos.
                </>
              ) : (
                <>
                  Tus <strong>⚡ {elegido?.creditos} créditos</strong> entran de inmediato;
                  verificamos el pago después.
                </>
              )}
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
                {esPromo ? 'Enviar comprobante' : 'Enviar y recibir mis créditos'}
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
                  {esPromo
                    ? `Activaremos tu acceso ilimitado hasta el ${esPromoFamilia(elegido) ? VENCE_FAMILIA_TEXTO : VENCE_TEXTO} apenas verifiquemos el pago. Suele tomar minutos.`
                    : 'Sumaremos tus créditos apenas verifiquemos el pago. Suele tomar minutos.'}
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
