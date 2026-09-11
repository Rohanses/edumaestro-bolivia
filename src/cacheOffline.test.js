import { readFileSync } from 'node:fs'
import { describe, it, expect } from 'vitest'

/**
 * Qué se guarda para trabajar sin señal, y qué no.
 *
 * Aquí hay dos cosas que tiran en sentidos opuestos y las dos importan:
 *
 * · El maestro en aula rural abre su PDC con datos móviles flojos. Si la
 *   ventana de temas sale en blanco, no hay plan. El CATÁLOGO tiene que estar
 *   guardado.
 * · La caché del navegador NO distingue cuentas. Guardar respuestas
 *   autenticadas —los PDC, el perfil, los créditos, los comprobantes— hacía que
 *   en un equipo compartido el siguiente en entrar pudiera ver lo del anterior.
 *
 * La línea está en el nombre de la tabla: `cat_*` es el currículo oficial, el
 * mismo para todas y todos, y no lleva el dato de nadie. Todo lo demás, no se
 * guarda. Esto se mira sobre la configuración porque un service worker sólo
 * falla en producción, donde ya es tarde.
 */

const config = readFileSync('vite.config.js', 'utf8')

/** Las reglas de `runtimeCaching`, en el orden en que workbox las aplica. */
const reglas = [...config.matchAll(/urlPattern:\s*(\/[^\n]+?\/i?),\s*\n\s*handler:\s*'(\w+)'/g)].map(
  ([, patron, handler]) => ({ patron, handler }),
)

const supabase = reglas.filter((r) => r.patron.includes('supabase'))

describe('lo que la app guarda para trabajar sin señal', () => {
  it('el catálogo se guarda: sin él no hay temas que elegir', () => {
    const cat = supabase.find((r) => r.patron.includes('cat_'))
    expect(cat, 'ya no hay regla para las tablas del catálogo').toBeTruthy()
    expect(cat.handler).toBe('NetworkFirst')
  })

  it('lo demás de Supabase no se guarda: son respuestas de una cuenta', () => {
    const resto = supabase.filter((r) => !r.patron.includes('cat_'))
    expect(resto.length).toBeGreaterThan(0)
    for (const r of resto) {
      expect(r.handler, `«${r.patron}» guardaría respuestas autenticadas`).toBe('NetworkOnly')
    }
  })

  // Workbox aplica la PRIMERA regla que case. Si la genérica quedara antes, se
  // tragaría también el catálogo y volveríamos a no tener nada sin señal.
  it('la regla del catálogo va antes que la general', () => {
    const iCat = supabase.findIndex((r) => r.patron.includes('cat_'))
    const iGeneral = supabase.findIndex((r) => !r.patron.includes('cat_'))
    expect(iCat).toBeGreaterThanOrEqual(0)
    expect(iCat, 'la regla general se comería la del catálogo').toBeLessThan(iGeneral)
  })

  it('el catálogo se guarda en su propia caja, no en la antigua', () => {
    // `supabase-api` es la caché vieja que mezclaba todo; `main.jsx` la borra.
    expect(config).toContain("cacheName: 'catalogo-sep'")
    expect(config).not.toContain("cacheName: 'supabase-api'")
    expect(readFileSync('src/main.jsx', 'utf8')).toContain("caches.delete('supabase-api')")
  })
})
