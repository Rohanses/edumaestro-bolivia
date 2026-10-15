import { describe, expect, it } from 'vitest'
import {
  CAPACIDADES,
  capacidadesDeLaSemana,
  criterioCapacidadVigente,
  familiaDelArea,
  lineaDeCapacidad,
} from './capacidades.js'
import { criteriosDeArea, cupoCriterios, semanaAFormato } from './pdcFormato.js'

const SEC = { practica: { texto: 'Observamos el entorno.' }, teoria: { texto: 'Explicamos.' } }

function semanaCon(caps, { id = 'c1', titulo = 'Las fracciones' } = {}) {
  return {
    contenido: { id, titulo },
    secuencia: {
      ...SEC,
      criterios: [
        { dimension: 'SABER', texto: 'Saber 1' },
        { dimension: 'SABER', texto: 'Saber 2' },
        { dimension: 'SABER', texto: 'Saber 3' },
        { dimension: 'HACER', texto: 'Hacer 1' },
        { dimension: 'SER', texto: 'Ser 1' },
      ],
    },
    capacidades: caps ? { contenidoId: id, items: caps } : null,
  }
}

describe('las siete capacidades (RM 0001/2026, Art. 51 y 52; Estrategia 2026)', () => {
  it('son exactamente las siete acordadas y ninguna va a Decidir', () => {
    expect(CAPACIDADES.map((c) => c.id)).toEqual([
      'lectura',
      'escritura',
      'comprension_oral',
      'expresion_oral',
      'logico',
      'indagacion',
      'creatividad',
    ])
    for (const c of CAPACIDADES) expect(['SABER', 'HACER']).toContain(c.dimension)
  })

  it('lectura y escritura citan el Art. 52 (papel y mano)', () => {
    const r = Object.fromEntries(CAPACIDADES.map((c) => [c.id, c.respaldo]))
    expect(r.lectura).toMatch(/Art\. 52/)
    expect(r.escritura).toMatch(/Art\. 52/)
  })

  it('sólo las seis áreas de la primera tanda tienen banco', () => {
    expect(familiaDelArea({ nivel: 'Primaria', area: 'Matemática' })).toBe('matematica')
    expect(familiaDelArea({ nivel: 'Primaria', area: 'Comunicación y Lenguajes' })).toBe('lenguaje')
    expect(familiaDelArea({ nivel: 'Primaria', area: 'Ciencias Naturales' })).toBe('ciencias')
    expect(familiaDelArea({ nivel: 'Secundaria', area: 'Comunicación y Lenguajes' })).toBe(
      'lenguaje',
    )
    expect(familiaDelArea({ nivel: 'Secundaria', area: 'Ciencias Sociales' })).toBe('sociales')
    expect(familiaDelArea({ nivel: 'Secundaria', area: 'Biología-Geografía' })).toBe('ciencias')
    expect(familiaDelArea({ nivel: 'Secundaria', area: 'Matemática' })).toBeNull()
    expect(familiaDelArea({ nivel: 'Primaria', area: 'Educación Física' })).toBeNull()
    expect(familiaDelArea({ nivel: 'Inicial', area: 'Comunicación y Lenguajes' })).toBeNull()
  })

  it('cada actividad lleva el tema de la semana y ningún hueco sin llenar', () => {
    for (const area of ['Comunicación y Lenguajes', 'Ciencias Sociales', 'Biología-Geografía']) {
      for (const semana of [1, 2]) {
        const caps = capacidadesDeLaSemana({ nivel: 'Secundaria', area, titulo: 'El agua', semana })
        expect(caps).toHaveLength(7)
        for (const c of caps) {
          expect(c.actividad).toContain('«El agua»')
          expect(c.actividad).not.toMatch(/\{|\}/)
          expect(c.criterio.texto).not.toMatch(/\{|\}/)
        }
      }
    }
  })

  it('la extensión del escrito depende del nivel', () => {
    const esc = (nivel, area) =>
      capacidadesDeLaSemana({ nivel, area, titulo: 'X', semana: 1 }).find(
        (c) => c.id === 'escritura',
      )
    expect(esc('Primaria', 'Matemática').actividad).toContain('tres oraciones')
    expect(esc('Secundaria', 'Ciencias Sociales').actividad).toContain('cinco a ocho líneas')
  })

  it('semanas impar y par no repiten la misma frase', () => {
    const a = capacidadesDeLaSemana({
      nivel: 'Primaria',
      area: 'Matemática',
      titulo: 'X',
      semana: 1,
    })
    const b = capacidadesDeLaSemana({
      nivel: 'Primaria',
      area: 'Matemática',
      titulo: 'X',
      semana: 2,
    })
    a.forEach((c, i) => expect(c.actividad).not.toBe(b[i].actividad))
  })
})

