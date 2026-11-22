import { describe, expect, it } from 'vitest'
import { claveEstudiante, hayLecturasDelDia, registrarLectura } from './asistenciaCuaderno.js'
import {
  ausenciaEn,
  entregaDe,
  licenciasDeLaAusencia,
  listaDeAusentes,
  ponerAusencia,
  ponerEntregaSemana,
  quitarAusencia,
  quitarLicenciasDesde,
  resumenEntregas,
  semanasDeLaAusencia,
  tareaDeLaSemana,
  tareasDeLaAusencia,
} from './ausenciasCuaderno.js'
import { casillasDelRegistro, puntajePorDimension, tareaId } from './notasDeClase.js'
import { reclavar } from './editarLista.js'
import { crearTareasPdf } from './tareasAusenciaPdf.js'

const curso = {
  id: 'c5',
  label: 'Primaria 5° A',
  grade: '5',
  parallel: 'A',
  students: [{ name: 'APAZA ANA' }, { name: 'BLANCO LUIS' }],
}
const [ana, luis] = curso.students
const k = (s) => claveEstudiante(s, curso)
const producto = (id, dimension, criterio) => ({ id, dimension, medicion: 'cotejo', criterio })
const clase = (fecha, num, semana, tema) => ({
  fecha,
  num,
  semana,
  tema,
  productos: [producto('h1', 'hacer', 0), producto('s1', 'saber', 0), producto('r1', 'ser', 0)],
})
const clases = [
  clase('2026-10-01', 2, 1, 'Fracciones'),
  clase('2026-10-03', 2, 1, 'Fracciones'),
  clase('2026-10-08', 2, 2, 'Decimales'),
  clase('2026-10-15', 2, 3, 'Porcentajes'),
]
const viaje = { motivo: 'viaje', desde: '2026-10-01', hasta: '2026-10-10' }

describe('ausencias largas', () => {
  it('se anota y se quita, y dice si una fecha cae dentro', () => {
    let a = ponerAusencia({}, { cursoId: 'c5', clave: k(ana), datos: viaje })
    expect(ausenciaEn(a, 'c5', k(ana), '2026-10-10')).toMatchObject({ motivo: 'viaje' })
    expect(ausenciaEn(a, 'c5', k(ana), '2026-10-11')).toBeNull()
    a = quitarAusencia(a, { cursoId: 'c5', clave: k(ana) })
    expect(a.c5).toEqual({})
  })

  it('sus clases quedan con licencia; la falta puesta antes pasa a L y lo que vino se respeta', () => {
    const marcas = { c5: { '2026-10-01': { [k(ana)]: 'F' }, '2026-10-03': { [k(ana)]: 'A' } } }
    const r = licenciasDeLaAusencia(marcas, {
      cursoId: 'c5',
      clave: k(ana),
      fechas: clases.map((c) => c.fecha),
      ausencia: viaje,
    })
    expect(r.c5['2026-10-01'][k(ana)]).toBe('L')
    expect(r.c5['2026-10-03'][k(ana)]).toBe('A')
    expect(r.c5['2026-10-08'][k(ana)]).toBe('L')
    expect(r.c5['2026-10-15']?.[k(ana)]).toBeUndefined()
  })

  it('la tarea va por semana: dos clases de la misma semana son UNA tarea', () => {
    const semanas = semanasDeLaAusencia(clases, viaje)
    expect(semanas.map((s) => [s.numero, s.tema, s.clases.length, s.entrega])).toEqual([
      [1, 'Fracciones', 2, '2026-10-04'], // el domingo de esa semana
      [2, 'Decimales', 1, '2026-10-11'],
    ])
  })
})

