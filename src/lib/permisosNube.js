import { supabase, authReady } from './supabase.js'
import { BYTES_MAXIMOS, fotosDelTipo, marcarRechazada, marcarSubida } from './fotosCuaderno.js'

/**
 * La copia en la cuenta de las fotos de los permisos (bucket privado
 * `permisos-cuaderno`, migración 2026-10-30-permisos-cuaderno.sql).
 *
 * La foto se guarda PRIMERO en el celular (fotosCuaderno.js) y sube cuando hay
 * señal: en el aula rural sin internet el maestro marca la licencia igual, y
 * la foto espera. Si la subida falla, se queda como pendiente y se reintenta
 * la próxima vez que se abra el cuaderno con señal.
 */
export const BUCKET_PERMISOS = 'permisos-cuaderno'
export const TOPE_PERMISOS = 200
export const TIPOS_ACEPTADOS = ['image/jpeg', 'image/png', 'image/webp']

/**
 * ¿La cuenta acepta esta foto? El bucket sólo toma JPG, PNG o WebP de hasta
 * 400 KB. Sin tipo se manda como JPEG, como antes.
 */
export const cabeEnLaCuenta = (blob) =>
  Boolean(blob) && (!blob.type || TIPOS_ACEPTADOS.includes(blob.type)) && (blob.size ?? 0) <= BYTES_MAXIMOS

export const AVISO_RECHAZADA =
  'Una foto de permiso no se puede subir a tu cuenta (formato o tamaño). Quedó en este celular; para tener respaldo, quítala y tómala de nuevo con la cámara.'

/**
 * ¿El servidor rechazó la foto en sí (formato o tamaño)? Eso no se arregla con
 * señal. Sin red o con el tope lleno (403 de la regla de acceso) sí se espera.
 */
export function esRechazoDeLaFoto(error) {
  const estado = Number(error?.status ?? error?.statusCode)
  if (estado === 413 || estado === 415) return true
  return /mime|payload too large|too large|size exceeded|maximum allowed size/i.test(String(error?.message ?? ''))
}

/** Un resumen del estudiante: la ruta en el servidor no lleva su nombre ni su RUDE. */
export async function resumenDeClave(clave) {
  const datos = new TextEncoder().encode(String(clave))
  const r = await crypto.subtle.digest('SHA-256', datos)
  return [...new Uint8Array(r)]
    .slice(0, 10)
    .map((b) => b.toString(16).padStart(2, '0'))
    .join('')
}

export const rutaPermiso = (userId, foto, resumen) =>
  `${userId}/${String(foto.cursoId).replace(/[^\w-]/g, '_')}/${foto.fecha}/${resumen}.jpg`

/**
 * Sube los permisos que esperan señal. Devuelve { subidas, pendientes, rechazadas }.
 *
 * Una foto que la cuenta no acepta (una HEIC que el celular no pudo achicar)
 * se marca rechazada y se sigue con las demás: antes cortaba la fila y ningún
 * permiso posterior subía nunca (auditoría 30-10-2026).
 */
export async function subirPermisosPendientes(userId) {
  if (!userId || (typeof navigator !== 'undefined' && navigator.onLine === false)) {
    return { subidas: 0, pendientes: null, rechazadas: 0 }
  }
  await authReady
  const pendientes = (await fotosDelTipo(userId, 'permiso')).filter((f) => !f.subida && !f.rechazada)
  let subidas = 0
  let rechazadas = 0
  for (const foto of pendientes) {
    if (!cabeEnLaCuenta(foto.blob)) {
      await marcarRechazada(userId, foto.id)
      rechazadas += 1
      continue
    }
    const ruta = rutaPermiso(userId, foto, await resumenDeClave(foto.clave))
    const { error } = await supabase.storage
      .from(BUCKET_PERMISOS)
      .upload(ruta, foto.blob, { upsert: true, contentType: foto.blob.type || 'image/jpeg' })
    if (error && esRechazoDeLaFoto(error)) {
      await marcarRechazada(userId, foto.id)
      rechazadas += 1
      continue
    }
    // Sin red, con el tope lleno o sin el bucket todavía: queda pendiente.
    if (error) break
    await marcarSubida(userId, foto.id)
    subidas += 1
  }
  return { subidas, pendientes: pendientes.length - subidas - rechazadas, rechazadas }
}

/** Borra de la cuenta la copia de un permiso (al quitar su foto). */
export async function borrarPermisoDeLaNube(userId, foto) {
  if (!userId || !foto?.subida) return
  await authReady
  const ruta = rutaPermiso(userId, foto, await resumenDeClave(foto.clave))
  await supabase.storage.from(BUCKET_PERMISOS).remove([ruta])
}

/** Borra todos los permisos del maestro en la cuenta. */
export async function borrarTodosLosPermisosDeLaNube(userId) {
  if (!userId) return
  await authReady
  const fotos = (await fotosDelTipo(userId, 'permiso')).filter((f) => f.subida)
  const rutas = []
  for (const f of fotos) rutas.push(rutaPermiso(userId, f, await resumenDeClave(f.clave)))
  for (let i = 0; i < rutas.length; i += 100) {
    await supabase.storage.from(BUCKET_PERMISOS).remove(rutas.slice(i, i + 100))
  }
}

/**
 * En un celular nuevo: trae de la cuenta los permisos que faltan aquí. La ruta
 * sólo tiene el resumen del estudiante; se reconoce volviendo a calcular el de
 * cada estudiante de la lista del curso.
 * @returns cuántos permisos trajo
 */
export async function traerPermisosDeLaNube({ userId, cursos = [], claveDe, guardar, yaEstan = new Set() }) {
  if (!userId) return 0
  await authReady
  const listar = async (carpeta) => {
    const { data, error } = await supabase.storage.from(BUCKET_PERMISOS).list(carpeta, { limit: 1000 })
    if (error) throw new Error('No se pudo leer tus permisos guardados en la cuenta.')
    return data ?? []
  }
  let traidos = 0
  for (const curso of cursos) {
    const carpetaCurso = `${userId}/${String(curso.id).replace(/[^\w-]/g, '_')}`
    const fechas = await listar(carpetaCurso)
    if (!fechas.length) continue
    const claveDeResumen = new Map()
    for (const s of curso.students ?? []) {
      const clave = claveDe(s, curso)
      claveDeResumen.set(await resumenDeClave(clave), clave)
    }
    for (const { name: fecha } of fechas) {
      for (const { name: archivo } of await listar(`${carpetaCurso}/${fecha}`)) {
        const clave = claveDeResumen.get(archivo.replace(/\.jpg$/, ''))
        if (!clave || yaEstan.has(`${curso.id}|${fecha}|${clave}`)) continue
        const { data: blob, error } = await supabase.storage
          .from(BUCKET_PERMISOS)
          .download(`${carpetaCurso}/${fecha}/${archivo}`)
        if (error || !blob) continue
        await guardar({ tipo: 'permiso', cursoId: curso.id, fecha, clave, subida: true }, blob)
        traidos += 1
      }
    }
  }
  return traidos
}
