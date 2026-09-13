import { describe, it, expect } from 'vitest'
import {
  API_CONTRASENAS_FILTRADAS,
  avisoContrasenaFiltrada,
  sha1Hex,
  traducirErrorContrasena,
  vecesEnRespuesta,
  vecesFiltrada,
} from './contrasenaFiltrada.js'

/**
 * La comprobación de contraseñas filtradas, que reemplaza el interruptor de
 * Supabase que sólo existe en el plan Pro.
 *
 * Lo que de verdad importa fijar: que la contraseña NO sale del equipo —sólo
 * cinco caracteres del hash— y que si el servicio falla el maestro puede seguir
 * registrándose.
 */

// SHA-1 de «password»: el ejemplo de la documentación de HIBP.
const HASH_PASSWORD = '5BAA61E4C9B93F3F0682250B6CF8331B7EE68FD8'

/** Un fetch falso que anota lo que se le pidió. */
function fetchFalso(cuerpo, { ok = true } = {}) {
  const llamadas = []
  const impl = async (url, opciones) => {
    llamadas.push({ url, opciones })
    return { ok, text: async () => cuerpo }
  }
  return { impl, llamadas }
}

describe('contraseñas filtradas', () => {
  it('calcula el SHA-1 en mayúsculas, como responde HIBP', async () => {
    expect(await sha1Hex('password')).toBe(HASH_PASSWORD)
  })

  it('envía SÓLO los cinco primeros caracteres del hash, nunca la contraseña', async () => {
    const { impl, llamadas } = fetchFalso(`${HASH_PASSWORD.slice(5)}:9659365`)
    await vecesFiltrada('password', { fetchImpl: impl })

    expect(llamadas).toHaveLength(1)
    const { url, opciones } = llamadas[0]
    expect(url).toBe(`${API_CONTRASENAS_FILTRADAS}/range/5BAA6`)
    // Se mira la RUTA y no la URL entera: el dominio es «pwnedpasswords».
    const ruta = new URL(url).pathname
    expect(ruta).not.toContain('password')
    expect(ruta).not.toContain(HASH_PASSWORD.slice(5))
    expect(JSON.stringify(opciones)).not.toContain('password')
  })

  it('cuenta las veces que aparece y 0 si no aparece', async () => {
    const sufijo = HASH_PASSWORD.slice(5)
    const cuerpo = `0018A45C4D1DEF81644B54AB7F969B88D65:1\r\n${sufijo}:9659365\r\nFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF:3`
    expect(await vecesFiltrada('password', { fetchImpl: fetchFalso(cuerpo).impl })).toBe(9659365)
    expect(vecesEnRespuesta(cuerpo, 'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA')).toBe(0)
  })

  it('las líneas de relleno llegan con 0 y no cuentan como filtradas', () => {
    const sufijo = HASH_PASSWORD.slice(5)
    expect(vecesEnRespuesta(`${sufijo}:0`, sufijo)).toBe(0)
  })

  it('si el servicio no responde, deja pasar: devuelve null y no bloquea', async () => {
    const caido = async () => {
      throw new TypeError('Failed to fetch')
    }
    expect(await vecesFiltrada('password', { fetchImpl: caido })).toBeNull()
    expect(await vecesFiltrada('password', { fetchImpl: fetchFalso('', { ok: false }).impl })).toBeNull()
    expect(avisoContrasenaFiltrada(null)).toBeNull()
  })

  it('si el servicio tarda demasiado, corta y deja pasar', async () => {
    const colgado = (_url, { signal }) =>
      new Promise((_ok, falla) => signal.addEventListener('abort', () => falla(new Error('abortado'))))
    expect(await vecesFiltrada('password', { fetchImpl: colgado, esperaMs: 20 })).toBeNull()
  })

  it('avisa en español sólo cuando aparece', () => {
    expect(avisoContrasenaFiltrada(0)).toBeNull()
    expect(avisoContrasenaFiltrada(1)).toContain('1 vez')
    expect(avisoContrasenaFiltrada(9659365)).toMatch(/veces en filtraciones/)
  })

  it('traduce los errores de contraseña de Supabase que antes salían en inglés', () => {
    expect(traducirErrorContrasena({ code: 'weak_password', message: 'Password is known to be weak' })).toMatch(
      /fácil de adivinar/,
    )
    expect(
      traducirErrorContrasena({ message: 'New password should be different from the old password.' }),
    ).toMatch(/distinta de la anterior/)
    expect(traducirErrorContrasena({ message: 'Password should be at least 6 characters.' })).toMatch(
      /al menos 6/,
    )
    // Lo que no conocemos se deja tal cual, para no esconder un fallo nuevo.
    expect(traducirErrorContrasena({ message: 'Algo inesperado' })).toBe('Algo inesperado')
  })
})
