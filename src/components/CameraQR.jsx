import { useEffect, useRef, useState } from 'react'
import Button from './ui/Button.jsx'
import { crearLector, cuadroDe } from '../lib/lectorCodigos.js'
import { PREPARANDO } from '../lib/asistenciaCuaderno.js'

/** Tras un error, cuánto esperar para volver a intentar con ese mismo QR. */
const REINTENTO_ERROR = 2500
/** Cuánto sigue el recuadro en pantalla después de dejar de verse el QR. */
const VIDA_RECUADRO = 700

/**
 * La cámara en vivo que lee credenciales: TODAS las que tenga enfrente.
 *
 * POR QUÉ ASÍ (10-11-2026). El usuario pidió una cámara que, mientras está
 * abierta, vaya detectando todo lo que tiene delante, y avisó que ni de una en
 * una funcionaba. Había dos fallas:
 *  - el lector (jsQR, con el cuadro achicado a 640 píxeles) casi no leía de
 *    lejos, y leía UN código por pasada. Ahora lee ZXing (lectorCodigos.js),
 *    varios QR por cuadro, a resolución completa y en un hilo aparte;
 *  - un QR que daba error (por ejemplo, porque la lista del curso todavía se
 *    estaba preparando) quedaba como «ya leído» y, al pasar lista
 *    (`repetirTras` = ∞), no se volvía a intentar NUNCA. Ahora un error se
 *    reintenta a los pocos segundos; sólo lo que salió bien no se repite.
 *
 * Cada QR leído se marca en la imagen con un recuadro: verde con el nombre si
 * salió bien, rojo si no. Así se ve qué credenciales ya se leyeron.
 *
 * Lo que ya cuidaba la versión anterior (28-09-2026) sigue: una lectura no
 * empieza hasta que termina la anterior, lo ya leído no vuelve a guardar el
 * cuaderno, y con la pantalla en otra pestaña no se lee.
 */