describe('las entregas llegan a la nota del trimestre', () => {
  const semanas = semanasDeLaAusencia(clases, viaje)
  let notas = {}
  for (const d of ['saber', 'hacer', 'ser'])
    notas = ponerEntregaSemana(notas, {
      cursoId: 'c5',
      clave: k(ana),
      semana: semanas[0],
      dimension: d,
      valor: 'S',
    })
  notas = ponerEntregaSemana(notas, {
    cursoId: 'c5',
    clave: k(ana),
    semana: semanas[1],
    dimension: 'saber',
    valor: 'P',
  })

  it('se anota en todas las clases de la semana y se lee de vuelta', () => {
    expect(notas.c5['2026-10-03'][k(ana)][tareaId('saber')]).toBe('S')
    expect(entregaDe(notas.c5, k(ana), semanas[1], 'saber')).toBe('P')
    expect(
      resumenEntregas({
        notasCurso: notas.c5,
        clave: k(ana),
        clases: semanas.map((s) => s.clases[0]),
      }),
    ).toMatchObject({ completas: 1, incompletas: 1, pendientes: 0 })
  })

  it('cuenta en la casilla del criterio de esa clase, como una nota de clase', () => {
    const c = casillasDelRegistro({ notasCurso: notas.c5, clave: k(ana), clases })
    // Saber: S, S, P → (1 + 1 + 0,6) / 3 × 45 = 39
    expect(c.saber[0]).toBe(39)
    expect(c.hacer[0]).toBe(40)
    expect(puntajePorDimension({ notas, cursoId: 'c5', clave: k(ana), clases }).saber).toBe(39)
  })

  it('no toca la nota de los compañeros que sí vinieron', () => {
    const conLuis = {
      c5: { ...notas.c5, '2026-10-01': { ...notas.c5['2026-10-01'], [k(luis)]: { s1: 'N' } } },
    }
    expect(casillasDelRegistro({ notasCurso: conLuis.c5, clave: k(luis), clases }).saber[0]).toBe(0)
  })
})

describe('el PDF de tareas', () => {
  it('va a la familia con la parte del estudiante, sin decir el motivo', () => {
    const pdf = crearTareasPdf({
      config: { area: 'Matemática', maestro: 'Juan Pérez' },
      curso,
      estudiante: ana,
      ausencia: { ...viaje, motivo: 'salud', reducida: true },
      clases,
    }).output()
    expect(pdf).toContain('Para la familia')
    expect(pdf).toContain('Para ti, APAZA ANA')
    expect(pdf).toContain('Fracciones')
    expect(pdf).toContain('15 minutos')
    expect(pdf).not.toMatch(/hospital|salud/i)
    expect(pdf).not.toContain('Porcentajes')
  })
})

describe('corregir el nombre', () => {
  it('mueve su ausencia a la clave nueva', () => {
    const r = reclavar({ ausencias: { c5: { vieja: viaje } } }, 'c5', [['vieja', 'nueva']])
    expect(r.ausencias.c5).toEqual({ nueva: viaje })
  })
})

describe('vuelve antes', () => {
  it('se quitan las licencias de los días que vienen, no las pasadas ni lo marcado a mano', () => {
    const marcas = {
      c5: {
        '2026-10-01': { [k(ana)]: 'L' },
        '2026-10-03': { [k(ana)]: 'L' },
        '2026-10-08': { [k(ana)]: 'L', [k(luis)]: 'L' },
      },
    }
    const r = quitarLicenciasDesde(marcas, {
      cursoId: 'c5',
      clave: k(ana),
      fechas: clases.map((c) => c.fecha),
      ausencia: viaje,
      desde: '2026-10-03',
    })
    expect(r.c5['2026-10-01'][k(ana)]).toBe('L')
    expect(r.c5['2026-10-03'][k(ana)]).toBeUndefined()
    expect(r.c5['2026-10-08'][k(ana)]).toBeUndefined()
    expect(r.c5['2026-10-08'][k(luis)]).toBe('L')
  })

  it('si escanea su credencial, la licencia de la ausencia pasa a asistencia', () => {
    const marcas = { c5: { '2026-10-03': { [k(ana)]: 'L' } } }
    const lectura = { cursoId: 'c5', fecha: '2026-10-03', clave: k(ana), marca: 'A' }
    // Una licencia a mano (un permiso de un día) no se pisa…
    expect(registrarLectura(marcas, lectura)).toBeNull()
    // …la de una ausencia larga sí: escaneó, volvió.
    const r = registrarLectura(marcas, { ...lectura, pisarLicencia: true })
    expect(r.c5['2026-10-03'][k(ana)]).toBe('A')
    // Lo que no es licencia no se pisa: una lectura repetida no cambia nada.
    expect(
      registrarLectura(r, { cursoId: 'c5', fecha: '2026-10-03', clave: k(ana), marca: 'R' }),
    ).toBeNull()
  })

  it('las licencias no cuentan como tanda: la primera foto del día sigue siendo asistencia', () => {
    expect(hayLecturasDelDia({ [k(ana)]: 'L' })).toBe(false)
    expect(hayLecturasDelDia({ [k(ana)]: 'L', [k(luis)]: 'A' })).toBe(true)
  })
})

