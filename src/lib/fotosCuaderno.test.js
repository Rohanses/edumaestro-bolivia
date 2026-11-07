import { describe, expect, it } from 'vitest'
import { crc32, crearZip } from './zipSimple.js'
import { diasDesde, hayQueRecordarCopia, medidasReducidas } from './fotosCuaderno.js'
import { limpioParaArchivo, rutasDeLaCopia } from './copiaDeFotos.js'
import { claveEstudiante } from './asistenciaCuaderno.js'

describe('fotos del cuaderno', () => {
  it('achica sólo la foto grande y respeta la proporción', () => {
    expect(medidasReducidas(4000, 3000)).toEqual({ ancho: 1280, alto: 960 })
    expect(medidasReducidas(3000, 4000)).toEqual({ ancho: 960, alto: 1280 })
    expect(medidasReducidas(800, 600)).toEqual({ ancho: 800, alto: 600 })
  })

  it('recuerda la copia sólo con fotos nuevas y pasado un mes', () => {
    const ahora = new Date('2026-10-30T12:00:00Z')
    const fotos = [{ creada: '2026-10-20T10:00:00.000Z' }]
    expect(hayQueRecordarCopia({ fotos: [], ultima: null, ahora })).toBe(false)
    expect(hayQueRecordarCopia({ fotos, ultima: null, ahora })).toBe(true)
    expect(hayQueRecordarCopia({ fotos, ultima: '2026-09-01T00:00:00.000Z', ahora })).toBe(true)
    expect(hayQueRecordarCopia({ fotos, ultima: '2026-10-15T00:00:00.000Z', ahora })).toBe(false)
    // La copia ya llevó todas: no hay nada nuevo que guardar.
    expect(hayQueRecordarCopia({ fotos, ultima: '2026-10-21T00:00:00.000Z', ahora: new Date('2026-12-30') })).toBe(false)
    expect(diasDesde('2026-10-01T12:00:00Z', ahora)).toBe(29)
  })
})

describe('el .zip de la copia', () => {
  it('calcula el CRC-32 estándar', () => {
    expect(crc32(new TextEncoder().encode('123456789'))).toBe(0xcbf43926)
  })

  it('arma un zip con sus cabeceras y el directorio central', () => {
    const datos = new Uint8Array([1, 2, 3, 4])
    const zip = crearZip([
      { nombre: 'a/uno.jpg', datos },
      { nombre: 'a/Ñandú.jpg', datos },
    ])
    const v = new DataView(zip.buffer)
    expect(v.getUint32(0, true)).toBe(0x04034b50)
    const fin = zip.length - 22
    expect(v.getUint32(fin, true)).toBe(0x06054b50)
    expect(v.getUint16(fin + 10, true)).toBe(2)
    const inicioCentral = v.getUint32(fin + 16, true)
    expect(v.getUint32(inicioCentral, true)).toBe(0x02014b50)
  })
})

describe('las carpetas de la copia', () => {
  const curso = { id: 'c1', label: '4° B', grade: '4', parallel: 'B', students: [{ name: 'Apaza Choque, Ana' }, { name: 'Mamani Quispe, Luis' }] }
  const [ana, luis] = curso.students.map((s) => claveEstudiante(s, curso))

  it('ordena por curso, tarea y estudiante, y no pisa dos fotos con el mismo nombre', () => {
    const rutas = rutasDeLaCopia({
      cursos: [curso],
      trabajos: { c1: [{ id: 't1', titulo: 'Problemas: fracciones', fecha: '2026-10-27' }] },
      fotos: [
        { id: 'trabajo:c1:t1:a', tipo: 'trabajo', cursoId: 'c1', trabajoId: 't1', clave: ana },
        { id: 'permiso:c1:2026-10-29:l', tipo: 'permiso', cursoId: 'c1', fecha: '2026-10-29', clave: luis },
        { id: 'trabajo:c1:t1:x', tipo: 'trabajo', cursoId: 'c1', trabajoId: 't1', clave: 'otro' },
        { id: 'trabajo:c1:t1:y', tipo: 'trabajo', cursoId: 'c1', trabajoId: 't1', clave: 'otro2' },
      ],
    }).map((r) => r.ruta)
    expect(rutas).toContain('pdcfaster-fotos/4° B/Permisos/2026-10-29 Mamani Quispe Luis.jpg')
    expect(rutas).toContain('pdcfaster-fotos/4° B/Tareas/2026-10-27 Problemas fracciones/Apaza Choque Ana.jpg')
    expect(rutas).toContain('pdcfaster-fotos/4° B/Tareas/2026-10-27 Problemas fracciones/Estudiante.jpg')
    expect(rutas).toContain('pdcfaster-fotos/4° B/Tareas/2026-10-27 Problemas fracciones/Estudiante (2).jpg')
  })

  it('quita lo que Android o Windows no aceptan', () => {
    expect(limpioParaArchivo('a/b:c*?"d')).toBe('a b c d')
    expect(limpioParaArchivo('')).toBe('sin nombre')
  })
})
