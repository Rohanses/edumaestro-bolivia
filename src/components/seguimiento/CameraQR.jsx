import { useEffect, useRef, useState } from 'react'
import Button from '../ui/Button.jsx'

export default function CameraQR({ onScan, onClose }) {
  const video = useRef(null),
    latest = useRef(onScan)
  const [error, setError] = useState(''),
    [message, setMessage] = useState('Muestra una credencial dentro de la cámara.')
  useEffect(() => {
    latest.current = onScan
  }, [onScan])
  useEffect(() => {
    let stopped = false,
      stream,
      timer,
      last = '',
      lastAt = 0
    async function start() {
      try {
        if (!navigator.mediaDevices?.getUserMedia)
          throw new Error(
            'La cámara necesita HTTPS y un navegador compatible. Puedes registrar manualmente.',
          )
        stream = await navigator.mediaDevices.getUserMedia({
          video: { facingMode: 'environment', width: { ideal: 640 } },
          audio: false,
        })
        if (stopped) {
          stream.getTracks().forEach((t) => t.stop())
          return
        }
        video.current.srcObject = stream
        await video.current.play()
        const { default: jsQR } = await import('jsqr')
        const canvas = document.createElement('canvas'),
          ctx = canvas.getContext('2d', { willReadFrequently: true })
        async function scan() {
          if (stopped) return
          const v = video.current
          if (v?.readyState >= 2) {
            canvas.width = 640
            canvas.height = Math.round((640 * v.videoHeight) / v.videoWidth)
            ctx.drawImage(v, 0, 0, canvas.width, canvas.height)
            const pixels = ctx.getImageData(0, 0, canvas.width, canvas.height)
            const code = jsQR(pixels.data, pixels.width, pixels.height, {
              inversionAttempts: 'dontInvert',
            })
            if (code && (last !== code.data || Date.now() - lastAt > 4000)) {
              last = code.data
              lastAt = Date.now()
              try {
                setMessage(await latest.current(code.data))
                setError('')
              } catch (e) {
                setError(e.message)
              }
            }
          }
          timer = setTimeout(scan, 250)
        }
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
      stream?.getTracks().forEach((t) => t.stop())
    }
  }, [])
  return (
    <section
      className="rounded-2xl bg-card border border-primary/20 p-4 space-y-3"
      aria-label="Lector de credenciales"
    >
      <div className="flex justify-between items-center">
        <h3 className="font-semibold">Asistencia con QR</h3>
        <Button variant="secondary" onClick={onClose}>
          Cerrar cámara
        </Button>
      </div>
      <video
        ref={video}
        muted
        playsInline
        className="w-full max-w-lg rounded-xl mx-auto"
        aria-label="Vista de la cámara"
      />
      <p role="status">{message}</p>
      {error && (
        <p role="alert" className="text-danger">
          {error}
        </p>
      )}
    </section>
  )
}