describe('la tarea de cada semana', () => {
  const opciones = { area: 'Matemática', nivel: 'Primaria', grado: '5' }
  const clase = { tema: 'Fracciones', descripcion: 'Fracciones equivalentes en la vida cotidiana.' }

  it('dice qué va a aprender y trae Aprendo, Practico y Reflexiono', () => {
    const t = tareaDeLaSemana(clase, opciones)
    expect(t.aprender).toBe('Fracciones equivalentes en la vida cotidiana.')
    expect(t.aprendo.length).toBe(2)
    expect(t.practico[0]).toMatch(/Fracciones/)
    expect(t.reflexiono.length).toBe(2)
    expect(t.foto.length).toBeGreaterThan(0)
  })

  it('cada semana trae actividades distintas', () => {
    const a = tareaDeLaSemana(clase, { ...opciones, indice: 0 })
    const b = tareaDeLaSemana(clase, { ...opciones, indice: 1 })
    expect(a.aprendo[0]).not.toBe(b.aprendo[0])
  })

  it('las consignas son sencillas: una acción corta, que dice cuánto, sin preguntas de examen', () => {
    const areas = [
      ['Matemática', 'Primaria', '2'],
      ['Matemática', 'Secundaria', '3'],
      ['Comunicación y Lenguajes', 'Primaria', '5'],
      ['Ciencias Naturales', 'Primaria', '4'],
      ['Ciencias Sociales', 'Secundaria', '1'],
      ['Educación Musical', 'Secundaria', '2'],
      ['Educación Física y Deportes', 'Primaria', '6'],
      ['Técnica Tecnológica', 'Secundaria', '4'],
    ]
    for (const [area, nivel, grado] of areas)
      for (const indice of [0, 1, 2])
        for (const salud of [false, true]) {
          const t = tareaDeLaSemana(clase, { area, nivel, grado, indice, salud })
          for (const c of [...t.aprendo, ...t.practico, ...t.reflexiono]) {
            expect(c.length).toBeLessThanOrEqual(110)
            expect(c).not.toMatch(/elementos o características|fundamenta|acción concreta/i)
          }
        }
  })

  it('a los pequeños se les pide dibujar y contar, no redactar', () => {
    const t = tareaDeLaSemana(clase, { area: 'Matemática', nivel: 'Primaria', grado: '2°' })
    expect([...t.aprendo, ...t.practico].join(' ')).toMatch(/Dibuja|Dibújalos/)
    expect(t.aprendo.join(' ')).not.toMatch(/Escribe con tus palabras/)
  })

  it('Matemática práctica ejercicios y Lenguaje escribe: cada área, lo suyo', () => {
    const mate = tareaDeLaSemana(clase, { area: 'Matemática', nivel: 'Primaria', grado: '5' })
    expect(mate.practico[0]).toMatch(/ejercicios|problema/)
    const leng = tareaDeLaSemana(clase, {
      area: 'Comunicación y Lenguajes',
      nivel: 'Primaria',
      grado: '5',
    })
    expect(leng.practico[0]).toMatch(/oraciones|renglones/)
  })

  it('con carga reducida, lo esencial; por salud, sin esfuerzo físico', () => {
    expect(tareaDeLaSemana(clase, { ...opciones, reducida: true }).aprendo.length).toBe(1)
    const guia = {
      titulo: 'El saque bajo',
      reto: '¿?',
      calentamiento: 'Movilidad',
      lluvia: 'Saque con un globo',
      pagina: { titulo: 'Así se saca', bitacora: 'x' },
    }
    const ef = { tema: 'Voleibol: el saque', guia }
    const enCasa = tareaDeLaSemana(ef, { area: 'Educación Física' })
    expect(enCasa.practico.join(' ')).toMatch(/globo/)
    expect(enCasa.conCuadernillo).toBe(true)
    const sinEsfuerzo = tareaDeLaSemana(ef, { area: 'Educación Física', salud: true })
    expect(sinEsfuerzo.practico.join(' ')).toMatch(/Sin esfuerzo físico/)
    expect(sinEsfuerzo.practico.join(' ')).not.toMatch(/Calienta/)
  })
})

