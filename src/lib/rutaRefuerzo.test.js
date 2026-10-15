import { describe, expect, it } from 'vitest'
import { claveEstudiante } from './asistenciaCuaderno.js'
import { reclavar } from './editarLista.js'
import { semanaAFormato } from './pdcFormato.js'
import {
  actividadesDeEstacion,
  areasDelCurso,
  conteo,
  estaciones,
  fortalecimientoDelTema,
  indicadoresDe,
  lineaDeFortalecimiento,
  marcaDe,
  marcarSinMarca,
  mensajeFamilia,
  moverDeEstacion,
  nivelesDe,
  ponerMarca,
  resumenDelCurso,
  verificacion,
} from './rutaRefuerzo.js'
import { AREAS_REFUERZO, SECUENCIAS } from './rutaRefuerzoDatos.js'

const curso = {
  id: 'g1',
  label: '3° A',
  level: 'PRIMARIA',
  grade: '3',
  parallel: 'A',
  students: [
    { name: 'MAMANI QUISPE ANA', rude: 'R1' },
    { name: 'CONDORI LUNA BETO', rude: 'R2' },
    { name: 'FLORES ROJAS CIRO', rude: 'R3' },
  ],
}
const claveDe = claveEstudiante
const periodoId = 'trimestre-1'
const indId = 'mat-3-n0'
const base = (i, momento = 'd') => ({
  cursoId: curso.id,
  periodoId,
  clave: claveDe(curso.students[i], curso),
  momento,
  indId,
})

describe('los anexos del Ministerio', () => {
  it('trae 9 indicadores de Matemática y 6 de Comunicación por grado, y 9 en Inicial', () => {
    for (const g of ['1', '2', '3', '4', '5', '6']) {
      expect(indicadoresDe('mat', g)).toHaveLength(9)
      expect(indicadoresDe('cyl', g)).toHaveLength(6)
    }
    for (const g of ['1', '2']) expect(indicadoresDe('ini', g)).toHaveLength(9)
  })

  it('cada indicador tiene un id único y texto', () => {
    // Las capacidades repiten a propósito el mismo indicador en los seis años.
    const ids = Object.keys(AREAS_REFUERZO)
      .filter((a) => a !== 'cap')
      .flatMap((a) => Object.keys(AREAS_REFUERZO[a].grados).flatMap((g) => indicadoresDe(a, g)))
    expect(new Set(ids.map((i) => i.id)).size).toBe(ids.length)
    expect(new Set(indicadoresDe('cap', '4').map((i) => i.id)).size).toBe(7)
    expect(ids.every((i) => i.texto.length > 10)).toBe(true)
  })

  it('las secuencias del Ministerio son de indicadores que existen', () => {
    const ids = new Set(
      Object.keys(AREAS_REFUERZO).flatMap((a) =>
        Object.keys(AREAS_REFUERZO[a].grados).flatMap((g) => indicadoresDe(a, g).map((i) => i.id)),
      ),
    )
    for (const id of Object.keys(SECUENCIAS)) expect(ids.has(id)).toBe(true)
  })

  it('cada estación tiene qué hacer, con o sin secuencia oficial', () => {
    expect(actividadesDeEstacion({ areaClave: 'mat', grado: '3', indId, nivel: 'N' }).oficial).toBe(true)
    const otra = actividadesDeEstacion({ areaClave: 'cyl', grado: '5', indId: 'cyl-5-pt', nivel: 'P' })
    expect(otra.oficial).toBe(false)
    expect(otra.pasos.length).toBeGreaterThan(0)
    for (const n of ['P', 'L'])
      expect(actividadesDeEstacion({ areaClave: 'ini', grado: '2', indId: 'ini-2-pl0', nivel: n }).pasos.length).toBeGreaterThan(0)
  })
})

describe('qué cursos tienen ruta', () => {
  it('Primaria: sus dos áreas (la del cuaderno primero) y las capacidades; Inicial la suya; Secundaria las capacidades', () => {
    expect(areasDelCurso(curso, 'Matemática')).toEqual(['mat', 'cyl', 'cap'])
    expect(areasDelCurso(curso, 'Comunicación y Lenguajes')).toEqual(['cyl', 'mat', 'cap'])
    expect(areasDelCurso({ level: 'INICIAL', grade: '2' })).toEqual(['ini'])
    // Secundaria no tiene Anexo 2: las capacidades del Art. 51 hacen ese papel.
    expect(areasDelCurso({ level: 'SECUNDARIA', grade: '3' })).toEqual(['cap'])
    expect(nivelesDe('ini')).toEqual(['P', 'L'])
  })
})

