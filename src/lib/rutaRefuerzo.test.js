import { describe, expect, it } from 'vitest'
import { claveEstudiante } from './asistenciaCuaderno.js'
import { reclavar } from './editarLista.js'
import { semanaAFormato } from './pdcFormato.js'
import {
  actividadesDeEstacion,
  areasDelCurso,
  conteo,
  estaciones,
  contenidosAFortalecer,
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
    const ids = Object.keys(AREAS_REFUERZO)
      .flatMap((a) => Object.keys(AREAS_REFUERZO[a].grados).flatMap((g) => indicadoresDe(a, g)))
    expect(new Set(ids.map((i) => i.id)).size).toBe(ids.length)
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
  it('Primaria: sus dos áreas (la del cuaderno primero); Inicial la suya; Secundaria ninguna', () => {
    expect(areasDelCurso(curso, 'Matemática')).toEqual(['mat', 'cyl'])
    expect(areasDelCurso(curso, 'Comunicación y Lenguajes')).toEqual(['cyl', 'mat'])
    expect(areasDelCurso({ level: 'INICIAL', grade: '2' })).toEqual(['ini'])
    // El Ministerio no publicó aprendizajes fundamentales para Secundaria: no se
    // inventa una ruta (antes se usaban las «capacidades» del Art. 51, que no son
    // fortalecimiento sino procesos de todas las clases).
    expect(areasDelCurso({ level: 'SECUNDARIA', grade: '3' })).toEqual([])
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

describe('lo que se fortalece es un contenido del Anexo 1, no una habilidad suelta', () => {
  it('cada dominio de cada grado trae sus aprendizajes fundamentales', () => {
    for (const a of ['mat', 'cyl']) {
      for (const g of ['1', '2', '3', '4', '5', '6']) {
        for (const d of AREAS_REFUERZO[a].grados[g]) {
          expect(d.fundamentales.length).toBeGreaterThan(0)
          expect(d.fundamentales.every((t) => t.length > 15)).toBe(true)
        }
      }
    }
    for (const g of ['1', '2']) {
      expect(AREAS_REFUERZO.ini.grados[g].every((d) => d.fundamentales.length === 1)).toBe(true)
    }
    // Copia literal del Anexo 1 de Matemática, 3.°.
    expect(AREAS_REFUERZO.mat.grados['3'][0].fundamentales).toContain(
      'Multiplicación y división exacta de números naturales.',
    )
    expect(indicadoresDe('mat', '3')[0].fundamental).toMatch(/Multiplicación y división exacta/)
  })

  it('ofrece los contenidos del grado y del anterior, y sugiere el del tema sin elegirlo', () => {
    const r = contenidosAFortalecer({
      nivel: 'Primaria',
      area: 'Matemática',
      grado: '3°',
      titulo: 'La adición con números de tres cifras',
    })
    expect(r.grado).toBe(3)
    expect(r.opciones.filter((o) => o.grado === 3)).toHaveLength(6)
    expect(r.opciones.filter((o) => o.grado === 2)).toHaveLength(6)
    const sugeridos = r.opciones.filter((o) => o.sugerido)
    expect(sugeridos).toHaveLength(1)
    // 3.° no tiene adición en su Anexo 1: se sugiere la de 2.°, que es la base.
    expect(sugeridos[0]).toMatchObject({ grado: 2, dominio: 'Números y operaciones' })
    expect(sugeridos[0].texto).toMatch(/adición y sustracción/)
    // El Anexo 3 de 2.° no trae actividad de adición: no se le cuelga otra.
    expect(sugeridos[0].actividad).toBe('')
    const mult = r.opciones.find((o) => o.grado === 2 && /multiplicación/.test(o.texto))
    expect(mult.actividad).toMatch(/sumas repetidas|representar la división/)
    // Sin palabra en común, el primero del dominio en el grado.
    const multi = contenidosAFortalecer({ nivel: 'Primaria', area: 'Matemática', grado: '3°', titulo: 'Operaciones combinadas' })
    expect(multi.opciones.find((o) => o.sugerido)).toMatchObject({ grado: 3, dominio: 'Números y operaciones' })
    const frac = contenidosAFortalecer({ nivel: 'Primaria', area: 'Matemática', grado: '3°', titulo: 'Fracciones homogéneas' })
    expect(frac.opciones.find((o) => o.sugerido).texto).toMatch(/fracciones homogéneas/)
    // 1.° no tiene grado anterior en Primaria.
    const primero = contenidosAFortalecer({ nivel: 'Primaria', area: 'Comunicación y Lenguajes', grado: '1°' })
    expect(primero.opciones.every((o) => o.grado === 1)).toBe(true)
  })

  it('sin Anexo 1 (Secundaria y las demás áreas) no ofrece lista: el maestro escribe el tema', () => {
    expect(contenidosAFortalecer({ nivel: 'Secundaria', area: 'Matemática', grado: '3°' })).toBeNull()
    expect(contenidosAFortalecer({ nivel: 'Primaria', area: 'Ciencias Naturales', grado: '3°' })).toBeNull()
  })

  const semana = (fortalecimiento) => ({
    contenido: { id: 'c1', titulo: 'La adición' },
    secuencia: { practica: { texto: 'Resolvemos sumas (Práctica)' }, teoria: { texto: 'Teoría' } },
    fortalecimiento,
  })

  it('en la Práctica nombra el contenido y el grado, y no depende del tema nuevo', () => {
    const o = contenidosAFortalecer({ nivel: 'Primaria', area: 'Matemática', grado: '3°' }).opciones.find(
      (x) => x.grado === 2 && /multiplicación/i.test(x.texto),
    )
    const f = { id: o.id, grado: o.grado, dominio: o.dominio, texto: o.texto, actividad: o.actividad }
    const linea = lineaDeFortalecimiento(f)
    expect(linea).toMatch(/^Fortalecimiento \(aprendizaje fundamental de 2\.°, Números y operaciones\): Comprensión básica de la multiplicación y la división, por estaciones/)
    expect(linea).not.toMatch(/adaptaci/i)
    expect(semanaAFormato(semana(f)).momentos).toContain(linea)
    // Reabierto, el texto guardado ya la trae: no se repite.
    const reabierta = semana(f)
    reabierta.secuencia.practica.texto = `Resolvemos sumas (Práctica)\n${linea}`
    expect(semanaAFormato(reabierta).momentos.split(linea).length - 1).toBe(1)
    expect(semanaAFormato(semana(null)).momentos).not.toContain('Fortalecimiento')
  })

  it('sin Anexo 1, el tema que escribió el maestro con el respaldo del Art. 50', () => {
    const linea = lineaDeFortalecimiento({ libre: 'Ecuaciones de primer grado.' })
    expect(linea).toBe(
      'Fortalecimiento de los aprendizajes (RM 0001/2026, Art. 50): reforzamiento de «Ecuaciones de primer grado» a partir de la evaluación, por estaciones: apoyo intensivo para quienes no lo lograron, consolidación para quienes están en proceso y profundización para quienes ya lo lograron.',
    )
  })

  it('los PDC guardados antes del cambio conservan su línea mientras el tema siga', () => {
    const viejo = { contenidoId: 'c1', dominio: 'Números y operaciones', actividad: 'Usar material concreto.' }
    expect(semanaAFormato(semana(viejo)).momentos).toContain('Fortalecimiento de aprendizajes por estaciones')
    expect(semanaAFormato(semana({ ...viejo, contenidoId: 'otro' })).momentos).not.toContain('Fortalecimiento')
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
