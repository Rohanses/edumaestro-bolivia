import { describe, expect, it } from 'vitest'
import { ACTIVIDADES } from './estrategiaSecundariaActividades.js'
import { CAPACIDADES, CRITERIOS } from './estrategiaSecundariaDatos.js'
import {
  EXP_CAPACIDADES,
  EXP_SESIONES,
  PREFIJO_SECUNDARIA,
  actividadPorId,
  cambioDelCurso,
  capacidadesElegidas,
  claveAreaSecundaria,
  estrategiaSecundariaDeArea,
  lineaSesion,
  opcionesDe,
  paginasDelMaterial,
  proponerSesiones,
  sesionesHechas,
  urlPagina,
} from './estrategiaSecundaria.js'
import { estrategiaDeArea, esLineaEstrategia, sinLineasEstrategia } from './estrategiaEnMateria.js'
import { areaAFormato } from './pdcFormato.js'
import { datosInformeSecundaria } from './informeEstrategiaSecundaria.js'
import { ponerExperiencia } from './estrategiaRespaldo.js'
import { ponerMarca } from './rutaRefuerzo.js'

const area = (nombre, est) => ({
  area: nombre,
  semanas: [0, 1, 2, 3].map((i) => ({ contenido: { titulo: `Tema ${i + 1}` } })),
  estrategia: est,
})

describe('Estrategia en Secundaria: los datos del documento', () => {
  it('trae las 114 actividades del Anexo 1, cada una con sus páginas', () => {
    expect(ACTIVIDADES).toHaveLength(114)
    for (const [id, titulo, r, e, crit, desde, hasta] of ACTIVIDADES) {
      expect(id).toMatch(/^[a-z]+\.(lec|esc|ora|log|ind)\.\d+$/)
      expect(titulo && r && e).toBeTruthy()
      expect(CRITERIOS[id.split('.')[1]][crit]).toBeTruthy()
      expect(desde).toBeGreaterThan(0)
      expect(hasta).toBeGreaterThanOrEqual(desde)
    }
  })

  it('cinco capacidades con cuatro criterios cada una (punto 5.1)', () => {
    expect(CAPACIDADES.map((c) => c.k)).toEqual(['lec', 'esc', 'ora', 'log', 'ind'])
    for (const c of CAPACIDADES) expect(CRITERIOS[c.k]).toHaveLength(4)
  })
})

describe('el área del PDC', () => {
  it('reconoce cada área de Secundaria sin confundirlas', () => {
    expect(claveAreaSecundaria('Educación Física y Deportes')).toBe('ef')
    expect(claveAreaSecundaria('Física')).toBe('fis')
    expect(claveAreaSecundaria('Biología-Geografía')).toBe('bio')
    expect(claveAreaSecundaria('Comunicación y Lenguajes: Lengua Castellana y Originaria')).toBe(
      'cyl',
    )
    expect(claveAreaSecundaria('Lengua Originaria')).toBe('lor')
    expect(claveAreaSecundaria('Cosmovisiones, Filosofía y Psicología')).toBe('cos')
  })

  it('donde el Anexo 1 no trae actividad, va la orientación general rotulada así', () => {
    const lex = opcionesDe('lex', 'lec')
    expect(lex.length).toBeGreaterThan(0)
    expect(lex.every((a) => a.general)).toBe(true)
    // Valores no trae lógico-matemático en el Anexo 1.
    expect(opcionesDe('val', 'log').every((a) => a.general)).toBe(true)
    const linea = lineaSesion(lex[0], { tema: 'Greetings', clave: 'lex' })
    expect(linea).toContain('Orientación general del documento (punto 4)')
    expect(linea).not.toContain('Anexo 1')
  })

  it('propone una actividad distinta por semana', () => {
    const s = proponerSesiones('bio', 'lec', [0, 2])
    expect(s.map((x) => x.s)).toEqual([0, 2])
    expect(s[0].act).not.toBe(s[1].act)
  })
})

