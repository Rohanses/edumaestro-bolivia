// La cara de cada niño en «¿Quién juega hoy?» (dueño, 17-12-2026: «que puedan
// subir su foto o elegir alguna de las mascotas que tenemos para su perfil»).
//
// Se guarda SÓLO en este celular, como la mascota de los juegos: la foto de un
// niño no sube a ningún servidor. Si cambian de celular, se vuelve a elegir.

import { useState } from 'react'
import { FIGURITA_3D, img3d } from './imagenes3d.js'

const clave = (hijoId) => `familia-avatar:${hijoId}`

/** Todos los animales 3D que ya tiene la app, para elegir de cara. */
export const MASCOTAS_PERFIL = [
  ...Object.entries(FIGURITA_3D).map(([nombre, id]) => ({ id, nombre })),
  { id: 'gato', nombre: 'Gato' },
  { id: 'perro', nombre: 'Perro' },
  { id: 'cuy', nombre: 'Cuy' },
]

const MASCOTA_IDS = new Set(MASCOTAS_PERFIL.map((m) => m.id))

/**
 * Lo elegido para este niño: { tipo: 'mascota', id, src } o { tipo: 'foto', src },
 * o null (se muestra la inicial, como antes).
 */
export function leerAvatar(hijoId, almacen = globalThis.localStorage) {
  try {
    const v = JSON.parse(almacen?.getItem(clave(hijoId)) ?? 'null')
    if (v?.tipo === 'mascota' && MASCOTA_IDS.has(v.id)) return { ...v, src: img3d(v.id) }
    if (v?.tipo === 'foto' && /^data:image\/(jpeg|png|webp);base64,/.test(v.src ?? '')) return v
  } catch {
    // Dato roto o sin almacenamiento: la inicial de siempre.
  }
  return null
}

/** Guarda la elección (o la borra con null). Devuelve false si no hubo lugar. */
export function guardarAvatar(hijoId, valor, almacen = globalThis.localStorage) {
  try {
    if (!valor) almacen?.removeItem(clave(hijoId))
    else {
      const { tipo, id, src } = valor
      almacen?.setItem(
        clave(hijoId),
        JSON.stringify(tipo === 'foto' ? { tipo, src } : { tipo, id }),
      )
    }
    return true
  } catch {
    return false // celular sin espacio o modo privado
  }
}

export const LADO_FOTO = 256

/** Qué parte cuadrada de la foto se usa: el centro, del lado más corto. */
export function recorteCentrado(ancho, alto) {
  const lado = Math.min(ancho, alto)
  return { x: Math.round((ancho - lado) / 2), y: Math.round((alto - lado) / 2), lado }
}

/**
 * La foto del celular (a veces 4 MB) achicada a un cuadrado de 256 px en JPEG:
 * unos 20 KB, que caben de sobra en el celular y cargan al instante.
 */
export async function fotoAchicada(archivo) {
  const bmp = await createImageBitmap(archivo)
  const { x, y, lado } = recorteCentrado(bmp.width, bmp.height)
  const lienzo = document.createElement('canvas')
  lienzo.width = LADO_FOTO
  lienzo.height = LADO_FOTO
  lienzo.getContext('2d').drawImage(bmp, x, y, lado, lado, 0, 0, LADO_FOTO, LADO_FOTO)
  bmp.close?.()
  return lienzo.toDataURL('image/jpeg', 0.82)
}

/** Hook: el avatar de un niño y cómo cambiarlo. */
export function useAvatar(hijoId) {
  const [avatar, setAvatar] = useState(() => leerAvatar(hijoId))
  const cambiar = (valor) => {
    if (!guardarAvatar(hijoId, valor)) return false
    setAvatar(leerAvatar(hijoId))
    return true
  }
  return [avatar, cambiar]
}
