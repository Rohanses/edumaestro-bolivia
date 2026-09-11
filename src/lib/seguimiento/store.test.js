import 'fake-indexeddb/auto'
import { expect, it, vi } from 'vitest'
import { guardar, listar, eliminar, sincronizar, cambiarPapelera } from './store.js'

it('retira y restaura una selección sin perder identidad ni evidencias', async () => {
  const student = await guardar('trash-test', 'student', { name: 'Nombre OCR' })
  const evidence = await guardar('trash-test', 'evidence', { studentId: student.id })
  await cambiarPapelera('trash-test', [student.id], true)
  expect((await listar('trash-test')).map((r) => r.id)).toEqual([evidence.id])
  expect((await listar('trash-test', true)).find((r) => r.id === student.id).dirty).toBe(true)
  await cambiarPapelera('trash-test', [student.id], false)
  expect((await listar('trash-test')).find((r) => r.id === student.id).payload.name).toBe(
    'Nombre OCR',
  )
})

it.each([false, true])('acepta la respuesta del servidor como arreglo: %s', async (array) => {
  const userId = `sync-${array}`
  const row = await guardar(userId, 'student', { name: 'Ejemplo' })
  const query = {
    select: () => query,
    eq: () => query,
    order: () => query,
    range: async () => ({ data: [], error: null }),
  }
  const saved = { ...row, revision: 1 }
  const client = {
    auth: { getUser: async () => ({ data: { user: { id: userId } } }) },
    rpc: async () => ({ data: array ? [saved] : saved, error: null }),
    from: () => query,
  }
  expect(await sincronizar(userId, client)).toEqual({ pendientes: 0, conflictos: [] })
  expect((await listar(userId))[0]).toMatchObject({ revision: 1, dirty: false })
})

it('aisla las cuentas, conserva identidad y registra cambios sin conexión', async () => {
  const row = await guardar('teacher-a', 'student', { name: 'Ejemplo' }, 's1')
  await guardar('teacher-a', 'student', { name: 'Corregido' }, row.id)
  expect(await listar('teacher-b')).toEqual([])
  expect(await listar('teacher-a')).toHaveLength(1)
  expect((await listar('teacher-a'))[0].payload.name).toBe('Corregido')
  await eliminar('teacher-a', row.id)
  expect(await listar('teacher-a')).toHaveLength(0)
})
it('un fallo de red conserva el cambio pendiente', async () => {
  await guardar('offline-user', 'student', { name: 'Ejemplo' }, 's1')
  const client = {
    auth: { getUser: async () => ({ data: { user: { id: 'offline-user' } } }) },
    rpc: vi.fn(async () => ({ error: { message: 'Network error' } })),
  }
  await expect(sincronizar('offline-user', client)).rejects.toThrow('pendientes')
  expect((await listar('offline-user'))[0].dirty).toBe(true)
})
it('impide sincronizar datos cuando cambió la cuenta', async () => {
  const client = {
    auth: { getUser: async () => ({ data: { user: { id: 'other' } } }) },
    rpc: vi.fn(),
  }
  await expect(sincronizar('offline-user', client)).rejects.toThrow('sesión cambió')
  expect(client.rpc).not.toHaveBeenCalled()
})