describe('en el PDC', () => {
  const est = {
    id: 'sec',
    momento: 'practica',
    minutos: 20,
    sesiones: proponerSesiones('bio', 'lec', [0, 2]),
  }

  it('pone la actividad en las semanas elegidas, con el tema y la evidencia', () => {
    const r = estrategiaSecundariaDeArea(area('Biología-Geografía', est), { nivel: 'Secundaria' })
    expect(r.porSemana[1]).toBeNull()
    const l = r.porSemana[0].lineas[0]
    expect(l.startsWith(PREFIJO_SECUNDARIA)).toBe(true)
    expect(l).toContain('Lectura · 20 min')
    expect(l).toContain('«tema 1»')
    expect(l).toContain('Evidencia:')
    expect(r.verificacion[0]).toMatch(/^Lectura: .*\(Inicial \/ En proceso \/ Logrado\)$/)
    expect(r.material).toHaveLength(2)
  })

  it('no aplica fuera de Secundaria', () => {
    expect(estrategiaSecundariaDeArea(area('Matemática', est), { nivel: 'Primaria' })).toBeNull()
  })

  it('entra por estrategiaDeArea con el nombre del momento, y sus líneas se pueden quitar', () => {
    const r = estrategiaDeArea(area('Biología-Geografía', est), { nivel: 'Secundaria' })
    expect(r.porSemana[0].momento).toBe('Práctica')
    const l = r.porSemana[0].lineas[0]
    expect(esLineaEstrategia(l)).toBe(true)
    expect(sinLineasEstrategia(`Leemos.\n${l}`).trim()).toBe('Leemos.')
  })

  it('la verificación va aparte y el material viaja al Word', () => {
    const f = areaAFormato(area('Biología-Geografía', est), { nivel: 'Secundaria', grado: '3ro' })
    expect(f.criterios.verificacion.length).toBeGreaterThan(0)
    expect(f.materialEstrategia).toHaveLength(2)
    expect(f.estrategia).toEqual(est)
  })

  it('las páginas del material no se repiten y tienen su imagen', () => {
    const m = [{ paginas: [10, 12] }, { paginas: [12, 13] }]
    expect(paginasDelMaterial(m)).toEqual([10, 11, 12, 13])
    expect(urlPagina(7)).toBe('/estrategia-secundaria/p-007.jpg')
    const a = actividadPorId(est.sesiones[0].act)
    expect(a.paginas[0]).toBeGreaterThan(10)
  })
})

describe('en el Cuaderno y el informe', () => {
  const curso = {
    id: 'c1',
    level: 'Secundaria',
    students: [{ name: 'Ana' }, { name: 'Beto' }, { name: 'Ceci' }],
  }
  const claveDe = (s) => s.name

  it('cuenta inicio, cierre, quiénes subieron y quiénes siguen', () => {
    const m = { Ana: { d: 'N', c: 'L' }, Beto: { d: 'P', c: 'P' }, Ceci: { d: 'N' } }
    const r = cambioDelCurso(curso.students, (s, mom) => m[s.name][mom] ?? '')
    expect(r.inicio).toEqual({ N: 2, P: 1, L: 0, sin: 0 })
    expect(r.cierre).toEqual({ N: 0, P: 1, L: 1, sin: 1 })
    expect(r.subieron).toBe(1)
    expect(r.siguen.map((s) => s.name)).toEqual(['Beto'])
  })

  it('el informe sale de las marcas y la experiencia guardadas en refuerzo', () => {
    let r = {}
    const lugar = { cursoId: 'c1', periodoId: 't3' }
    r = ponerExperiencia(r, { ...lugar, id: EXP_CAPACIDADES, texto: 'lec,ora' })
    r = ponerExperiencia(r, { ...lugar, id: EXP_SESIONES, texto: '4' })
    r = ponerExperiencia(r, { ...lugar, id: 'sec-funciono', texto: 'Los debates' })
    r = ponerMarca(r, { ...lugar, clave: 'Ana', momento: 'd', indId: 'sec-lec', valor: 'N' })
    r = ponerMarca(r, { ...lugar, clave: 'Ana', momento: 'c', indId: 'sec-lec', valor: 'L' })
    const d = datosInformeSecundaria({ refuerzo: r, curso, periodoId: 't3', claveDe })
    expect(d.filas.map((f) => f.cap.k)).toEqual(['lec', 'ora'])
    expect(d.filas[0].subieron).toBe(1)
    expect(d.sesiones).toBe(4)
    expect(d.experiencia.map((q) => q.id)).toEqual(['sec-funciono'])
    expect(capacidadesElegidas({ [EXP_CAPACIDADES]: 'lec,xxx' })).toEqual(['lec'])
    expect(sesionesHechas({ [EXP_SESIONES]: '99' })).toBe(12)
  })
})