describe('la capacidad en el PDC', () => {
  const lectura = capacidadesDeLaSemana({
    nivel: 'Primaria',
    area: 'Matemática',
    titulo: 'Las fracciones',
  }).find((c) => c.id === 'lectura')
  const item = {
    id: 'lectura',
    nombre: lectura.nombre,
    respaldo: lectura.respaldo,
    actividad: lectura.actividad,
  }

  it('se suma al final de la Práctica, no a otro momento', () => {
    const f = semanaAFormato(semanaCon([item]))
    const [practica, teoria] = f.momentos.split('\n\n')
    expect(practica).toContain(lineaDeCapacidad(item))
    expect(teoria).not.toContain('Fortalecimiento')
  })

  it('no se cuela si el maestro cambió el tema de la semana', () => {
    const s = semanaCon([item])
    s.contenido = { id: 'otro', titulo: 'Otro tema' }
    expect(semanaAFormato(s).momentos).not.toContain('Fortalecimiento')
  })

  it('como criterio REEMPLAZA uno de su dimensión: el cupo no crece', () => {
    const area = {
      semanas: [semanaCon([item])],
      criterioCapacidad: {
        semana: 1,
        contenidoId: 'c1',
        capacidad: 'lectura',
        ...lectura.criterio,
      },
    }
    const sin = criteriosDeArea({ semanas: area.semanas }, 2)
    const con = criteriosDeArea(area, 2)
    expect(con.saber).toHaveLength(cupoCriterios(2).SABER)
    expect(con.saber[0]).toBe(lectura.criterio.texto)
    expect(con.saber).toHaveLength(sin.saber.length)
    expect(con.ser).toEqual(sin.ser)
    expect(con.hacer).toEqual(sin.hacer)
    expect(con).not.toHaveProperty('decidir')
  })

  it('el criterio se cae solo si la capacidad ya no está elegida', () => {
    const area = {
      semanas: [semanaCon(null)],
      criterioCapacidad: {
        semana: 1,
        contenidoId: 'c1',
        capacidad: 'lectura',
        ...lectura.criterio,
      },
    }
    expect(criterioCapacidadVigente(area)).toBeNull()
    expect(criteriosDeArea(area, 2).saber).not.toContain(lectura.criterio.texto)
  })

  it('nunca entra como criterio de Decidir ni de Ser', () => {
    const area = {
      semanas: [semanaCon([item])],
      criterioCapacidad: {
        semana: 1,
        contenidoId: 'c1',
        capacidad: 'lectura',
        dimension: 'DECIDIR',
        texto: 'X',
      },
    }
    expect(criterioCapacidadVigente(area)).toBeNull()
  })
})

describe('las capacidades en la Ruta de refuerzo', () => {
  it('cada capacidad trae indicador, tres estaciones, consigna por grupo y qué hacer en casa', async () => {
    const { RUTA_CAPACIDADES, hojaDeCapacidad, casaDeCapacidad, indDeCapacidad } =
      await import('./capacidades.js')
    for (const c of CAPACIDADES) {
      const r = RUTA_CAPACIDADES[c.id]
      expect(r.indicador.length).toBeGreaterThan(20)
      expect(r.estaciones).toHaveLength(3)
      for (const n of ['N', 'P', 'L']) {
        expect(hojaDeCapacidad(indDeCapacidad(c.id), n).length).toBeGreaterThan(30)
        expect(casaDeCapacidad(indDeCapacidad(c.id), n).length).toBeGreaterThan(30)
      }
    }
  })
})
