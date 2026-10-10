import { useEffect, useRef, useState } from 'react'
import Button from './ui/Button.jsx'
import { leerHojaCompleta } from '../lib/leerHojaRespuestas.js'

const LADO_CAMARA = 1280
const LADO_FOTO = 2000

/** Dibuja una fuente (video o imagen) en un canvas y devuelve sus píxeles. */
function pixeles(canvas, fuente, ancho, alto, lado) {
  const escala = Math.min(1, lado / Math.max(ancho, alto))
  const w = Math.round(ancho * escala)
  const h = Math.round(alto * escala)
  if (canvas.width !== w || canvas.height !== h) {
    canvas.width = w
    canvas.height = h
  }
  const ctx = canvas.getContext('2d', { willReadFrequently: true })
  ctx.drawImage(fuente, 0, 0, w, h)
  return ctx.getImageData(0, 0, w, h)
}

const mismas = (a, b) =>
  a && b && a.texto === b.texto && a.respuestas.join() === b.respuestas.join()

/**
 * La cámara que lee hojas de respuestas, una tras otra.
 *
 * POR QUÉ ASÍ. Como en ZipGrade, el maestro sólo apunta: no hay que tocar nada
 * entre hoja y hoja. Para no guardar una lectura a medio enfocar, una hoja se
 * acepta cuando DOS cuadros seguidos dicen lo mismo; después la cámara espera a
 * que cambie la hoja (otro QR) para no volver a contarla.
 *
 * Donde la cámara en vivo no anda (permiso negado, un navegador viejo) queda la
 * foto: el botón abre la cámara del teléfono y se lee la foto a resolución
 * completa, que además lee mejor que el video.
 *
 * `onLeida({ texto, respuestas })` decide qué hacer con la hoja y devuelve el
 * mensaje que se muestra (o lanza un error con el motivo).
 */
export default function LectorHojas({ diseno, onLeida, onCerrar }) {
  const video = useRef(null)
  const ultima = useRef({ previa: null, aceptada: '' })
  const latest = useRef(onLeida)
  const [estado, setEstado] = useState('Abriendo la cámara…')
  const [mensaje, setMensaje] = useState('')
  const [error, setError] = useState('')
  const [sinCamara, setSinCamara] = useState(false)

  useEffect(() => {
    latest.current = onLeida
  }, [onLeida])

  async function aceptar(lectura) {
    try {
      setMensaje(await latest.current(lectura))
      setError('')
      navigator.vibrate?.(80)
    } catch (e) {
      setError(e.message)
    }
  }

  useEffect(() => {
    let detenido = false
    let stream
    let reloj
    const canvas = document.createElement('canvas')
    async function iniciar() {
      try {
        if (!navigator.mediaDevices?.getUserMedia) throw new Error('sin cámara')
        const { default: jsQR } = await import('jsqr')
        stream = await navigator.mediaDevices.getUserMedia({
          video: { facingMode: 'environment', width: { ideal: 1920 } },
          audio: false,
        })
        if (detenido) {
          stream.getTracks().forEach((t) => t.stop())
          return
        }
        video.current.srcObject = stream
        await video.current.play()
        setEstado('Pon la hoja entera en la pantalla, con sus 4 cuadrados negros.')

        const mirar = () => {
          if (detenido) return
          const v = video.current
          if (v?.readyState >= 2 && document.visibilityState === 'visible') {
            try {
              const lectura = leerHojaCompleta(
                pixeles(canvas, v, v.videoWidth, v.videoHeight, LADO_CAMARA),
                diseno,
                jsQR,
              )
              const memoria = ultima.current
              if (!lectura) {
                setEstado('Busco los 4 cuadrados negros de las esquinas…')
                memoria.previa = null
              } else if (lectura.varias) {
                setEstado('Veo más de una hoja: corta por la línea punteada o tapa la otra mitad.')
                memoria.previa = null
              } else if (!lectura.texto) {
                setEstado('Veo la hoja. Acércate un poco para leer el QR.')
                memoria.previa = null
              } else if (lectura.texto === memoria.aceptada) {
                setEstado('Hoja leída. Pon la siguiente.')
              } else if (mismas(lectura, memoria.previa)) {
                memoria.aceptada = lectura.texto
                memoria.previa = null
                aceptar(lectura)
              } else {
                memoria.previa = lectura
                setEstado('Leyendo… no muevas la hoja.')
              }
            } catch {
              // un cuadro que no se pudo leer no detiene la cámara
            }
          }
          if (!detenido) reloj = setTimeout(mirar, 300)
        }
        mirar()
      } catch (e) {
        if (detenido) return
        setSinCamara(true)
        setEstado(
          e.name === 'NotAllowedError'
            ? 'No hay permiso para la cámara. Puedes leer las hojas con fotos.'
            : 'La cámara en vivo no está disponible aquí. Puedes leer las hojas con fotos.',
        )
      }
    }
    iniciar()
    return () => {
      detenido = true
      clearTimeout(reloj)
      stream?.getTracks().forEach((t) => t.stop())
    }
    // La cámara se abre una vez por prueba: el diseño no cambia mientras se lee.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [])

  async function leerFotos(archivos) {
    const { default: jsQR } = await import('jsqr')
    const canvas = document.createElement('canvas')
    for (const archivo of archivos) {
      try {
        const imagen = await createImageBitmap(archivo)
        const lectura = leerHojaCompleta(
          pixeles(canvas, imagen, imagen.width, imagen.height, LADO_FOTO),
          diseno,
          jsQR,
        )
        imagen.close?.()
        if (!lectura)
          throw new Error(`${archivo.name}: no se ven los 4 cuadrados negros de la hoja.`)
        if (lectura.varias)
          throw new Error(`${archivo.name}: hay más de una hoja en la foto. Córtala por la línea punteada.`)
        if (!lectura.texto)
          throw new Error(`${archivo.name}: no se pudo leer el QR. Toma la foto más de cerca.`)
        await aceptar(lectura)
      } catch (e) {
        setError(e.message)
      }
    }
  }

  return (
    <section className="space-y-3" aria-label="Lector de hojas de respuestas">
      {!sinCamara ? (
        <video
          ref={video}
          muted
          playsInline
          className="mx-auto w-full max-w-lg rounded-xl bg-black"
          aria-label="Vista de la cámara"
        />
      ) : null}
      <p role="status" className="text-sm font-medium text-slate-700">
        {estado}
      </p>
      {mensaje ? (
        <p className="rounded-lg bg-primary/10 px-3 py-2 text-sm text-slate-800">{mensaje}</p>
      ) : null}
      {error ? (
        <p role="alert" className="text-sm text-danger">
          {error}
        </p>
      ) : null}
      <div className="flex flex-wrap gap-2">
        <label className="cursor-pointer rounded-lg border border-primary/40 px-3 py-2 text-sm font-semibold text-primary">
          📷 Leer con fotos
          <input
            type="file"
            accept="image/*"
            capture="environment"
            multiple
            className="sr-only"
            onChange={(e) => {
              leerFotos([...(e.target.files ?? [])])
              e.target.value = ''
            }}
          />
        </label>
        <Button variant="secondary" onClick={onCerrar}>
          Terminar de leer
        </Button>
      </div>
    </section>
  )
}
