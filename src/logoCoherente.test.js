import { existsSync, readFileSync } from 'node:fs'
import { describe, it, expect } from 'vitest'

/**
 * EL LOGO DE LA APP Y EL ÍCONO DEL CELULAR SON EL MISMO DIBUJO.
 *
 * Desde el estilo del búho (30-12-2026) los dos salen del mismo script
 * (scripts/iconos-buho/generar.py): el logo de la cabecera es logo-buho.webp y
 * el ícono es pwa-*.png. Antes eran un componente y un script mantenidos a mano,
 * con un aviso de «mantener en sincronía» que no impedía nada; esto sí.
 */
describe('el logo y el ícono del celular no se pueden desincronizar', () => {
  const raiz = new URL('..', import.meta.url)
  const leer = (ruta) => readFileSync(new URL(ruta, raiz), 'utf-8')
  const logo = leer('src/components/Logo.jsx')
  const script = leer('scripts/iconos-buho/generar.py')

  it('el logo usa las imágenes que escribe el script de los íconos', () => {
    for (const archivo of ['logo-buho.webp', 'rayo-arcilla.webp']) {
      expect(logo).toContain(`/icons/${archivo}`)
      expect(script).toContain(`public/icons/${archivo}`)
      expect(existsSync(new URL(`public/icons/${archivo}`, raiz))).toBe(true)
    }
  })

  it('el manifest de PDCFast y el de CHISPA apuntan a íconos que existen, con su maskable aparte', () => {
    const vite = leer('vite.config.js')
    for (const m of [JSON.parse(leer('public/manifest.json')), JSON.parse(leer('public/chispa.webmanifest'))]) {
      for (const i of m.icons) expect(existsSync(new URL(`public${i.src}`, raiz)), i.src).toBe(true)
      expect(m.icons.some((i) => i.purpose === 'maskable')).toBe(true)
    }
    expect(vite).toContain("'/icons/pwa-maskable-512x512.png'")
  })

  it('el rayo sigue llevando el tricolor de la bandera', () => {
    const rayo = leer('scripts/iconos-buho/rayo.html')
    expect(rayo).toMatch(/rotate\(-28\*Math\.PI\/180\)/)
    expect(rayo).toContain('19.1')
    expect(rayo).toContain('29.1')
  })
})

describe('el giro del logo', () => {
  const css = readFileSync(new URL('../src/index.css', import.meta.url), 'utf-8')

  it('la vuelta de bienvenida corre UNA vez y la de trabajo se repite', () => {
    expect(css).toMatch(/\.logo3d-bienvenida\s*\{[^}]*logo3d-vuelta[^}]*\s1;/)
    expect(css).toMatch(/\.logo3d-trabajando\s*\{[^}]*logo3d-vuelta[^}]*infinite/)
  })

  it('queda quieto con «reducir movimiento», que va DESPUÉS para poder anularlo', () => {
    const logo = css.indexOf('.logo3d-trabajando')
    const reduce = css.indexOf('prefers-reduced-motion')
    expect(logo).toBeGreaterThan(-1)
    expect(reduce).toBeGreaterThan(logo)
  })

  it('no depende de ninguna librería 3D', () => {
    const paquetes = readFileSync(new URL('../package.json', import.meta.url), 'utf-8')
    expect(paquetes).not.toMatch(/"three"|"@react-three/)
  })
})