describe('Educación Física en casa', () => {
  it('la práctica es la de su deporte en casa, no los textos de cancha, y salta las páginas de equipo', () => {
    const guia = {
      titulo: 'El saque bajo',
      reto: '¿?',
      calentamiento: 'Al sonar el silbato…',
      lluvia: 'En el aula',
      evaluacion: { hacer1: { que: 'Saques que pasan la cuerda', medicion: 'conteo', meta: 10 } },
      pagina: { titulo: 'Así se saca', bloques: [] },
    }
    const t = tareaDeLaSemana({ tema: 'Voleibol', guia }, { area: 'Educación Física' })
    expect(t.practico.join(' ')).toMatch(/globo/)
    expect(t.practico.join(' ')).toMatch(/Anota tu mejor marca/)
    expect(t.practico.join(' ')).not.toMatch(/silbato/)
    const torneo = {
      ...guia,
      pagina: {
        titulo: 'Informe del torneo',
        bloques: [{ instrucciones: ['¿Cómo salió mi equipo?'] }],
      },
    }
    expect(
      tareaDeLaSemana({ tema: 'Voleibol', guia: torneo }, { area: 'Educación Física' })
        .conCuadernillo,
    ).toBe(false)
  })
})

describe('Educación Física de Primaria, en casa', () => {
  const ef = { area: 'Educación Física y Deportes', nivel: 'Primaria' }
  const practica = (tema, opciones = {}) =>
    tareaDeLaSemana({ tema }, { ...ef, grado: '5', ...opciones }).practico.join(' ')

  it('cada deporte con su práctica casera: nada de «El enroque con un globo»', () => {
    expect(practica('Ajedrez: el enroque')).toMatch(/partida/)
    expect(practica('Ajedrez: el enroque')).not.toMatch(/globo|Calienta/)
    expect(practica('Fútbol: técnica básica')).toMatch(/zapatos como arco/)
    expect(practica('Mini básquet: sistemas de juego básico')).toMatch(/balde/)
    expect(practica('Salud comunitaria y nutrición')).toMatch(/altura/)
    expect(practica('Carrera con obstáculos')).toMatch(/sin tocarlos/)
    expect(practica('Lanzamiento del vortex')).toMatch(/Lánzala/)
    expect(practica('Juegos motores tradicionales y populares')).toMatch(/jugaba de niño/)
  })

  it('la familia de la guía manda sobre el título: «juegos cooperativos» de capacidades', () => {
    const guia = { titulo: 'Capacidades en juegos cooperativos', familia: 'Capacidades físicas' }
    const t = tareaDeLaSemana({ tema: 'x', guia }, { ...ef, grado: '5' })
    expect(t.practico.join(' ')).toMatch(/sentadillas/)
  })

  it('siempre dice qué anotar, y lo que se anota es lo que se ve en el video', () => {
    for (const tema of ['Voleibol: el saque', 'Equilibrio en un pie', 'Algo sin nombre conocido'])
      expect(practica(tema)).toMatch(/Anota/)
  })

  it('los pequeños hacen menos repeticiones y no hacen rollos', () => {
    expect(practica('Fútbol: técnica básica', { grado: '2' })).toMatch(/5 veces/)
    expect(practica('Gimnasia básica', { grado: '1' })).not.toMatch(/rollos/)
  })

  it('enfermo: sin esfuerzo físico, salvo lo que se hace sentado como el ajedrez', () => {
    expect(practica('Fútbol: técnica básica', { salud: true })).toMatch(/Sin esfuerzo físico/)
    expect(practica('Fútbol: técnica básica', { salud: true })).not.toMatch(/Calienta/)
    expect(practica('Ajedrez: el enroque', { salud: true })).toMatch(/partida/)
  })
})

