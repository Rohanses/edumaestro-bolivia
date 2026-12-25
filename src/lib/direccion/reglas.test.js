import { describe, expect, it } from 'vitest'
import {
  CATEGORIAS_SUGERIDAS,
  asistenciaDelDia,
  diasDeLicencia,
  licenciasQueSeCruzan,
  resumenConducta,
  enBolivia,
  esRepetida,
  estadoDeEntrada,
  nombreCurso,
  nuevoToken,
  panelDelDia,
  paraRevisar,
  parsearLista,
  textoQRDireccion,
  tokenDeQR,
} from './reglas.js'

// Datos inventados: el módulo maneja datos de menores y aquí no va ninguno real.
const ana = { id: 'e1', nombres: 'Ana', apellidos: 'Prueba Uno', curso_id: 'c1' }
const beto = { id: 'e2', nombres: 'Beto', apellidos: 'Prueba Dos', curso_id: 'c1' }
const turno = { hora_entrada: '07:45:00', tolerancia_min: 5 }
// 07:48 en Bolivia = 11:48 UTC.
const a = (hhmm, dia = '2027-03-01') =>
  `${dia}T${String(Number(hhmm.slice(0, 2)) + 4).padStart(2, '0')}:${hhmm.slice(3)}:00Z`

describe('el QR del carnet', () => {
  it('lleva sólo un código al azar, y se reconoce el del módulo', () => {
    const t = nuevoToken()
    expect(t).toMatch(/^[A-Za-z0-9]{20}$/)
    expect(nuevoToken()).not.toBe(t)
    expect(tokenDeQR(textoQRDireccion(t))).toBe(t)
  })
  it('no confunde otros QR (el de la credencial del Cuaderno, un enlace)', () => {
    expect(tokenDeQR('https://pdcfaster.com')).toBeNull()
    expect(tokenDeQR('PDC:123')).toBeNull()
    expect(tokenDeQR('EDUD1:abc')).toBeNull()
  })
})

describe('la hora es la de Bolivia aunque el celular esté en otra zona', () => {
  it('11:48 UTC son las 07:48 del mismo día', () => {
    expect(enBolivia('2027-03-01T11:48:00Z')).toEqual({ fecha: '2027-03-01', minutos: 7 * 60 + 48 })
  })
  it('las 01:00 UTC todavía son el día anterior', () => {
    expect(enBolivia('2027-03-02T01:00:00Z').fecha).toBe('2027-03-01')
  })
})

describe('presente o atraso', () => {
  it('dentro de la tolerancia es presente', () => {
    expect(estadoDeEntrada(a('07:50'), turno)).toEqual({ estado: 'presente', minutos: 0 })
  })
  it('el atraso se cuenta desde la hora de entrada, no desde la tolerancia', () => {
    expect(estadoDeEntrada(a('07:57'), turno)).toEqual({ estado: 'atraso', minutos: 12 })
  })
  it('sin turno configurado nunca inventa un atraso', () => {
    expect(estadoDeEntrada(a('09:00'), undefined).estado).toBe('presente')
  })
})

describe('la doble pasada', () => {
  const marcas = [{ estudiante_id: 'e1', tipo: 'entrada', hora_celular: a('07:40') }]
  it('una segunda pasada en menos de 2 minutos se ignora', () => {
    expect(esRepetida(marcas, 'e1', a('07:41'))).toBe(true)
  })
  it('a los 2 minutos ya cuenta, y otro estudiante nunca es repetido', () => {
    expect(esRepetida(marcas, 'e1', a('07:42'))).toBe(false)
    expect(esRepetida(marcas, 'e2', a('07:40'))).toBe(false)
  })
  it('un reloj de celular corrido más de 10 minutos queda para revisar', () => {
    expect(paraRevisar({ hora_celular: a('07:40'), hora_llegada: a('07:52') })).toBe(true)
    expect(paraRevisar({ hora_celular: a('07:40'), hora_llegada: a('07:45') })).toBe(false)
  })
})

