import { test } from '@playwright/test'

/**
 * Las credenciales de la cuenta de pruebas, en UN solo sitio.
 *
 * POR QUÉ EXISTE ESTE ARCHIVO. La contraseña estaba escrita como valor por
 * defecto en los cuatro specs, en la guía de desarrollo y en el SQL que crea la
 * cuenta: seis copias, y al ir a quitarla de «los dos sitios» que estaban
 * anotados aparecieron las otras cuatro. Con una copia sola, quitarla es un
 * cambio; con seis, es una búsqueda que alguien deja a medias.
 *
 * Es una cuenta REAL de producción —con su saldo y sus permisos— aunque no
 * tenga datos de nadie. Quien clonara el repositorio se la llevaba puesta.
 */
export const EMAIL = process.env.E2E_EMAIL
export const PASSWORD = process.env.E2E_PASSWORD

/**
 * Corta la suite si no hay credenciales. En CI es un ERROR —ahí tienen que
 * estar, y omitirlo en silencio dejaría el flujo crítico sin red durante meses
 * sin que nadie lo note— y en local sólo se omite, con el cómo configurarlo.
 *
 * Se llama en el cuerpo del módulo de cada spec, antes de definir los tests.
 */
export function exigirCredenciales() {
  if (EMAIL && PASSWORD) return
  const comoConfigurar =
    'Define E2E_EMAIL y E2E_PASSWORD (secrets del repositorio en CI, ' +
    '.env.local en tu máquina). Ver e2e/README.md.'
  if (process.env.CI) throw new Error(`Faltan las credenciales del E2E. ${comoConfigurar}`)
  test.skip(true, `E2E omitido: faltan las credenciales. ${comoConfigurar}`)
}
