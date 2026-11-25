/**
 * «El termómetro del Illimani» (patio de juegos, 6.°): números enteros con la
 * temperatura, que es donde los niños ya los conocen. Subir y bajar cruzando
 * el cero y la diferencia entre dos temperaturas.
 */
import { RETOS, elegir, opcionesNum, rnd, veces } from './comun.js'

export const APRENDIZAJE_TERMOMETRO = { 6: 'mat-6-n-f1' }
export const MIN_T = -15
export const MAX_T = 15

export const modosTermometro = () => [
  {
    k: 'termometro',
    nombre: 'Temperaturas de Bolivia',
    d: 'Sube y baja la temperatura, también bajo cero.',
    ic: '🌡️',
  },
]

const LUGARES_FRIOS = [
  'el nevado Illimani',
  'Uyuni de noche',
  'el Sajama',
  'Charaña',
  'la cumbre del Huayna Potosí',
]
const LUGARES_CALIDOS = ['Santa Cruz', 'Trinidad', 'Cobija', 'Riberalta', 'Yacuiba']
// Pocos grados sobre cero: en el Oriente nunca hace tanto frío, en el altiplano sí.
const LUGARES_FRESCOS = ['El Alto de madrugada', 'Oruro', 'Potosí', 'La Paz en invierno']
const fmt = (t) => (t < 0 ? `−${-t}` : String(t))
export const grados = (t) => `${fmt(t)}\u00a0°C`

function reto(nivel) {
  const k = { N: 0, P: 1, L: 2, OK: 2 }[nivel] ?? 0
  const tipo = elegir([['marcar', 'cambio'], ['cambio'], ['cambio', 'diferencia']][k])
  if (tipo === 'marcar') {
    const t = rnd(-12, 12) || -5
    return {
      tipo,
      meta: t,
      inicio: 0,
      lugar: elegir(t < 0 ? LUGARES_FRIOS : t < 10 ? LUGARES_FRESCOS : LUGARES_CALIDOS),
    }
  }
  if (tipo === 'cambio') {
    // En 🌿 y ⭐ siempre cruza el cero, que es lo que cuesta.
    const sube = Math.random() < 0.6
    let inicio
    let d
    if (nivel === 'N') {
      inicio = rnd(-8, 8)
      d = rnd(2, 10)
    } else {
      inicio = sube ? rnd(-10, -1) : rnd(1, 10)
      d = Math.abs(inicio) + rnd(1, 5)
    }
    const meta = inicio + (sube ? d : -d)
    if (meta < MIN_T || meta > MAX_T) return reto(nivel)
    return {
      tipo,
      inicio,
      d: Math.abs(meta - inicio),
      sube: meta > inicio,
      meta,
      lugar: elegir(LUGARES_FRIOS),
    }
  }
  const a = rnd(-12, -1)
  const b = rnd(1, 14)
  return {
    tipo,
    frio: a,
    calor: b,
    fl: elegir(LUGARES_FRIOS),
    cl: elegir(LUGARES_CALIDOS),
    meta: b - a,
    opciones: opcionesNum(b - a, { trampas: [b + a, Math.abs(b + a)], min: 1 }),
  }
}

export const armarTermometro = (_grado, nivel) => veces(RETOS, () => reto(nivel))
export const inicialTermometro = (r) => (r.tipo === 'diferencia' ? null : r.inicio)

export function enunciadoTermometro(r) {
  if (r.tipo === 'marcar')
    return {
      titulo: `En ${r.lugar} hay ${grados(r.meta)}`,
      sub: 'Mueve el termómetro hasta esa temperatura.',
    }
  if (r.tipo === 'cambio')
    return {
      titulo: `Hay ${grados(r.inicio)}. ${r.sube ? 'Sube' : 'Baja'} ${r.d} grados.`,
      sub: `${r.sube ? 'Sale el sol' : 'Llega la noche'} en ${r.lugar}. ¿Cuánto marca ahora?`,
    }
  return {
    titulo: `¿Cuántos grados de diferencia?`,
    sub: `En ${r.fl} hay ${grados(r.frio)} y en ${r.cl} hay ${grados(r.calor)}.`,
  }
}

export function revisarTermometro(r, v) {
  if (v == null) return { ok: false, msg: 'Elige una respuesta.' }
  if (v === r.meta)
    return {
      ok: true,
      msg:
        r.tipo === 'diferencia'
          ? `¡Sí! Del ${grados(r.frio)} al 0 hay ${-r.frio} y del 0 al ${grados(r.calor)} hay ${r.calor}: ${-r.frio} + ${r.calor} = ${r.meta}.`
          : `¡Sí! Marca ${grados(r.meta)}.`,
    }
  if (r.tipo === 'diferencia')
    return { ok: false, msg: 'Esa no. Cuenta los grados de una temperatura a la otra.' }
  return { ok: false, msg: `Marca ${grados(v)}. ${v < r.meta ? 'Falta subir.' : 'Falta bajar.'}` }
}

export function pistaTermometro(r) {
  if (r.tipo === 'marcar')
    return r.meta < 0
      ? 'Bajo cero: baja del 0 hacia los números con −.'
      : 'Sobre cero: sube desde el 0.'
  if (r.tipo === 'cambio')
    return r.sube
      ? `Desde ${grados(r.inicio)}, sube de a uno ${r.d} veces. Al llegar al 0 sigue contando hacia arriba.`
      : `Desde ${grados(r.inicio)}, baja de a uno ${r.d} veces. Pasado el 0 vienen los números con −.`
  return `Cuenta en dos partes: del ${grados(r.frio)} al 0, y del 0 al ${grados(r.calor)}. Después suma.`
}
export const respuestaTermometro = (r) => r.meta
