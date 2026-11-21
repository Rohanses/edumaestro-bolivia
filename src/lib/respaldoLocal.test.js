import 'fake-indexeddb/auto'
import { readFileSync } from 'node:fs'
import { describe, it, expect } from 'vitest'
import {
  CAMPOS_PERFIL_RESPALDO,
  guardarPDCs,
  guardarPerfil,
  leerPDCs,
  leerPerfil,
  nombreBase,
  olvidarTodo,
  soloIdentidad,
} from './respaldoLocal.js'

/**
 * El respaldo del maestro en su equipo, y la línea que no se cruza.
 *
 * La caché del service worker no distingue cuentas y por eso ahí sólo va el
 * catálogo (`src/cacheOffline.test.js`). Aquí sí se guardan datos de una
 * cuenta, así que lo que este archivo vigila es lo que lo hace aceptable:
 * una base por usuario, sin saldo dentro, y borrada al cerrar sesión.
 */

const PERFIL_DEL_SERVIDOR = {
  id: 'u1',
  email: 'maestra@ejemplo.bo',
  nombre_completo: 'Rosa Mamani',
  unidad_educativa: 'U.E. San Simón',
  distrito: 'Cercado',
  avatar_url: null,
  rol: 'user',
  creditos: 20,
  plan: 'pro',
  plan_vence: '2027-01-01',
  guia_pdc_completada: true,
}

describe('qué se guarda del perfil', () => {
  it('NO guarda el saldo ni el plan', () => {
    const identidad = soloIdentidad(PERFIL_DEL_SERVIDOR)
    // Un saldo guardado miente en cuanto el admin aprueba una recarga, y sin
    // señal no sirve para nada porque cobrar exige la base.
    expect(identidad.creditos).toBeUndefined()
    expect(identidad.plan).toBeUndefined()
    expect(identidad.plan_vence).toBeUndefined()
  })

  it('la lista blanca no deja entrar campos por descuido', () => {
    for (const prohibido of ['creditos', 'plan', 'plan_vence']) {
      expect(
        CAMPOS_PERFIL_RESPALDO,
        `«${prohibido}» no puede guardarse en el equipo del maestro`,
      ).not.toContain(prohibido)
    }
    // Lo que sí se guarda es quién es, para que la cabecera no lo trate como
    // un desconocido cuando no hay señal.
    expect(CAMPOS_PERFIL_RESPALDO).toContain('nombre_completo')
  })

  it('guarda si la cuenta es de familia, para que sin señal no entre al espacio del maestro', () => {
    const identidad = soloIdentidad({ ...PERFIL_DEL_SERVIDOR, tipo_cuenta: 'familia' })
    expect(identidad.tipo_cuenta).toBe('familia')
  })

  it('guarda y devuelve la identidad marcada como local', async () => {
    await guardarPerfil('u1', PERFIL_DEL_SERVIDOR)
    const guardado = await leerPerfil('u1')
    expect(guardado.nombre_completo).toBe('Rosa Mamani')
    expect(guardado.creditos).toBeUndefined()
    // La bandera es lo que impide que se confunda con el perfil del servidor.
    expect(guardado._local).toBe(true)
    await olvidarTodo('u1')
  })
})

describe('el historial guardado', () => {
  it('lo que guarda una cuenta no lo ve la otra', async () => {
    await guardarPDCs('maestra-a', [{ id: 'p1', titulo: 'PDC de la maestra A' }])
    await guardarPerfil('maestra-a', { ...PERFIL_DEL_SERVIDOR, nombre_completo: 'Maestra A' })

    // El otro maestro del mismo equipo abre la app: no hay nada suyo, y lo de
    // la anterior no aparece. Esto es lo que la caché HTTP no sabía hacer.
    expect(await leerPDCs('maestro-b')).toEqual([])
    expect(await leerPerfil('maestro-b')).toBeNull()

    await olvidarTodo('maestra-a')
  })

  it('cada cuenta tiene su propia base', () => {
    expect(nombreBase('u1')).not.toBe(nombreBase('u2'))
    expect(nombreBase('u1')).toContain('u1')
  })

  it('sin sesión no hay respaldo que leer', async () => {
    expect(await leerPDCs(undefined)).toEqual([])
    expect(await leerPerfil(null)).toBeNull()
  })

  it('con la lista completa borra lo que ya no está; con `limit` no', async () => {
    await guardarPDCs('u3', [{ id: 'viejo' }, { id: 'nuevo' }], { reemplazar: true })

    // El dashboard pide sólo los últimos: si esto barriera, el maestro perdería
    // el resto de su historial del respaldo sin haber borrado nada.
    await guardarPDCs('u3', [{ id: 'nuevo' }])
    expect((await leerPDCs('u3')).map((p) => p.id).sort()).toEqual(['nuevo', 'viejo'])

    // El historial completo sí manda: un PDC borrado desde otro equipo no revive.
    await guardarPDCs('u3', [{ id: 'nuevo' }], { reemplazar: true })
    expect((await leerPDCs('u3')).map((p) => p.id)).toEqual(['nuevo'])
    await olvidarTodo('u3')
  })

  it('cerrar sesión no deja nada en el equipo', async () => {
    await guardarPDCs('u4', [{ id: 'p1' }])
    await guardarPerfil('u4', PERFIL_DEL_SERVIDOR)
    await olvidarTodo('u4')
    expect(await leerPDCs('u4')).toEqual([])
    expect(await leerPerfil('u4')).toBeNull()
  })
})

describe('cómo lo usa la app', () => {
  const useAuth = readFileSync('src/hooks/useAuth.js', 'utf8')

  it('cerrar sesión borra el respaldo', () => {
    // Sin esto, el respaldo sobrevive al cierre de sesión y el equipo
    // compartido del colegio se queda con los datos del anterior.
    const signOut = useAuth.slice(useAuth.indexOf('const signOut'))
    expect(signOut.slice(0, signOut.indexOf('}, ['))).toContain('olvidarTodo')
  })

  it('el perfil guardado no se mezcla con el del servidor', () => {
    // `profile` es lo único que sabe del saldo y del plan. Si el perfil local
    // entrara ahí, `esIlimitado()` prometería acceso ilimitado —le faltan los
    // campos de plan— y el tour de bienvenida se dispararía sin señal.
    expect(useAuth).toContain('setPerfilLocal')
    expect(useAuth).not.toContain('setProfile(perfilLocal)')
  })

  it('el saldo no se pinta cuando no se sabe', () => {
    const saldo = readFileSync('src/components/SaldoCreditos.jsx', 'utf8')
    expect(saldo).toContain('if (!profile) return null')
  })
})
