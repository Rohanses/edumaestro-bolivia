import { supabase, authReady } from './supabase.js'
import {
  ESCUDO_BOLIVIA_URL,
  escudoDeLaMarca,
  identidadParaDocumentos,
  normalizarIdentidad,
} from './identidadInstitucional.js'
import { aclararParaMarca, dataUrlDe } from './marcaDeAgua.js'

/**
 * Guardar y leer la identidad institucional del maestro.
 *
 * POR QUÉ en Storage y no en una columna: así sale sin migración (no hay que
 * tocar la base para publicarlo) y los escudos ya tienen dónde vivir. Todo va en
 * la carpeta del maestro dentro del bucket 'avatares', donde las políticas sólo
 * le dejan escribir a él (migración 2026-08-10-perfil-avatar-documentos.sql).
 * Ese bucket es de lectura pública: aquí sólo hay datos del colegio que ya van
 * impresos en sus documentos, nada personal.
 */

const BUCKET = 'avatares'
const RUTA = {
  datos: (uid) => `${uid}/identidad.json`,
  ue: (uid) => `${uid}/escudo-ue.png`,
  bolivia: (uid) => `${uid}/escudo-bolivia.png`,
}

async function usuarioActual() {
  await authReady
  const {
    data: { user },
  } = await supabase.auth.getUser()
  return user ?? null
}

function blobADataUrl(blob) {
  return new Promise((resolve, reject) => {
    const lector = new FileReader()
    lector.onload = () => resolve(lector.result)
    lector.onerror = () => reject(lector.error)
    lector.readAsDataURL(blob)
  })
}

// `download` va por la ruta autenticada, no por la URL pública: así no lee una
// copia vieja que haya quedado en la caché del CDN después de cambiar el escudo.
async function bajar(ruta) {
  const { data, error } = await supabase.storage.from(BUCKET).download(ruta)
  if (error || !data) return null
  return data
}

/**
 * La identidad guardada con sus imágenes listas para el Word y el PDF, o null
 * si el maestro todavía no la configuró. `perfil` aporta el nombre del colegio
 * y el distrito, que ya viven en su perfil.
 */
export async function cargarIdentidad(perfil = null) {
  const user = await usuarioActual()
  if (!user) return null
  const json = await bajar(RUTA.datos(user.id))
  if (!json) return null
  const identidad = normalizarIdentidad(JSON.parse(await json.text()))
  const [ue, bolivia] = await Promise.all([
    identidad.escudos.ue ? bajar(RUTA.ue(user.id)) : null,
    identidad.escudos.bolivia ? bajar(RUTA.bolivia(user.id)) : null,
  ])
  let p = perfil
  if (!p)
    ({ data: p } = await supabase
      .from('users')
      .select('unidad_educativa, distrito')
      .eq('id', user.id)
      .single())
  return {
    ...identidad,
    unidad_educativa: p?.unidad_educativa || '',
    distrito: p?.distrito || '',
    imagenes: {
      ue: ue ? await blobADataUrl(ue) : null,
      bolivia: bolivia ? await blobADataUrl(bolivia) : null,
    },
  }
}

/**
 * La identidad que usan los documentos: la guardada (o, si el maestro nunca la
 * configuró, los datos de su perfil) con el escudo de Bolivia incluido y la
 * marca de agua ya preparada. Nunca lanza: si algo falla, sale lo que haya.
 */
export async function cargarIdentidadParaDocumentos() {
  const guardada = await cargarIdentidad().catch(() => null)
  let perfil = null
  if (!guardada) {
    const user = await usuarioActual().catch(() => null)
    if (user) {
      const { data } = await supabase
        .from('users')
        .select('unidad_educativa, distrito')
        .eq('id', user.id)
        .single()
      perfil = data
    }
  }
  const bolivia = guardada?.imagenes?.bolivia ? null : await dataUrlDe(ESCUDO_BOLIVIA_URL)
  const sinMarca = identidadParaDocumentos(guardada, { perfil, bolivia })
  const marca = await aclararParaMarca(escudoDeLaMarca(sinMarca))
  return identidadParaDocumentos(sinMarca, { marca })
}

/**
 * Guarda los datos y los escudos que cambiaron. `escudos.ue` / `escudos.bolivia`:
 * un Blob PNG para reemplazarlo, `null` para quitarlo, `undefined` para dejarlo.
 */
export async function guardarIdentidad(identidad, escudos = {}) {
  const user = await usuarioActual()
  if (!user) throw new Error('Necesitas iniciar sesión.')
  const datos = normalizarIdentidad(identidad)
  for (const lado of ['ue', 'bolivia']) {
    const nuevo = escudos[lado]
    if (nuevo === undefined) continue
    if (nuevo === null) {
      await supabase.storage.from(BUCKET).remove([RUTA[lado](user.id)])
      datos.escudos[lado] = false
      continue
    }
    const { error } = await supabase.storage
      .from(BUCKET)
      .upload(RUTA[lado](user.id), nuevo, {
        upsert: true,
        contentType: 'image/png',
        cacheControl: '60',
      })
    if (error)
      throw new Error('No se pudo subir el escudo. Revisa tu conexión e inténtalo de nuevo.')
    datos.escudos[lado] = true
  }
  const { error } = await supabase.storage
    .from(BUCKET)
    .upload(RUTA.datos(user.id), new Blob([JSON.stringify(datos)], { type: 'application/json' }), {
      upsert: true,
      contentType: 'application/json',
      cacheControl: '60',
    })
  if (error) throw new Error('No se pudo guardar. Revisa tu conexión e inténtalo de nuevo.')
  return datos
}
