import { describe, expect, it } from 'vitest'
import {
  esRechazoDefinitivo,
  esperaDe,
  ninosDeHoy,
  permisoDeUnDia,
  textoQRRecojo,
  tokenRecojoDeQR,
  ultimos4,
  vigenteHoy,
} from './recojo.js'
import { textoQRDireccion } from './reglas.js'

describe('el QR del adulto', () => {
  it('se reconoce, y el carnet de un estudiante NO pasa por adulto', () => {
    expect(tokenRecojoDeQR(textoQRRecojo('AbCdEfGhJkMnPqRs'))).toBe('AbCdEfGhJkMnPqRs')
    expect(tokenRecojoDeQR(textoQRDireccion('AbCdEfGhJkMnPqRs'))).toBeNull()
  })
})

describe('del CI sólo los últimos 4', () => {
  it('toma los 4 últimos dígitos aunque escriban el número entero con extensión', () => {
    expect(ultimos4('4567890 LP')).toBe('7890')
    expect(ultimos4('12')).toBeNull()
  })
})

describe('autorizaciones por fecha', () => {
  const ninos = [
    { estudiante_id: 'e1', desde: null, hasta: null },
    { estudiante_id: 'e2', desde: '2027-03-01', hasta: '2027-03-01' },
  ]
  it('sin fechas vale siempre; un permiso de un día sólo ese día', () => {
    expect(ninosDeHoy({ ninos }, '2027-03-01').map((n) => n.estudiante_id)).toEqual(['e1', 'e2'])
    expect(ninosDeHoy({ ninos }, '2027-03-02').map((n) => n.estudiante_id)).toEqual(['e1'])
    expect(vigenteHoy({ desde: '2027-03-02' }, '2027-03-01')).toBe(false)
  })
  it('el permiso de un día empieza y termina el mismo día', () => {
    expect(permisoDeUnDia('2027-03-01')).toEqual({
      valido_desde: '2027-03-01',
      valido_hasta: '2027-03-01',
    })
  })
})

describe('esperando aprobación', () => {
  it('a los 15 minutos sin respuesta toca llamar a la familia', () => {
    const s = { creada_en: '2027-03-01T16:00:00Z', respuesta: 'pendiente' }
    expect(esperaDe(s, new Date('2027-03-01T16:10:00Z'))).toEqual({ minutos: 10, llamar: false })
    expect(esperaDe(s, new Date('2027-03-01T16:15:00Z')).llamar).toBe(true)
    expect(esperaDe({ ...s, respuesta: 'aprobada' }, new Date('2027-03-01T17:00:00Z')).llamar).toBe(
      false,
    )
  })
  it('un «no autorizado» de la base no se reintenta para siempre', () => {
    expect(
      esRechazoDefinitivo('No autorizado: este adulto no puede llevar a este estudiante hoy'),
    ).toBe(true)
    expect(esRechazoDefinitivo('Failed to fetch')).toBe(false)
  })
})
