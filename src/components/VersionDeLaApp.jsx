import { useState } from 'react'
import {
  VERSION_APP,
  buscarVersionNueva,
  recargarDesdeCero,
  versionEsperando,
} from '../lib/versionNueva.js'

/**
 * Qué versión de la app tiene este equipo, y un botón para pedir la última.
 *
 * POR QUÉ. «No veo los cambios en mi celular» no se podía comprobar: la versión
 * sólo existía en los archivos del servidor, así que ni el maestro ni nosotros
 * sabíamos si estaba viendo lo de hoy o lo de la semana pasada (23-09-2026). Con
 * la fecha a la vista se compara en un segundo, y con el botón se resuelve sin
 * tener que explicarle a nadie cómo se vacía la caché del navegador.
 */
export default function VersionDeLaApp({ className = '' }) {
  const [estado, setEstado] = useState('') // '' | 'buscando' | 'aldia' | 'llegando' | 'sin-sw'

  const buscar = async () => {
    setEstado('buscando')
    setEstado(await buscarVersionNueva())
  }

  const mensaje = {
    buscando: 'Buscando…',
    llegando: 'Llegó una versión nueva: la app se está recargando.',
    aldia: 'Ya tienes la última versión.',
    'sin-sw': 'No se pudo comprobar. Prueba a recargar la app.',
  }[estado]

  return (
    <div className={`text-[11px] text-slate-400 ${className}`}>
      <p>
        <span>Versión {VERSION_APP}</span>
        <span className="mx-1.5">·</span>
        <button
          type="button"
          onClick={buscar}
          disabled={estado === 'buscando'}
          className="py-1.5 underline hover:text-primary disabled:opacity-60"
        >
          {versionEsperando() ? 'Aplicar la versión nueva' : 'Buscar la versión nueva'}
        </button>
      </p>
      {mensaje ? <p className="mt-1 text-slate-500">{mensaje}</p> : null}
      {estado === 'aldia' || estado === 'sin-sw' ? (
        <p className="mt-1">
          ¿Sigues viendo la app como antes?{' '}
          <button
            type="button"
            onClick={recargarDesdeCero}
            className="underline hover:text-primary"
          >
            Vaciar y volver a cargar
          </button>
          . No borra tus PDC ni tus listas.
        </p>
      ) : null}
    </div>
  )
}
