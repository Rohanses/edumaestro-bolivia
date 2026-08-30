import { useEffect, useRef } from 'react'
import Modal from './ui/Modal.jsx'
import Button from './ui/Button.jsx'
import SelectorOrientacion from './SelectorOrientacion.jsx'
import { useCarga } from '../hooks/useCarga.js'

/**
 * Vista previa para los niveles con generador propio: Especial, Modular y
 * Multigrado. Hasta ahora no tenían ninguna —el maestro elegía la orientación
 * de la hoja y pagaba su crédito sin haber visto el documento.
 *
 * POR QUÉ RENDERIZA EL .docx DE VERDAD, y no una réplica en HTML como la vista
 * previa de Regular: cada uno de estos tres niveles tiene su propia parrilla, y
 * rehacerlas a mano significaría mantener seis versiones de la misma tabla —tres
 * en el generador y tres en la previa— que se desfasarían a la primera. Aquí se
 * genera el documento real y se dibuja: lo que se ve ES lo que se descarga.
 *
 * `generarBlob` es la función del nivel (`generarDocx*Blob`), la misma que usa
 * la descarga.
 */
export default function VistaPreviaDocx({
  open,
  onClose,
  datos,
  generarBlob,
  onConfirmar,
  orientacion = 'vertical',
  onCambiarOrientacion = null,
  titulo = 'Vista previa del documento',
}) {
  const contenedor = useRef(null)

  // `useCarga` en vez de un useState encendido dentro del efecto: el proyecto
  // dejó a cero los avisos de set-state-in-effect y este componente no los
  // reintroduce. La clave incluye la orientación porque gira el documento.
  const clave = open && datos ? `previa:${orientacion}:${datos?.area ?? ''}:${datos?.grado ?? ''}` : null
  const { data, error, loading } = useCarga(clave, async () => {
    const [{ renderAsync }, { blob }] = await Promise.all([
      import('docx-preview'),
      generarBlob(datos),
    ])
    return { renderAsync, blob }
  })

  // Dibujar es un efecto secundario sobre el DOM, no un estado: va aparte y sólo
  // cuando el documento ya está listo.
  useEffect(() => {
    if (!data || !contenedor.current) return
    contenedor.current.innerHTML = ''
    data
      .renderAsync(data.blob, contenedor.current, undefined, {
        className: 'docx',
        inWrapper: true,
        experimental: true,
      })
      .catch((e) => console.error('No se pudo dibujar la vista previa', e))
  }, [data])

  if (!open) return null

  return (
    <Modal
      open={open}
      onClose={onClose}
      title={titulo}
      size="full"
      footer={
        <div className="flex flex-col-reverse gap-2 sm:flex-row sm:items-center sm:justify-end">
          <p className="hidden text-xs text-slate-500 sm:mr-auto sm:block">
            Es el documento tal como se va a descargar. Revísalo antes de bajarlo.
          </p>
          <Button variant="secondary" onClick={onClose} className="w-full sm:w-auto">
            ← Volver al editor
          </Button>
          <Button onClick={onConfirmar} className="w-full sm:w-auto" disabled={loading}>
            ⬇️ Descargar .docx
          </Button>
        </div>
      }
    >
      {onCambiarOrientacion && (
        <div className="mb-3 flex flex-wrap items-center gap-2 border-b border-border pb-3">
          <SelectorOrientacion valor={orientacion} onCambiar={onCambiarOrientacion} />
        </div>
      )}

      {loading && (
        <p className="py-10 text-center text-sm text-slate-500">Preparando el documento…</p>
      )}
      {error && (
        <p className="py-10 text-center text-sm text-danger">
          No se pudo mostrar la vista previa. Puedes descargar el documento igual.
        </p>
      )}

      {/* La hoja se dibuja a su tamaño real; en pantalla chica se desplaza. */}
      <div
        className={`overflow-auto rounded-xl bg-slate-300/40 p-4 ${data ? '' : 'hidden'}`}
      >
        <div ref={contenedor} className="mx-auto w-fit" />
      </div>
    </Modal>
  )
}
