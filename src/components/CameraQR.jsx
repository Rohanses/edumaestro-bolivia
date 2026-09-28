import { useEffect, useRef, useState } from 'react'
import Button from './ui/Button.jsx'
import { hayLectorNativo } from '../lib/leerVariosQR.js'

/**
 * La cámara en vivo que lee credenciales de una en una (o varias, en Android).
 *
 * POR QUÉ ASÍ. El usuario pasó mesa por mesa y la cámara se colgó
 * (28-09-2026). Leía cuatro veces por segundo en el hilo de la página aunque la
 * lectura anterior no hubiera terminado, y cada credencial leída —también la
 * misma, cada cuatro segundos— hacía redibujar y guardar el cuaderno entero. En
 * un Android modesto eso satura el teléfono. Ahora:
 *  - una lectura no empieza hasta que termina la anterior;
 *  - una credencial ya leída no se vuelve a avisar hasta `repetirTras` ms (al
 *    pasar lista, nunca: `Infinity`);
 *  - en Android lee el lector del navegador, que encuentra varias a la vez y
 *    trabaja fuera de la página; donde no existe, jsQR como antes;
 *  - con la pantalla en otra pestaña, no lee.
 */
export default function CameraQR({ onScan, onClose, repetirTras = 4000 }) {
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
      timer
    const vistos = new Map()
    async function start() {
      try {
        if (!navigator.mediaDevices?.getUserMedia)
          throw new Error(
            'La cámara necesita HTTPS y un navegador compatible. Puedes registrar manualmente.',
          )
        stream = await navigator.mediaDevices.getUserMedia({
          video: { facingMode: 'environment', width: { ideal: 1280 } },
          audio: false,
        })
        if (stopped) {
          stream.getTracks().forEach((t) => t.stop())
          return
        }
        video.current.srcObject = stream
        await video.current.play()

        let leer
        if (await hayLectorNativo()) {
          const detector = new globalThis.BarcodeDetector({ formats: ['qr_code'] })
          leer = async (v) => (await detector.detect(v)).map((c) => c.rawValue).filter(Boolean)
        } else {
          const { default: jsQR } = await import('jsqr')
          const canvas = document.createElement('canvas'),
            ctx = canvas.getContext('2d', { willReadFrequently: true })
          leer = async (v) => {
            const ancho = 640
            const alto = Math.round((ancho * v.videoHeight) / v.videoWidth)
            if (canvas.width !== ancho || canvas.height !== alto) {
              canvas.width = ancho
              canvas.height = alto
            }
            ctx.drawImage(v, 0, 0, ancho, alto)
            const pixels = ctx.getImageData(0, 0, ancho, alto)
            const code = jsQR(pixels.data, ancho, alto, { inversionAttempts: 'dontInvert' })
            return code?.data ? [code.data] : []
          }
        }

        async function scan() {
          if (stopped) return
          const v = video.current
          if (v?.readyState >= 2 && document.visibilityState === 'visible') {
            try {
              for (const texto of await leer(v)) {
                if (Date.now() - (vistos.get(texto) ?? -Infinity) < repetirTras) continue
                vistos.set(texto, Date.now())
                try {
                  setMessage(await latest.current(texto))
                  setError('')
                } catch (e) {
                  setError(e.message)
                }
              }
            } catch {
              // un cuadro que no se pudo leer no detiene la cámara
            }
          }
          if (!stopped) timer = setTimeout(scan, 350)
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
    // La cámara se abre una vez; cambiar `repetirTras` no la reinicia.
    // eslint-disable-next-line react-hooks/exhaustive-deps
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
