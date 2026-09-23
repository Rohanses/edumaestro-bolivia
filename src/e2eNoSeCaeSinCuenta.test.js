import { readFileSync } from 'node:fs'
import { describe, it, expect } from 'vitest'

/**
 * FALTAR LAS CREDENCIALES NO PUEDE TUMBAR LA SUITE E2E ENTERA.
 *
 * Esta prueba fija lo que costó diez días de red de seguridad caída. La idea
 * original era buena: si faltan los secrets, que sea un ERROR en CI y no un
 * salto silencioso, para que nadie se quede sin cobertura sin enterarse. Pero
 * `throw` en el CUERPO DEL MÓDULO de un spec rompe la corrida completa de
 * Playwright, no sólo ese archivo: del 13 al 23 de septiembre de 2026 dejaron de
 * correr también los SEIS specs que no necesitan cuenta, y el check quedó en
 * rojo fijo. Un check siempre rojo deja de mirarse y esconde todo lo demás.
 *
 * La regla, entonces: los specs que necesitan cuenta se OMITEN, y de lo que
 * queda sin cubrir avisa el workflow, que es donde se ve sin bloquear nada.
 */
describe('el E2E sin cuenta de pruebas', () => {
  const raiz = new URL('..', import.meta.url)
  const credenciales = readFileSync(new URL('e2e/credenciales.js', raiz), 'utf-8')
  const workflow = readFileSync(new URL('.github/workflows/e2e.yml', raiz), 'utf-8')

  it('se omite, nunca lanza: lanzar aquí tumba la corrida entera', () => {
    expect(credenciales).not.toMatch(/throw new Error/)
    expect(credenciales).toMatch(/test\.skip\(/)
  })

  it('el salto explica cómo activarlo, para que no sea un misterio', () => {
    expect(credenciales).toMatch(/E2E_EMAIL/)
    expect(credenciales).toMatch(/E2E_PASSWORD/)
    expect(credenciales).toMatch(/README/)
  })

  it('el workflow avisa de lo que quedó sin probar', () => {
    expect(workflow).toMatch(/::warning/)
    expect(workflow).toMatch(/GITHUB_STEP_SUMMARY/)
  })

  it('el aviso compara los secrets sin escribirlos en el log', () => {
    expect(workflow).toMatch(/HAY_CUENTA:\s*\$\{\{\s*secrets\.E2E_EMAIL\s*!=\s*''/)
    // El paso de aviso sólo corre cuando NO hay cuenta.
    expect(workflow).toMatch(/if:\s*env\.HAY_CUENTA\s*!=\s*'true'/)
  })

  it('ningún spec trae la contraseña escrita: es una cuenta real de producción', () => {
    for (const archivo of ['e2e/credenciales.js', 'e2e/README.md']) {
      const texto = readFileSync(new URL(archivo, raiz), 'utf-8')
      // Una asignación con valor, en vez de leerla del entorno, sería una fuga.
      expect(texto).not.toMatch(/PASSWORD\s*=\s*['"][^'"]+['"]/)
    }
  })
})
