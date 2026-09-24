import { readFileSync } from 'node:fs'
import { describe, it, expect } from 'vitest'

/**
 * EL LOGO DE LA APP Y EL ÍCONO DEL CELULAR SON EL MISMO DIBUJO.
 *
 * Viven en dos archivos distintos porque hacen cosas distintas: el componente
 * apila capas para dar relieve y girar, y el script escribe un PNG plano, que es
 * lo único que el sistema operativo admite como ícono. Pero la CARA tiene que
 * ser idéntica, o el maestro ve un rayo en la pestaña y otro dentro de la app.
 * El aviso de «mantener en sincronía» ya estaba escrito en ambos archivos desde
 * el principio y no impide nada por sí solo: esto sí.
 *
 * Los cortes de las bandas (19.1 y 29.1) tampoco son decorativos: girado -28°,
 * el rayo ocupa de 9.1 a 39.1 en ese sistema, así que ahí caen los tercios.
 * Repartirlos como si fuera un cuadrado deja el rojo casi fuera del rayo — pasó,
 * y el ícono salió sin rojo.
 */
describe('el logo y el ícono del celular no se pueden desincronizar', () => {
  const raiz = new URL('..', import.meta.url)
  const logo = readFileSync(new URL('src/components/Logo.jsx', raiz), 'utf-8')
  const iconos = readFileSync(new URL('scripts/generar-iconos.mjs', raiz), 'utf-8')

  const RAYO = 'M8.5 26.5 28.8 4.6 24.4 20.6h15.9L20 43.2l4.4-16.7H8.5Z'

  it('dibujan el mismo rayo', () => {
    expect(logo).toContain(RAYO)
    expect(iconos).toContain(RAYO)
  })

  it('reparten el tricolor con los mismos cortes, calculados para el rayo girado', () => {
    for (const fuente of [logo, iconos]) {
      expect(fuente).toMatch(/rotate\(-28 24 24\)/)
      expect(fuente).toMatch(/y="19\.1"/)
      expect(fuente).toMatch(/y="29\.1"/)
    }
  })

  it('usan los colores oficiales de la bandera', () => {
    for (const fuente of [logo, iconos]) {
      expect(fuente).toContain('#DA291C')
      expect(fuente).toContain('#FFD100')
      expect(fuente).toContain('#007A33')
    }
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

  it('el relieve no depende de ninguna librería 3D', () => {
    expect(css).toMatch(/transform-style:\s*preserve-3d/)
    const paquetes = readFileSync(new URL('../package.json', import.meta.url), 'utf-8')
    expect(paquetes).not.toMatch(/"three"|"@react-three/)
  })
})
