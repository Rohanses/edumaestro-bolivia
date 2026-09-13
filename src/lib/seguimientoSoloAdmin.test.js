import { readFileSync, readdirSync } from 'node:fs'
import { describe, it, expect } from 'vitest'

/**
 * El seguimiento educativo sale primero SÓLO para la cuenta de administración.
 *
 * Es una función nueva y grande —lista de estudiantes, portal de familias,
 * documentos— que se estrena en producción con los 336 maestros usando la app
 * todos los días. Mientras se rueda, ni la ruta ni el menú deben llegarles: un
 * maestro que entra a «Mi aula», carga su curso y luego se encuentra con que
 * algo cambió, pierde trabajo de verdad.
 *
 * Esto se mira sobre el ARCHIVO y no montando la app a propósito: lo que hay
 * que impedir es que alguien saque el envoltorio sin darse cuenta, y eso se ve
 * en el código. Cuando se abra a todos, este archivo se borra entero.
 */

const app = readFileSync('src/App.jsx', 'utf8')
const layout = readFileSync('src/components/Layout.jsx', 'utf8')

/** El trozo de App.jsx que declara esa ruta, con lo que la envuelve. */
const rutaDe = (path) => {
  const i = app.indexOf(`path="${path}"`)
  return i === -1 ? '' : app.slice(Math.max(0, i - 220), i + 220)
}

describe('las dos pantallas nuevas son sólo para administración', () => {
  for (const ruta of ['/seguimiento', '/familias']) {
    it(`la ruta ${ruta} va envuelta en RutaAdmin`, () => {
      const trozo = rutaDe(ruta)
      expect(trozo, `${ruta} ya no está declarada en App.jsx`).not.toBe('')
      expect(trozo, `${ruta} quedó abierta a cualquier maestro`).toContain('<RutaAdmin>')
    })
  }

  it('no aparecen en el menú de las maestras y maestros', () => {
    // ITEMS es el menú de todos; ITEMS_ADMIN sólo se añade con rol admin.
    const items = layout.slice(layout.indexOf('const ITEMS = ['), layout.indexOf('const ITEMS_ADMIN'))
    expect(items, '«Mi aula» volvió al menú de todos').not.toContain("to: '/seguimiento'")
    expect(items, '«Familias» volvió al menú de todos').not.toContain("to: '/familias'")
  })

  it('sí aparecen para quien es admin', () => {
    expect(layout).toContain("to: '/seguimiento'")
    expect(layout).toContain("to: '/familias'")
    expect(layout).toMatch(/rol === 'admin'[\s\S]{0,80}ITEMS_ADMIN/)
  })
})

describe('ningún enlace lleva a los maestros hasta el seguimiento', () => {
  // El Cuaderno pedagógico tuvo un botón «Abrir seguimiento continuo» a la vista
  // de todos desde el 9 de septiembre: el cerrojo de la ruta los devolvía al
  // Inicio, pero el módulo quedaba anunciado y el botón parecía roto.
  const carpetas = ['src/pages', 'src/components']
  const archivos = carpetas.flatMap((c) =>
    readdirSync(c)
      .filter((f) => f.endsWith('.jsx'))
      .map((f) => `${c}/${f}`),
  )

  for (const archivo of archivos) {
    if (/SeguimientoEducativo|Familias|Layout/.test(archivo)) continue
    const codigo = readFileSync(archivo, 'utf8')
    const usos = [...codigo.matchAll(/["'`]\/(seguimiento|familias)["'`]/g)]
    if (!usos.length) continue
    it(`${archivo} sólo enlaza al seguimiento para administración`, () => {
      for (const u of usos) {
        const antes = codigo.slice(Math.max(0, u.index - 300), u.index)
        expect(antes, `enlace a /${u[1]} sin comprobar el rol`).toMatch(/esAdmin|rol === ['"]admin['"]/)
      }
    })
  }
})
