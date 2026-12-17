import { useEffect, useState } from 'react'
import { alHaberVersionNueva, buscarVersionNueva } from '../lib/versionNueva.js'
import {
  alPoderInstalar,
  esIOS,
  estaInstalada,
  instalar,
  instalarMasTarde,
  marcarNovedadVista,
  novedadPorMostrar,
  ofrecerInstalarAhora,
  sePuedeInstalar,
} from '../lib/appChispa.js'

const ESPERA_INSTALAR_MS = 12000

/**
 * Los tres avisos de CHISPA como app: versión nueva lista, lo nuevo de la
 * última versión e «Instala CHISPA». Uno a la vez, en ese orden, para no tapar
 * la pantalla de un niño con tres carteles.
 */
export default function AvisosChispa() {
  const [versionLista, setVersionLista] = useState(false)
  const [novedad, setNovedad] = useState(() => novedadPorMostrar())
  const [instalable, setInstalable] = useState(false)
  const [verIOS, setVerIOS] = useState(false)

  useEffect(() => alHaberVersionNueva(() => setVersionLista(true)), [])

  useEffect(() => {
    if (estaInstalada() || !ofrecerInstalarAhora()) return undefined
    // No apenas abre: primero que vea CHISPA, después se le ofrece guardarla.
    const t = setTimeout(() => setInstalable(sePuedeInstalar() || esIOS()), ESPERA_INSTALAR_MS)
    const dejar = alPoderInstalar((puede) => setInstalable(puede))
    return () => {
      clearTimeout(t)
      dejar()
    }
  }, [])

  if (versionLista) {
    return (
      <div className="aviso-chispa aviso-chispa-version" role="status">
        <span className="text-2xl" aria-hidden="true">
          ✨
        </span>
        <p className="flex-1 text-sm font-bold">¡Hay una versión nueva de CHISPAS!</p>
        <button
          type="button"
          className="aviso-chispa-boton"
          onClick={() => {
            setVersionLista(false)
            buscarVersionNueva()
          }}
        >
          Actualizar
        </button>
      </div>
    )
  }

  if (novedad) {
    const cerrar = () => {
      marcarNovedadVista(novedad.id)
      setNovedad(null)
    }
    return (
      <div
        className="aviso-chispa-fondo"
        role="dialog"
        aria-modal="true"
        aria-labelledby="novedad-chispa"
      >
        <div className="aviso-chispa aviso-chispa-novedad">
          <img src="/marca-chispa/app-gamer-192.png" alt="" className="h-16 w-16 rounded-2xl" />
          <p className="aviso-chispa-etiqueta">¡CHISPAS se actualizó!</p>
          <h2 id="novedad-chispa" className="text-xl">
            {novedad.titulo}
          </h2>
          <ul className="space-y-1 text-left text-sm">
            {novedad.puntos.map((p) => (
              <li key={p}>⭐ {p}</li>
            ))}
          </ul>
          <button type="button" className="aviso-chispa-boton w-full" onClick={cerrar}>
            ¡Genial!
          </button>
        </div>
      </div>
    )
  }

  if (instalable) {
    const despues = () => {
      instalarMasTarde()
      setInstalable(false)
      setVerIOS(false)
    }
    return (
      <div
        className="aviso-chispa aviso-chispa-instalar"
        role="dialog"
        aria-label="Instalar CHISPAS"
      >
        <img src="/marca-chispa/app-gamer-192.png" alt="" className="h-12 w-12 rounded-xl" />
        <div className="flex-1">
          <p className="text-sm font-bold">Instala CHISPAS en tu celular</p>
          {verIOS ? (
            <p className="text-xs">
              Toca <b>Compartir</b> (el cuadrado con flecha) y luego <b>«Agregar a inicio»</b>.
            </p>
          ) : (
            <p className="text-xs">Ábrela con un toque, como cualquier juego.</p>
          )}
        </div>
        <div className="flex flex-col gap-1">
          {!verIOS && (
            <button
              type="button"
              className="aviso-chispa-boton"
              onClick={async () => {
                if (sePuedeInstalar()) {
                  await instalar()
                  setInstalable(false)
                } else setVerIOS(true)
              }}
            >
              Instalar
            </button>
          )}
          <button type="button" className="text-xs underline" onClick={despues}>
            {verIOS ? 'Entendido' : 'Ahora no'}
          </button>
        </div>
      </div>
    )
  }

  return null
}
