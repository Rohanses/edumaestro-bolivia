// La mascota (dueño, 15-11-2026): cuando el niño gana una figurita del álbum,
// puede elegirla de compañera y reemplaza a Kusi, la llamita, en sus juegos.
// Se guarda en el celular por hijo; siempre se puede volver a Kusi.

import { createContext, useContext } from 'react'
import { FIGURITA_3D, KUSI } from './imagenes3d.js'

const clave = (hijoId) => `familia-mascota:${hijoId}`

export const KUSI_MASCOTA = { img: KUSI, nombre: 'Kusi', figurita: null }

/** La mascota que corresponde a una figurita del álbum (por su nombre). */
export function mascotaDe(figurita) {
  if (!figurita || !FIGURITA_3D[figurita] || figurita === 'Llama') return KUSI_MASCOTA
  return { img: FIGURITA_3D[figurita], nombre: figurita, figurita }
}

/** La figurita elegida de mascota en este celular, o null (= Kusi). */
export function leerMascota(hijoId) {
  try {
    const v = localStorage.getItem(clave(hijoId))
    return v && FIGURITA_3D[v] ? v : null
  } catch {
    return null
  }
}
export function guardarMascota(hijoId, figurita) {
  try {
    if (figurita) localStorage.setItem(clave(hijoId), figurita)
    else localStorage.removeItem(clave(hijoId))
  } catch {
    /* sin almacenamiento: vale mientras la pantalla siga abierta */
  }
}

export const MascotaCtx = createContext({ ...KUSI_MASCOTA, elegir: () => {} })
export const useMascota = () => useContext(MascotaCtx)
