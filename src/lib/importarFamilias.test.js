import { describe, expect, it } from 'vitest'
import {
  agruparFamilias,
  apodoDe,
  enlaceWhatsApp,
  leerCelular,
  leerCurso,
  leerHoja,
  diaBolivia,
  enlaceGrupoValido,
  faltan,
  fechaHoraBolivia,
  ordenarPorFecha,
  mensajeGrupo,
  mensajeInvitacion,
  paraImportar,
} from './importarFamilias.js'

// Así llega la hoja del formulario de Google del dueño (15-11-2026), en CSV.
const HOJA = `Marca temporal,Curso del estudiante,Paralelo,Nombre completo del estudiante,"Nombre del padre, madre o tutor",Número de celular del tutor
15/11/2026 10:30:56,2do de primaria,A,LUCIANA NAOMI JIMÉNEZ HUALLPA. ,REYNA JHANNET HUALLPA,62404438
15/11/2026 11:23:57,4to de primaria,B,Alessandra Zafira Quisbert Larico,Judith Aracely Larico Yujra,73048079
15/11/2026 11:25:25,2do de primaria,A,Zoe Ambar Quisbert Larico,Judith Aracely Larico Yujra,73048079
15/11/2026 12:04:04,4to de primaria,B,Gabriel flores calle ,Juana calle chipana ,72576211
15/11/2026 12:05:59,4to de primaria,B,Gabriel flores calle ,Juana calle chipana ,72576211
15/11/2026 12:19:37,4to de primaria,A,Daynner Silverio Blanco Choque,Elizabeth Griselda Choque Blanco,698849598`

describe('leer la hoja del formulario', () => {
  const filas = leerHoja(HOJA)

  it('lee cada columna por su título', () => {
    expect(filas[0]).toMatchObject({
      estudiante: 'Luciana Naomi Jiménez Huallpa',
      apodo: 'Luciana Naomi',
      nivel: 'Primaria',
      grado: 2,
      paralelo: 'A',
      tutor: 'Reyna Jhannet Huallpa',
      celular: '62404438',
      errores: [],
    })
  })

  it('el formulario enviado dos veces cuenta una sola', () => {
    const gabriel = filas.filter((f) => f.estudiante === 'Gabriel Flores Calle')
    expect(gabriel).toHaveLength(1)
    expect(gabriel[0].repetidas).toBe(1)
  })

  it('marca el celular que no tiene 8 dígitos', () => {
    const d = filas.find((f) => f.apodo === 'Daynner Silverio')
    expect(d.errores[0]).toMatch(/9 dígitos/)
  })

  it('también lee lo copiado de Google Sheets (tabuladores)', () => {
    const tab = HOJA.split('\n')
      .map((l) => l.replace('"Nombre del padre, madre o tutor"', 'Tutor').replaceAll(',', '\t'))
      .join('\n')
    expect(leerHoja(tab)).toHaveLength(5)
  })
})

describe('familias', () => {
  const familias = agruparFamilias(leerHoja(HOJA))

  it('los hermanos (mismo celular) van en una invitación, con la promo por estudiante', () => {
    const quisbert = familias.find((f) => f.celular === '73048079')
    expect(quisbert.hijos.map((h) => h.apodo)).toEqual(['Alessandra Zafira', 'Zoe Ambar'])
    expect(quisbert.monto).toBe(50) // Bs 30 + Bs 20
    expect(familias.find((f) => f.celular === '62404438').monto).toBe(30)
  })

  it('a la base sólo van las familias sin problemas, con el colegio', () => {
    const lugar = { departamento: 'La Paz', municipio: 'El Alto', unidad_educativa: 'UE X ' }
    const lista = paraImportar(familias, lugar)
    expect(lista).toHaveLength(3)
    expect(lista[0]).toMatchObject({ unidad_educativa: 'UE X', municipio: 'El Alto' })
  })

  it('sin colegio en la hoja, va el del dueño (Juan Herschel, La Paz)', () => {
    expect(paraImportar(familias)[0]).toMatchObject({
      departamento: 'La Paz',
      municipio: 'La Paz',
      unidad_educativa: 'Juan Herschel',
    })
  })

  it('si la hoja trae el colegio, gana el de la hoja', () => {
    const conColegio = leerHoja(
      'Curso,Paralelo,Estudiante,Tutor,Celular,Colegio\n3ro de primaria,A,Ana Paz Mamani,Rosa Mamani,71234567,UE Bolivia',
    )
    expect(paraImportar(agruparFamilias(conColegio))[0].unidad_educativa).toBe('UE Bolivia')
  })
})