export default function CameraQR({ onScan, onClose, repetirTras = 4000, titulo = 'Asistencia con QR' }) {
  const video = useRef(null)
  const lienzo = useRef(null)
  const latest = useRef(onScan)
  const [error, setError] = useState('')
  const [message, setMessage] = useState('Abriendo la cámara…')
  const [leidos, setLeidos] = useState([])
  useEffect(() => {
    latest.current = onScan
  }, [onScan])

  useEffect(() => {
    let stopped = false
    let stream
    let timer
    let lector
    const canvas = document.createElement('canvas')
    // texto del QR → { ok, mensaje, cuando, visto, puntos }
    const estados = new Map()

    function dibujar() {
      const v = video.current
      const c = lienzo.current
      if (!v || !c || !v.videoWidth) return
      const w = v.clientWidth
      const h = v.clientHeight
      if (c.width !== w || c.height !== h) {
        c.width = w
        c.height = h
      }
      const ctx = c.getContext('2d')
      ctx.clearRect(0, 0, w, h)
      const ahora = Date.now()
      ctx.lineWidth = 4
      ctx.font = 'bold 12px system-ui, sans-serif'
      for (const e of estados.values()) {
        if (!e.puntos?.length || ahora - e.visto > VIDA_RECUADRO) continue
        const color = e.ok ? '#16a34a' : e.preparando ? '#64748b' : '#dc2626'
        ctx.strokeStyle = color
        ctx.beginPath()
        e.puntos.forEach((p, i) => (i ? ctx.lineTo(p.x * w, p.y * h) : ctx.moveTo(p.x * w, p.y * h)))
        ctx.closePath()
        ctx.stroke()
        // Con muchas credenciales juntas, un rótulo corto (dos palabras) no tapa a la vecina.
        const corto = String(e.nombre ?? '').split(/\s+/).slice(0, 2).join(' ')
        const etiqueta = e.ok ? `✓ ${corto}` : e.preparando ? '…' : '✗'
        const x = Math.min(...e.puntos.map((p) => p.x * w))
        const y = Math.min(...e.puntos.map((p) => p.y * h))
        const ancho = Math.min(ctx.measureText(etiqueta).width + 10, w)
        const xx = Math.max(0, Math.min(x, w - ancho))
        const yy = Math.max(0, y - 22)
        ctx.fillStyle = color
        ctx.fillRect(xx, yy, ancho, 18)
        ctx.fillStyle = '#fff'
        ctx.fillText(etiqueta, xx + 5, yy + 13)
      }
    }

    async function procesar(codigo) {
      const ahora = Date.now()
      const previo = estados.get(codigo.texto)
      const e = previo ?? { visto: 0 }
      e.visto = ahora
      e.puntos = codigo.puntos
      estados.set(codigo.texto, e)
      if (previo) {
        // Lo que salió bien no se repite hasta `repetirTras` (al pasar lista, nunca).
        if (previo.ok && ahora - previo.cuando < repetirTras) return
        // Un error se reintenta pronto: la causa pudo pasar (la lista ya cargó).
        const espera = previo.preparando ? 300 : REINTENTO_ERROR
        if (!previo.ok && ahora - previo.cuando < espera) return
      }
      e.cuando = ahora
      try {
        const mensaje = await latest.current(codigo.texto)
        Object.assign(e, { ok: true, preparando: false, mensaje, nombre: String(mensaje ?? '').split(':')[0] })
        setMessage(mensaje)
        setError('')
        if (!previo?.ok) {
          navigator.vibrate?.(60)
          setLeidos((l) => [mensaje, ...l.filter((x) => x !== mensaje)].slice(0, 6))
        }
      } catch (err) {
        const preparando = err?.message === PREPARANDO
        Object.assign(e, { ok: false, preparando, mensaje: err?.message })
        if (!preparando && previo?.mensaje !== err?.message) setError(err?.message ?? 'No se pudo leer.')
      }
    }

    async function scan() {
      if (stopped) return
      const v = video.current
      if (lector && v?.readyState >= 2 && v.videoWidth && document.visibilityState === 'visible') {
        try {
          const { imagen, escala } = cuadroDe(v, v.videoWidth, v.videoHeight, canvas)
          const fw = v.videoWidth * escala
          const fh = v.videoHeight * escala
          const codigos = await lector.leer(imagen)
          // Las esquinas, de 0 a 1: el recuadro se dibuja sobre el video a su tamaño en pantalla.
          for (const c of codigos) {
            c.puntos = c.puntos.map((p) => ({ x: p.x / fw, y: p.y / fh }))
            if (stopped) break
            await procesar(c)
          }
        } catch {
          // un cuadro que no se pudo leer no detiene la cámara
        }
        dibujar()
      }
      if (!stopped) timer = setTimeout(scan, 120)
    }

    async function start() {
      try {
        if (!navigator.mediaDevices?.getUserMedia)
          throw new Error('La cámara necesita HTTPS y un navegador compatible. Puedes registrar manualmente.')
        // Se carga el lector mientras se pide la cámara: las dos cosas tardan.
        const preparandoLector = crearLector()
        stream = await navigator.mediaDevices.getUserMedia({
          video: {
            facingMode: 'environment',
            width: { ideal: 1920 },
            height: { ideal: 1080 },
          },
          audio: false,
        })
        if (stopped) {
          stream.getTracks().forEach((t) => t.stop())
          return
        }
        video.current.srcObject = stream
        await video.current.play()
        setMessage('Cargando el lector…')
        lector = await preparandoLector
        if (stopped) {
          lector.cerrar()
          return
        }
        setMessage('Apunta a las credenciales: se leen todas las que se vean, solas.')
        scan()
      } catch (e) {
        if (!stopped)
          setError(
            e.name === 'NotAllowedError'
              ? 'Permiso de cámara denegado. Habilítalo en el navegador o registra manualmente.'
              : e.message,
          )
      }
    }
    start()
    return () => {
      stopped = true
      clearTimeout(timer)
      lector?.cerrar()
      stream?.getTracks().forEach((t) => t.stop())
    }
    // La cámara se abre una vez; cambiar `repetirTras` no la reinicia.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [])

  return (
    <section className="rounded-2xl bg-card border border-primary/20 p-4 space-y-3" aria-label="Lector de credenciales">
      <div className="flex justify-between items-center">
        <h3 className="font-semibold">{titulo}</h3>
        <Button variant="secondary" onClick={onClose}>
          Cerrar cámara
        </Button>
      </div>
      <div className="relative mx-auto w-full max-w-lg">
        <video ref={video} muted playsInline className="block w-full rounded-xl bg-black" aria-label="Vista de la cámara" />
        <canvas ref={lienzo} className="pointer-events-none absolute inset-0 h-full w-full" aria-hidden="true" />
      </div>
      <p role="status">{message}</p>
      {error && (
        <p role="alert" className="text-danger">
          {error}
        </p>
      )}
      {leidos.length > 1 ? (
        <ul className="space-y-0.5 text-xs text-slate-600" aria-label="Últimas lecturas">
          {leidos.slice(1).map((l) => (
            <li key={l}>✓ {l}</li>
          ))}
        </ul>
      ) : null}
    </section>
  )
}