describe('la lista de todos los que tienen permiso', () => {
  it('junta todos los cursos: primero los que faltan ahora, luego los que debían volver', () => {
    const otro = {
      id: 'c6',
      label: '6° B',
      grade: '6',
      parallel: 'B',
      students: [{ name: 'CRUZ EVA' }],
    }
    const eva = otro.students[0]
    const ausencias = {
      c5: {
        [k(ana)]: { motivo: 'viaje', desde: '2026-09-01', hasta: '2026-09-20' },
        [k(luis)]: { motivo: 'salud', desde: '2026-10-10', hasta: '2026-10-30' },
      },
      c6: {
        [claveEstudiante(eva, otro)]: { motivo: 'salud', desde: '2026-09-25', hasta: '2026-10-15' },
      },
    }
    const lista = listaDeAusentes({ cursos: [curso, otro], ausencias, hoy: '2026-10-01' })
    expect(lista.map((x) => [x.s.name, x.curso.label, x.estado])).toEqual([
      ['CRUZ EVA', '6° B', 'ahora'],
      ['APAZA ANA', 'Primaria 5° A', 'vencida'],
      ['BLANCO LUIS', 'Primaria 5° A', 'proxima'],
    ])
    expect(listaDeAusentes({ cursos: [curso], ausencias: {}, hoy: '2026-10-01' })).toEqual([])
  })
})

describe('una tarea cada dos clases, como mucho 6 y sin repetir tema (22-11-2026)', () => {
  const temas = ['Salud', 'Salud', 'Vóley', 'Vóley', 'Vóley', 'Vóley', 'Básquet', 'Básquet']
  const largas = Array.from({ length: 24 }, (_, i) => {
    const d = new Date(Date.UTC(2026, 8, 1 + i * 3)).toISOString().slice(0, 10)
    return clase(d, 1, i + 1, temas[i % temas.length] + (i >= 8 ? ` ${Math.floor(i / 8)}` : ''))
  })
  const todoElAnio = { motivo: 'viaje', desde: '2026-08-01', hasta: '2026-12-31' }

  it('no pasan de 6 y ninguna repite tema', () => {
    const t = tareasDeLaAusencia(largas, todoElAnio)
    expect(t.length).toBe(6)
    expect(new Set(t.map((x) => x.tema)).size).toBe(6)
  })

  it('todas las clases quedan en alguna tarea, para que su entrega tenga nota', () => {
    const t = tareasDeLaAusencia(largas, todoElAnio)
    expect(t.flatMap((x) => x.clases).length).toBe(24)
  })

  it('con 4 clases salen 2 tareas: una cada dos clases', () => {
    expect(tareasDeLaAusencia(clases, todoElAnio).map((x) => x.tema)).toEqual([
      'Fracciones',
      'Decimales',
    ])
  })

  it('si un tramo no trae nada nuevo, se suma a la tarea anterior', () => {
    const mismas = ['2026-10-01', '2026-10-02', '2026-10-03', '2026-10-04'].map((f) =>
      clase(f, 1, 1, 'Vóley'),
    )
    const t = tareasDeLaAusencia(mismas, todoElAnio)
    expect(t.length).toBe(1)
    expect(t[0].clases.length).toBe(4)
  })

  it('el PDF trae las tareas con dibujo para colorear y no más de 6', () => {
    const pdf = crearTareasPdf({
      config: { area: 'Matemática' },
      curso,
      estudiante: ana,
      ausencia: todoElAnio,
      clases: largas,
    }).output()
    expect(pdf).toContain('Mi camino de tareas')
    expect(pdf).toContain('Colorea el dibujo')
    expect(pdf).toContain('TAREA 6')
    expect(pdf).not.toContain('TAREA 7')
  })
})
