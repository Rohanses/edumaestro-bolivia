import { useSyncExternalStore } from 'react'
import { fetchCategorias } from '../lib/bibliotecaQueries.js'
import { useCarga } from './useCarga.js'

/**
 * Categorías activas de la Biblioteca (tabla `biblioteca_categorias`, editable
 * por el admin desde el panel).
 *
 * La carga se delega a `useCarga` (sin setState dentro del efecto). Para que un
 * cambio del admin se refleje en el resto de la app, `invalidarCategorias()`
 * sube una versión global que forma parte de la clave de carga; los componentes
 * se enteran con `useSyncExternalStore` (suscripción idiomática, sin fugas).
 *
 * Devuelve { categorias, loading } más helpers `etiqueta(id)` / `emoji(id)`
 * resueltos contra la lista viva (con respaldo al id crudo).
 */
let version = 0
const suscriptores = new Set()

const suscribir = (fn) => {
  suscriptores.add(fn)
  return () => suscriptores.delete(fn)
}
const leerVersion = () => version

export function invalidarCategorias() {
  version += 1
  suscriptores.forEach((fn) => fn())
}

export function useCategoriasBiblioteca() {
  const v = useSyncExternalStore(suscribir, leerVersion, leerVersion)
  const { data, loading } = useCarga(`bib-categorias:${v}`, () => fetchCategorias())
  const categorias = data ?? []

  const etiqueta = (id) => categorias.find((c) => c.id === id)?.etiqueta ?? id
  const emoji = (id) => categorias.find((c) => c.id === id)?.emoji ?? '📎'

  return { categorias, loading, etiqueta, emoji }
}
