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
 * Omite los specs que necesitan la cuenta de pruebas cuando no hay credenciales.
 *
 * ANTES ESTO REVENTABA EN CI, Y SALIÓ PEOR EL REMEDIO. La idea era que faltar
 * los secrets no pasara desapercibido: mejor un error que un salto silencioso.
 * Pero lanzar en el cuerpo del módulo tumba la CORRIDA ENTERA de Playwright, no
 * sólo ese archivo. Resultado real (13-09 al 23-09-2026): los cuatro specs que
 * piden cuenta y los SEIS que no la piden dejaron de correr por igual, y el
 * check quedó diez días en rojo fijo. Un check siempre rojo no avisa de nada:
 * deja de mirarse, y encima escondía que el resto tampoco se estaba probando.
 *
 * Ahora se omiten sólo estos specs, los demás corren y dan señal de verdad, y
 * de que faltan los secrets avisa el workflow —en el resumen del run y como
 * warning—, que es donde se ve sin bloquear nada.
 *
 * Se llama en el cuerpo del módulo de cada spec, antes de definir los tests.
 */
export function exigirCredenciales() {
  if (EMAIL && PASSWORD) return
  test.skip(
    true,
    'Necesita la cuenta de pruebas. Define E2E_EMAIL y E2E_PASSWORD ' +
      '(secrets del repositorio en CI, .env.local en tu máquina). Ver e2e/README.md.',
  )
}

/** ¿Hay cuenta de pruebas? Lo usa el workflow para avisar de lo que no se cubre. */
export const hayCredenciales = () => Boolean(EMAIL && PASSWORD)
