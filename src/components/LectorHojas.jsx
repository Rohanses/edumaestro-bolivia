import { useEffect, useRef, useState } from 'react'
import Button from './ui/Button.jsx'
import { leerHojaConLector } from '../lib/leerHojaRespuestas.js'
import { crearLector, cuadroDe } from '../lib/lectorCodigos.js'

// El cuadro de la cámara ya NO se achica a 1280 (10-11-2026): el QR de la hoja
// quedaba con dos píxeles por cuadrito y no se leía. Las burbujas se miden
// igual a 1000 (aGris achica por su cuenta); el QR, a resolución completa.
const LADO_CAMARA = 1920
const LADO_FOTO = 3000

const mismas = (a, b) =>
  a && b && a.texto === b.texto && a.respuestas.join() === b.respuestas.join()

/**
 * La cámara que lee hojas de respuestas, una tras otra.
 *
 * El QR lo lee ZXing (lectorCodigos.js) desde el 10-11-2026: con jsQR y el
 * cuadro achicado, en una prueba con la hoja real sólo se leía si la hoja
 * llenaba la pantalla y estaba perfectamente enfocada. Sobre la imagen se
 * dibuja el contorno de la hoja: amarillo mientras lee, verde al aceptarla.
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
  const lienzo = useRef(null)
  const ultima = useRef({ previa: null, aceptada: '' })
  const latest = useRef(onLeida)
  const lectorRef = useRef(null)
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

    /** El contorno de la hoja sobre el video (esquinas en píxeles del cuadro). */
    function contorno(esquinas, ancho, alto, color) {
      const v = video.current
      const c = lienzo.current
      if (!v || !c) return
      const w = v.clientWidth
      const h = v.clientHeight
      if (c.width !== w || c.height !== h) {
        c.width = w
        c.height = h
      }
      const ctx = c.getContext('2d')
      ctx.clearRect(0, 0, w, h)
      if (!esquinas) return
      const [ai, ad, bi, bd] = esquinas
      ctx.strokeStyle = color
      ctx.lineWidth = 4
      ctx.beginPath()
      ;[ai, ad, bd, bi].forEach((p, i) =>
        i ? ctx.lineTo((p.x / ancho) * w, (p.y / alto) * h) : ctx.moveTo((p.x / ancho) * w, (p.y / alto) * h),
      )
      ctx.closePath()
      ctx.stroke()
    }

    async function iniciar() {
      try {
        if (!navigator.mediaDevices?.getUserMedia) throw new Error('sin cámara')
        const preparandoLector = crearLector()
        stream = await navigator.mediaDevices.getUserMedia({
          video: { facingMode: 'environment', width: { ideal: 1920 }, height: { ideal: 1080 } },
          audio: false,
        })
        if (detenido) {
          stream.getTracks().forEach((t) => t.stop())
          return
        }
        video.current.srcObject = stream
        await video.current.play()
        setEstado('Cargando el lector…')
        const lector = await preparandoLector
        lectorRef.current = lector
        if (detenido) {
          lector.cerrar()
          return
        }
        setEstado('Pon la hoja entera en la pantalla, con sus 4 cuadrados negros.')

        const mirar = async () => {
          if (detenido) return
          const v = video.current
          if (v?.readyState >= 2 && v.videoWidth && document.visibilityState === 'visible') {
            try {
              const { imagen } = cuadroDe(v, v.videoWidth, v.videoHeight, canvas, LADO_CAMARA)
              const { width: ancho, height: alto } = imagen
              const lectura = await leerHojaConLector(imagen, diseno, (im) => lector.leer(im))
              if (detenido) return
              const memoria = ultima.current
              if (!lectura) {
                setEstado('Busco los 4 cuadrados negros de las esquinas…')
                memoria.previa = null
                contorno(null)
              } else if (lectura.varias) {
                setEstado('Veo más de una hoja: corta por la línea punteada o tapa la otra mitad.')
                memoria.previa = null
                contorno(null)
              } else if (!lectura.texto) {
                setEstado('Veo la hoja. Acércate un poco para leer el QR.')
                memoria.previa = null
                contorno(lectura.esquinas, ancho, alto, '#f59e0b')
              } else if (lectura.texto === memoria.aceptada) {
                setEstado('Hoja leída ✓. Pon la siguiente.')
                contorno(lectura.esquinas, ancho, alto, '#16a34a')
              } else if (mismas(lectura, memoria.previa)) {
                memoria.aceptada = lectura.texto
                memoria.previa = null
                contorno(lectura.esquinas, ancho, alto, '#16a34a')
                await aceptar(lectura)
              } else {
                memoria.previa = lectura
                setEstado('Leyendo… no muevas la hoja.')
                contorno(lectura.esquinas, ancho, alto, '#f59e0b')
              }
            } catch {
              // un cuadro que no se pudo leer no detiene la cámara
            }
          }
          if (!detenido) reloj = setTimeout(mirar, 150)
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
      lectorRef.current?.cerrar()
      lectorRef.current = null
      stream?.getTracks().forEach((t) => t.stop())
    }
    // La cámara se abre una vez por prueba: el diseño no cambia mientras se lee.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [])

  async function leerFotos(archivos) {
    const canvas = document.createElement('canvas')
    // Sin cámara en vivo no hay lector abierto: se arma uno para estas fotos.
    const propio = lectorRef.current ? null : await crearLector()
    const lector = lectorRef.current ?? propio
    try {
      for (const archivo of archivos) {
        try {
          const imagen = await createImageBitmap(archivo)
          const { imagen: pixeles } = cuadroDe(imagen, imagen.width, imagen.height, canvas, LADO_FOTO)
          imagen.close?.()
          const lectura = await leerHojaConLector(pixeles, diseno, (im) => lector.leer(im))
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
    } finally {
      propio?.cerrar()
    }
  }

  return (
    <section className="space-y-3" aria-label="Lector de hojas de respuestas">
      {!sinCamara ? (
        <div className="relative mx-auto w-full max-w-lg">
          <video
            ref={video}
            muted
            playsInline
            className="block w-full rounded-xl bg-black"
            aria-label="Vista de la cámara"
          />
          <canvas ref={lienzo} className="pointer-events-none absolute inset-0 h-full w-full" aria-hidden="true" />
        </div>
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
