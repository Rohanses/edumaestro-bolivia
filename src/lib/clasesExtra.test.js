import { describe, it, expect } from 'vitest'
import {
  completarClaseExtra,
  faltaComoFue,
  faltaParaGuardar,
  guardarClaseExtra,
  marcaImpresaExtra,
  observacionesDeClasesExtra,
  ponerComoFue,
  ponerMarcaExtra,
  quitarClaseExtra,
  resumenClaseExtra,
  textoComoFue,
  textoConvocatoria,
  textoMotivoExtra,
  unirObservaciones,
  clasesExtraDelCurso,
} from './clasesExtra.js'
import { resumenObservaciones } from './observacionesSer.js'

const claveDe = (s) => `N:${s.name}`
const a = { id: 'a', label: '6.º A', students: [{ name: 'ANA' }, { name: 'LUIS' }, { name: 'ROSA' }] }
const b = { id: 'b', label: '6.º B', students: [{ name: 'JUAN' }] }
const datos = { fecha: '2026-11-21', desde: '09:00', hasta: '11:00', cursos: ['a', 'b'], motivo: 'demostracion', lugar: 'Cancha', poa: true }

describe('clases extra fuera de horario', () => {
  it('no se guarda sin fecha, curso o motivo, y lo dice', () => {
    expect(faltaParaGuardar({ ...datos, fecha: '' })).toMatch(/fecha/)
    expect(faltaParaGuardar({ ...datos, cursos: [] })).toMatch(/curso/)
    expect(faltaParaGuardar({ ...datos, motivo: 'otro' })).toMatch(/Escribe/)
    expect(faltaParaGuardar({ ...datos, hasta: '08:00' })).toMatch(/después/)
    expect(guardarClaseExtra({}, { ...datos, fecha: '' }).id).toBeNull()
  })

  it('un sábado se guarda con sus cursos y su motivo', () => {
    const { clasesExtra, id } = guardarClaseExtra({}, datos)
    expect(clasesExtra[id]).toMatchObject({ fecha: '2026-11-21', cursos: ['a', 'b'], motivo: 'demostracion', poa: true })
    expect(textoMotivoExtra({ motivo: 'otro', detalle: 'Feria' })).toBe('Feria')
  })

  it('«No vino» no es falta: sólo A y R cuentan como que vino', () => {
    let { clasesExtra: t, id } = guardarClaseExtra({}, datos)
    t = ponerMarcaExtra(t, { id, cursoId: 'a', clave: 'N:ANA', marca: 'A' })
    t = ponerMarcaExtra(t, { id, cursoId: 'a', clave: 'N:LUIS', marca: 'R' })
    t = completarClaseExtra(t, { id, curso: a, claveDe })
    const r = resumenClaseExtra(t[id], [a, b], claveDe)
    expect(r.porCurso[0]).toMatchObject({ vinieron: 2, marcados: 3, total: 3 })
    expect(t[id].marcas.a['N:ROSA']).toBe('N')
    expect(marcaImpresaExtra('N')).toBe('-')
  })

  it('tocar la misma marca la quita', () => {
    let { clasesExtra: t, id } = guardarClaseExtra({}, datos)
    t = ponerMarcaExtra(t, { id, cursoId: 'a', clave: 'N:ANA', marca: 'A' })
    t = ponerMarcaExtra(t, { id, cursoId: 'a', clave: 'N:ANA', marca: 'A' })
    expect(t[id].marcas.a['N:ANA']).toBeUndefined()
  })

  it('corregirla conserva la lista y quitar un curso se lleva la suya', () => {
    let { clasesExtra: t, id } = guardarClaseExtra({}, datos)
    t = ponerMarcaExtra(t, { id, cursoId: 'a', clave: 'N:ANA', marca: 'A' })
    t = ponerMarcaExtra(t, { id, cursoId: 'b', clave: 'N:JUAN', marca: 'A' })
    t = guardarClaseExtra(t, { ...datos, id, cursos: ['a'] }).clasesExtra
    expect(Object.keys(t)).toHaveLength(1)
    expect(t[id].marcas).toEqual({ a: { 'N:ANA': 'A' } })
    expect(quitarClaseExtra(t, id)).toEqual({})
  })

  it('quien vino gana «⭐ Vino a la clase extra» y sube su Participación sugerida', () => {
    let { clasesExtra: t, id } = guardarClaseExtra({}, datos)
    t = ponerMarcaExtra(t, { id, cursoId: 'a', clave: 'N:ANA', marca: 'A' })
    t = ponerMarcaExtra(t, { id, cursoId: 'a', clave: 'N:LUIS', marca: 'N' })
    const extra = observacionesDeClasesExtra(t)
    expect(extra).toEqual({ a: { 'N:ANA': [{ f: '2026-11-21', t: 'extra' }] } })
    const obs = unirObservaciones({ a: { 'N:ANA': [{ f: '2026-11-20', t: 'participo' }] } }, extra)
    const filas = resumenObservaciones({ curso: a, obs, claveDe })
    expect(filas[0]).toMatchObject({ positivas: 2, mejorar: 0, sugerida: 9 })
    // Quien no vino no tiene nada en contra.
    expect(filas[1]).toMatchObject({ positivas: 0, mejorar: 0, sugerida: null })
  })

  it('«¿Cómo fue?» va al PDF sin la nota «para la próxima»', () => {
    let { clasesExtra: t, id } = guardarClaseExtra({}, datos)
    expect(faltaComoFue(t[id], '2026-11-22')).toBe(true)
    expect(faltaComoFue(t[id], '2026-11-20')).toBe(false)
    t = ponerComoFue(t, id, { salio: 'muy-bien', hecho: ['Ensayo general'], texto: 'Salió lindo.', proxima: 'Pedir parlante' })
    expect(textoComoFue(t[id].comoFue)).toBe('Muy bien. Ensayo general. Salió lindo.')
    expect(faltaComoFue(t[id], '2026-11-22')).toBe(false)
  })

  it('el aviso a las familias dice cuándo, dónde y que no es falta', () => {
    const { clasesExtra: t, id } = guardarClaseExtra({}, datos)
    const texto = textoConvocatoria(t[id], { cursos: [a, b], maestro: 'Prof. Rohanses', area: 'Educación Física', traer: 'buzo' })
    expect(texto).toContain('6.º A, 6.º B')
    expect(texto).toContain('sábado 21/11 · 09:00 – 11:00')
    expect(texto).toContain('📍 Cancha')
    expect(texto).toContain('🎒 Traer: buzo')
    expect(texto).toMatch(/no se registra como falta/)
  })

  it('las de un curso en un trimestre, en orden', () => {
    let t = guardarClaseExtra({}, datos).clasesExtra
    t = guardarClaseExtra(t, { ...datos, fecha: '2026-11-07', cursos: ['a'] }).clasesExtra
    t = guardarClaseExtra(t, { ...datos, fecha: '2026-12-20', cursos: ['a'] }).clasesExtra
    expect(clasesExtraDelCurso(t, 'a', { desde: '2026-09-01', hasta: '2026-12-05' }).map((c) => c.fecha)).toEqual(['2026-11-07', '2026-11-21'])
    expect(clasesExtraDelCurso(t, 'b').map((c) => c.fecha)).toEqual(['2026-11-21'])
  })
})

describe('reuniones, limpieza y trabajo comunal (dueño, 08-11-2026)', () => {
  it('también llevan lista, que no es falta, y el aviso dice «actividad»', () => {
    let { clasesExtra: t, id } = guardarClaseExtra({}, { ...datos, motivo: 'limpieza', cursos: ['a'] })
    t = ponerMarcaExtra(t, { id, cursoId: 'a', clave: 'N:ANA', marca: 'A' })
    expect(observacionesDeClasesExtra(t).a['N:ANA']).toHaveLength(1)
    const texto = textoConvocatoria(t[id], { cursos: [a] })
    expect(texto).toContain('una actividad fuera de horario: Limpieza')
    expect(textoMotivoExtra({ motivo: 'comunal' })).toBe('Trabajo comunal')
    expect(textoMotivoExtra({ motivo: 'reunion', detalle: 'con padres de familia' })).toBe('Reunión · con padres de familia')
  })
})