describe('la asistencia del día se calcula de las marcas', () => {
  const base = { estudiantes: [ana, beto], turnoDe: () => turno, fecha: '2027-03-01' }
  it('sin marca es falta; vale la PRIMERA entrada', () => {
    const filas = asistenciaDelDia({
      ...base,
      marcas: [
        { estudiante_id: 'e1', tipo: 'entrada', hora_celular: a('08:10'), metodo: 'qr' },
        { estudiante_id: 'e1', tipo: 'entrada', hora_celular: a('07:40'), metodo: 'qr' },
      ],
    })
    expect(filas.map((f) => f.estado)).toEqual(['presente', 'falta'])
  })
  it('una marca de otro día no cuenta', () => {
    const filas = asistenciaDelDia({
      ...base,
      marcas: [{ estudiante_id: 'e2', hora_celular: a('07:40', '2027-03-02') }],
    })
    expect(filas[1].estado).toBe('falta')
  })
  it('la corrección de secretaría gana sobre la marca, sin borrarla', () => {
    const marcas = [{ estudiante_id: 'e1', hora_celular: a('08:30') }]
    const filas = asistenciaDelDia({
      ...base,
      marcas,
      correcciones: [
        { estudiante_id: 'e1', fecha: '2027-03-01', estado: 'licencia', motivo: 'Cita médica' },
      ],
    })
    expect(filas[0]).toMatchObject({ estado: 'licencia', corregida: true })
    expect(marcas).toHaveLength(1)
  })
  it('el panel cuenta por curso y lista a quien falta', () => {
    const filas = asistenciaDelDia({
      ...base,
      marcas: [{ estudiante_id: 'e1', hora_celular: a('07:58') }],
    })
    const p = panelDelDia(filas, () => '3.° A de Primaria')
    expect(p.cursos[0]).toMatchObject({ atraso: 1, falta: 1, total: 2 })
    expect(p.ausentes.map((x) => x.estudiante.id)).toEqual(['e2'])
  })
})

describe('el curso siempre con su nivel (regla del dueño)', () => {
  it('«3.° A de Primaria», nunca «3A»', () => {
    expect(nombreCurso({ grado: 3, paralelo: 'A', nivel: 'Primaria' })).toBe('3.° A de Primaria')
  })
})

describe('la lista pegada desde Excel', () => {
  it('acepta punto y coma, coma y tabulador, y quita el N.°', () => {
    const { filas, dudosas } = parsearLista(
      '1. Prueba Uno; Ana; 80000001\nPrueba Dos, Beto\nPrueba\tCarla',
    )
    expect(dudosas).toEqual([])
    expect(filas).toEqual([
      { apellidos: 'Prueba Uno', nombres: 'Ana', rude: '80000001' },
      { apellidos: 'Prueba Dos', nombres: 'Beto', rude: null },
      { apellidos: 'Prueba', nombres: 'Carla', rude: null },
    ])
  })
  it('lo que no entiende lo devuelve para revisar, no lo inventa', () => {
    const { filas, dudosas } = parsearLista('SoloUnaPalabra\nPrueba; Ana; x; y')
    expect(filas).toEqual([])
    expect(dudosas).toHaveLength(2)
  })
})

describe('licencias', () => {
  const base = { estudiantes: [ana, beto], turnoDe: () => turno, fecha: '2027-03-01' }
  const lic = (estado) => [
    { estudiante_id: 'e2', desde: '2027-03-01', hasta: '2027-03-03', estado },
  ]
  it('una licencia aprobada convierte la falta en licencia', () => {
    expect(asistenciaDelDia({ ...base, licencias: lic('aprobada') })[1].estado).toBe('licencia')
  })
  it('una pendiente o rechazada no justifica nada', () => {
    expect(asistenciaDelDia({ ...base, licencias: lic('pendiente') })[1].estado).toBe('falta')
    expect(asistenciaDelDia({ ...base, licencias: lic('rechazada') })[1].estado).toBe('falta')
  })
  it('si igual vino, vale la marca', () => {
    const filas = asistenciaDelDia({
      ...base,
      licencias: lic('aprobada'),
      marcas: [{ estudiante_id: 'e2', hora_celular: a('07:40') }],
    })
    expect(filas[1].estado).toBe('presente')
  })
  it('avisa si se cruza con otra licencia y cuenta los días', () => {
    expect(licenciasQueSeCruzan(lic('pendiente'), 'e2', '2027-03-03', '2027-03-05')).toHaveLength(1)
    expect(licenciasQueSeCruzan(lic('rechazada'), 'e2', '2027-03-03', '2027-03-05')).toHaveLength(0)
    expect(diasDeLicencia(lic('aprobada')[0])).toBe(3)
  })
})

describe('conducta', () => {
  it('las categorías sugeridas empiezan por los méritos', () => {
    expect(CATEGORIAS_SUGERIDAS[0].tipo).toBe('merito')
    expect(CATEGORIAS_SUGERIDAS.every((c) => (c.tipo === 'merito') === (c.gravedad === null))).toBe(
      true,
    )
  })
  it('resume méritos, incidentes y casos abiertos', () => {
    const cats = [
      { id: 'm', tipo: 'merito' },
      { id: 'i', tipo: 'incidente' },
    ]
    const r = resumenConducta(
      [
        { categoria_id: 'm', estado: 'cerrado' },
        { categoria_id: 'i', estado: 'abierto' },
        { categoria_id: 'i', estado: 'seguimiento' },
      ],
      cats,
    )
    expect(r).toEqual({ meritos: 1, incidentes: 2, abiertos: 2 })
  })
})
