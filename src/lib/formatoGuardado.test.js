import { describe, it, expect } from 'vitest'
import { formatoParaGuardar, formatoGuardadoAlDocumento } from './formatoGuardado.js'
import { formatosDeNivel, formatoPorDefecto } from '../constants/formatosPDC.js'

describe('el formato elegido sobrevive al historial', () => {
  it('no ocupa la columna cuando es el de siempre', () => {
    expect(formatoParaGuardar({ formato: 'periodos' })).toBeNull()
    expect(formatoParaGuardar({})).toBeNull()
  })

  it('recuerda el globalizado con su parrilla, que no se puede recalcular', () => {
    const guardado = formatoParaGuardar({
      esGlobalizado: true,
      campos: 'Comunicación / Vida',
      objetivoPeriodo: 'Objetivo del periodo',
      objetivoHolistico: 'Holístico de nivel',
      semanasGlobalizado: [{ contenido: 'Semana 1' }],
      camposGlobalizado: 'Comunicación\nVida',
    })
    expect(guardado.id).toBe('globalizado')
    expect(guardado.semanasGlobalizado).toHaveLength(1)
    expect(guardado.camposGlobalizado).toBe('Comunicación\nVida')

    // Y vuelve con el nombre que lee el generador del .docx.
    const alDocumento = formatoGuardadoAlDocumento(guardado)
    expect(alDocumento.formato).toBe('globalizado')
    expect(alDocumento.esGlobalizado).toBe(true)
    expect(alDocumento.objetivoPeriodo).toBe('Objetivo del periodo')
  })

  it('recuerda el de perfiles, que se dibuja distinto', () => {
    const guardado = formatoParaGuardar({ formato: 'perfiles', objetivoHolistico: 'H' })
    expect(formatoGuardadoAlDocumento(guardado).formato).toBe('perfiles')
  })

  it('CEA: recuerda las cabeceras de la planificación por módulos al bajar del historial', () => {
    const d = {
      nivel: 'CEA',
      formato: 'modular',
      temaGenerador: 'Seguridad alimentaria',
      objetivoPOA: 'Fortalecer la producción',
      actividadesPSP: 'Feria productiva',
      productoModulo: 'Recetario',
      tiempoModulo: 'FEBRERO',
      semestreTexto: 'PRIMER SEMESTRE',
      moduloTexto: 'MÓDULO I',
      objetivoHolisticoAnual: '',
    }
    const vuelta = formatoGuardadoAlDocumento(formatoParaGuardar(d))
    expect(vuelta).toMatchObject({
      formato: 'modular',
      temaGenerador: 'Seguridad alimentaria',
      objetivoPOA: 'Fortalecer la producción',
      actividadesPSP: 'Feria productiva',
      productoModulo: 'Recetario',
      tiempoModulo: 'FEBRERO',
      semestreTexto: 'PRIMER SEMESTRE',
      moduloTexto: 'MÓDULO I',
    })
    expect(vuelta).not.toHaveProperty('objetivoHolisticoAnual')
  })

  it('en Regular no guarda las cabeceras de CEA aunque vengan derivadas', () => {
    expect(
      formatoParaGuardar({ nivel: 'Primaria', productoModulo: 'x', tiempoModulo: 'MAYO' }),
    ).toBeNull()
  })

  it('una fila vieja, sin formato guardado, no aporta nada', () => {
    expect(formatoGuardadoAlDocumento(null)).toEqual({})
    expect(formatoGuardadoAlDocumento(undefined)).toEqual({})
  })
})

describe('Inicial entrega SIEMPRE el documento globalizado', () => {
  // La tabla oficial de Inicial es la globalizada de 5 columnas: no es una
  // preferencia del maestro, así que el nivel no ofrece ninguna otra y el
  // selector de formato ni siquiera aparece.
  it('no ofrece más formato que el globalizado', () => {
    expect(formatosDeNivel('Inicial').map((f) => f.id)).toEqual(['globalizado'])
    expect(formatoPorDefecto('Inicial')).toBe('globalizado')
  })

  it('los demás niveles sí eligen', () => {
    expect(formatosDeNivel('Primaria').length).toBeGreaterThan(1)
  })
})

describe('cada cuánto se toma prueba', () => {
  it('se guarda aunque el formato sea el de siempre, y sólo si es válida', () => {
    expect(formatoParaGuardar({ pruebas: 'semana' })).toMatchObject({ pruebas: 'semana' })
    expect(formatoParaGuardar({ pruebas: 'cada rato' })).toBeNull()
  })
})
