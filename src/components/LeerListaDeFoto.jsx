import { useState } from 'react'
import { leerFotoDeLista } from '../lib/listaDesdeFoto.js'

/**
 * «📷 Leer de una foto»: el maestro fotografía la lista impresa y lo leído cae
 * en el cuadro de «pegar la lista», para revisarlo antes de agregar. La foto
 * se lee en el celular y no se guarda ni se sube (ver lib/listaDesdeFoto.js).
 *
 * alLeer(texto, nombres) recibe una línea por estudiante. `leer` se puede
 * cambiar en las pruebas.
 */
export default function LeerListaDeFoto({ alLeer, alError, leer = leerFotoDeLista }) {
  const [avance, setAvance] = useState(null)

  async function alElegir(archivo) {
    if (!archivo) return
    setAvance(0)
    try {
      const { texto, nombres } = await leer(archivo, { alAvanzar: setAvance })
      if (!nombres) {
        alError?.(
          'No pude leer nombres en esa foto. Saca la foto de frente, con buena luz y sólo la hoja; la lista tiene que estar impresa, no escrita a mano.',
        )
        return
      }
      alLeer(texto, nombres)
    } catch {
      alError?.('No se pudo leer la foto. Revisa tu internet (la primera vez se baja el lector) y vuelve a intentar.')
    } finally {
      setAvance(null)
    }
  }

  const leyendo = avance !== null
  return (
    <label
      className={`cursor-pointer rounded-lg border border-primary/40 bg-primary/5 px-3 py-1 text-xs font-semibold text-primary hover:border-primary ${
        leyendo ? 'pointer-events-none opacity-70' : ''
      }`}
    >
      {leyendo ? `Leyendo la foto… ${Math.round(avance * 100)} %` : '📷 Leer de una foto'}
      <input
        type="file"
        accept="image/*"
        disabled={leyendo}
        onChange={(event) => {
          const archivo = event.target.files?.[0]
          // Para poder elegir la misma foto otra vez después de un error.
          event.target.value = ''
          alElegir(archivo)
        }}
        className="sr-only"
      />
    </label>
  )
}