describe('piezas', () => {
  it('cursos como los escriben', () => {
    expect(leerCurso('1ro de primaria')).toEqual({ nivel: 'Primaria', grado: 1 })
    expect(leerCurso('Sexto')).toEqual({ nivel: 'Primaria', grado: 6 })
    expect(leerCurso('2do de Secundaria')).toEqual({ nivel: 'Secundaria', grado: 2 })
    expect(leerCurso('Inicial 2')).toEqual({ nivel: 'Inicial', grado: 2 })
    expect(leerCurso('')).toBeNull()
  })

  it('celular de Bolivia, con o sin 591', () => {
    expect(leerCelular('+591 7304-8079')).toEqual({ numero: '73048079', ok: true })
    expect(leerCelular('2241234').ok).toBe(false)
  })

  it('el apodo es el nombre de pila, nunca los apellidos', () => {
    expect(apodoDe('Gabriel flores calle')).toBe('Gabriel')
    expect(apodoDe('HAZEL JADE RUEDAS HUANCA')).toBe('Hazel Jade')
  })

  it('el mensaje lleva el enlace con el código y nombra a cada hijo', () => {
    const m = mensajeInvitacion(
      {
        tutor: 'Judith Aracely',
        codigo: 'K7Q2M9XD',
        hijos: [
          { apodo: 'Alessandra', grado: 4, paralelo: 'B' },
          { apodo: 'Zoe', grado: 2, paralelo: 'A' },
        ],
      },
      'https://pdcfaster.com',
    )
    expect(m).toContain('Hola Judith')
    expect(m).toContain('Alessandra (4.° B) y Zoe (2.° A)')
    expect(m).toContain('https://pdcfaster.com/familia?codigo=K7Q2M9XD')
    expect(m).toContain('K7Q2-M9XD')
    expect(enlaceWhatsApp('73048079', m)).toMatch(/^https:\/\/wa\.me\/59173048079\?text=/)
  })

  it('la invitación no dice que ya pagó (pagan después de probarlo)', () => {
    const m = mensajeInvitacion({
      tutor: 'Reyna',
      codigo: 'K7Q2M9XD',
      hijos: [{ apodo: 'Luciana', grado: 2 }],
    })
    expect(m).not.toMatch(/pag/i)
    expect(m).toContain('Ya tiene todos los juegos abiertos')
  })

  it('el grupo va en un mensaje aparte, con el enlace limpio', () => {
    const inv = { tutor: 'Judith Aracely', hijos: [{ apodo: 'Alessandra' }, { apodo: 'Zoe' }] }
    const m = mensajeGrupo(inv, 'https://chat.whatsapp.com/EH40JoT6jmfKaz4e6NWFdK?s=cl&p=a&iam=2')
    expect(m).toContain('Hola Judith')
    expect(m).toContain('Alessandra y Zoe')
    expect(m.trim().endsWith('https://chat.whatsapp.com/EH40JoT6jmfKaz4e6NWFdK')).toBe(true)
    expect(mensajeGrupo(inv, 'https://ejemplo.com')).toBe('')
  })

  it('faltan: invitación y grupo por separado', () => {
    const lista = [
      { codigo: 'A', enviado: null, canjeado: null },
      { codigo: 'B', enviado: '2026-11-20', canjeado: null, grupo_enviado: '2026-11-22' },
      { codigo: 'C', enviado: null, canjeado: '2026-11-21', en_grupo: true },
    ]
    expect(faltan(lista, 'invitacion').map((i) => i.codigo)).toEqual(['A'])
    expect(faltan(lista, 'grupo').map((i) => i.codigo)).toEqual(['A'])
  })

  it('enlaceGrupoValido limpia el enlace pegado', () => {
    expect(enlaceGrupoValido(' Únete: https://chat.whatsapp.com/Ab-12_c ')).toBe(
      'https://chat.whatsapp.com/Ab-12_c',
    )
    expect(enlaceGrupoValido('http://chat.whatsapp.com/X1')).toBe('https://chat.whatsapp.com/X1')
    expect(enlaceGrupoValido('wa.me/591700')).toBe('')
    expect(enlaceGrupoValido('')).toBe('')
  })
})

describe('orden por fecha en que se agregó', () => {
  it('muestra fecha y hora de Bolivia (UTC-4)', () => {
    expect(fechaHoraBolivia('2026-11-22T21:05:28Z')).toBe('22-11-2026 · 17:05')
    expect(fechaHoraBolivia('2026-11-16T02:30:00Z')).toBe('15-11-2026 · 22:30')
    expect(fechaHoraBolivia(null)).toBe('')
    expect(diaBolivia('2026-11-22T21:05:28Z')).toMatch(/22 de noviembre de 2026/)
  })

  it('ordena de la más reciente a la más antigua, o al revés', () => {
    const l = [
      { tutor: 'B', creado: '2026-11-15T22:40:00Z' },
      { tutor: 'C', creado: '2026-11-22T21:00:00Z' },
      { tutor: 'A', creado: '2026-11-15T22:40:00Z' },
    ]
    expect(ordenarPorFecha(l).map((i) => i.tutor)).toEqual(['C', 'A', 'B'])
    expect(ordenarPorFecha(l, false).map((i) => i.tutor)).toEqual(['A', 'B', 'C'])
  })
})