describe('marcar, armar estaciones y verificar', () => {
  let r = {}
  r = ponerMarca(r, { ...base(0), valor: 'N' })
  r = ponerMarca(r, { ...base(1), valor: 'P' })

  it('las marcas se guardan y se borran', () => {
    expect(marcaDe(r, base(0))).toBe('N')
    expect(marcaDe(ponerMarca(r, { ...base(0), valor: '' }), base(0))).toBe('')
    expect(conteo({ refuerzo: r, curso, periodoId, momento: 'd', indId, claveDe })).toEqual({ N: 1, P: 1, L: 0, sin: 1 })
  })

  it('el atajo marca sólo a los que faltan', () => {
    const t = marcarSinMarca(r, { curso, periodoId, momento: 'd', indId, valor: 'L', claveDe })
    expect([0, 1, 2].map((i) => marcaDe(t, base(i)))).toEqual(['N', 'P', 'L'])
  })

  it('las estaciones salen del diagnóstico y no inventan el de quien no tiene marca', () => {
    const e = estaciones({ refuerzo: r, curso, periodoId, indId, areaClave: 'mat', claveDe })
    expect(e.grupos.N.map((x) => x.estudiante.rude)).toEqual(['R1'])
    expect(e.grupos.P.map((x) => x.estudiante.rude)).toEqual(['R2'])
    expect(e.sinMarca.map((x) => x.estudiante.rude)).toEqual(['R3'])
  })

  it('mover de estación se recuerda, y volver al grupo del diagnóstico lo borra', () => {
    const { clave } = base(0)
    const movido = moverDeEstacion(r, { cursoId: curso.id, periodoId, clave, indId, a: 'P' })
    const e = estaciones({ refuerzo: movido, curso, periodoId, indId, areaClave: 'mat', claveDe })
    expect(e.grupos.P.map((x) => [x.estudiante.rude, x.movido])).toEqual([['R1', true], ['R2', false]])
    const devuelto = moverDeEstacion(movido, { cursoId: curso.id, periodoId, clave, indId, a: 'N' })
    expect(marcaDe(devuelto, base(0, 'g'))).toBe('')
  })

  it('la verificación cuenta quién subió y quién sigue necesitando apoyo', () => {
    let c = ponerMarca(r, { ...base(0, 'c'), valor: 'P' })
    c = ponerMarca(c, { ...base(1, 'c'), valor: 'P' })
    const v = verificacion({ refuerzo: c, curso, periodoId, indId, claveDe })
    expect(v.subieron).toBe(1)
    expect(v.sinCierre).toBe(1)
    expect(v.siguen.map((s) => s.rude)).toEqual(['R2'])
  })

  it('el resumen elige el indicador con más niños en el nivel más bajo', () => {
    const res = resumenDelCurso({ refuerzo: r, curso, periodoId, areaClave: 'mat', claveDe })
    expect(res.prioridad.indicador.id).toBe(indId)
    expect(res.marcados).toBe(1)
  })

  it('al corregir un nombre, la ruta se muda con el estudiante', () => {
    const vieja = base(0).clave
    const movido = reclavar({ refuerzo: r }, curso.id, [[vieja, 'NUEVA']])
    expect(marcaDe(movido.refuerzo, { ...base(0), clave: 'NUEVA' })).toBe('N')
  })
})

describe('el mensaje a la familia', () => {
  const indicador = indicadoresDe('mat', '3')[0]
  it('usa el nombre entero en letra normal, sin notas', () => {
    const m = mensajeFamilia({ nombre: 'MAMANI QUISPE ANA', areaClave: 'mat', indicador, nivel: 'N', maestro: 'Prof. Rosa' })
    expect(m).toContain('familia de Mamani Quispe Ana')
    expect(m).toContain(`todavía está aprendiendo esto: «${indicador.texto.replace(/\.$/, '')}»`)
    expect(m).toContain('Prof. Rosa')
    expect(m).not.toMatch(/nota|No logrado/i)
  })
})

describe('el recuadro de Fortalecimiento del PDC', () => {
  it('encuentra el dominio del tema en Primaria Matemática y Comunicación', () => {
    expect(fortalecimientoDelTema({ nivel: 'Primaria', area: 'Matemática', grado: '3°', titulo: 'La adición con números de tres cifras' })?.dominio).toMatch(/[Nn]úmer/)
    expect(fortalecimientoDelTema({ nivel: 'Primaria', area: 'Comunicación y Lenguajes', grado: '2°', titulo: 'Leemos poemas' })).not.toBeNull()
    expect(fortalecimientoDelTema({ nivel: 'Secundaria', area: 'Matemática', grado: '3°', titulo: 'Fracciones' })).toBeNull()
    expect(fortalecimientoDelTema({ nivel: 'Primaria', area: 'Ciencias Naturales', grado: '3°', titulo: 'Las plantas' })).toBeNull()
  })

  const f = fortalecimientoDelTema({ nivel: 'Primaria', area: 'Matemática', grado: '3°', titulo: 'La adición' })
  const semana = (fortalecimiento) => ({
    contenido: { id: 'c1', titulo: 'La adición' },
    secuencia: { practica: { texto: 'Resolvemos sumas (Práctica)' }, teoria: { texto: 'Teoría' } },
    fortalecimiento,
  })

  it('se suma a la Práctica sólo si el maestro la incluyó para ese tema, sin repetirse', () => {
    const linea = lineaDeFortalecimiento(f)
    expect(semanaAFormato(semana({ contenidoId: 'c1', ...f })).momentos).toContain(linea)
    expect(semanaAFormato(semana({ contenidoId: 'otro', ...f })).momentos).not.toContain('Fortalecimiento')
    expect(semanaAFormato(semana(null)).momentos).not.toContain('Fortalecimiento')
    const reabierta = semana({ contenidoId: 'c1', ...f })
    reabierta.secuencia.practica.texto = `Resolvemos sumas (Práctica)\n${linea}`
    expect(semanaAFormato(reabierta).momentos.split(linea).length - 1).toBe(1)
  })
})

describe('la ruta en papel', () => {
  it('arma la hoja de estaciones, la planilla y las tiras para la familia', async () => {
    const { crearRutaRefuerzoPdf } = await import('./rutaRefuerzoPdf.js')
    let r = {}
    curso.students.forEach((s, i) => {
      r = ponerMarca(r, { ...base(i), valor: ['N', 'P', 'L'][i] })
    })
    const indicador = indicadoresDe('mat', '3')[0]
    const doc = crearRutaRefuerzoPdf({
      config: { maestro: 'Rosa', institucion: 'U.E. Bolivia' },
      curso,
      periodo: { id: periodoId, label: '1er Trimestre' },
      areaClave: 'mat',
      indicador,
      refuerzo: r,
      claveDe,
      partes: ['hoja', 'familia'],
    })
    expect(doc.getNumberOfPages()).toBe(3)
  })
})
