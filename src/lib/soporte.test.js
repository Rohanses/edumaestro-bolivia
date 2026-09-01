import { describe, it, expect } from 'vitest'
import { resumenContexto, contextoDeReporte } from './contextoReporte.js'
import { hrefWhatsAppSoporte } from './soporteWhatsApp.js'

/**
 * El centro de ayuda existe porque el buzón anterior recibió UN mensaje en toda
 * la vida del producto, con 626 usuarios: vivía en el pie de página y no tenía
 * vuelta. Estos tests fijan las dos reglas que hacen que sirva — que el reporte
 * llegue con contexto, y que se pueda responder por WhatsApp a un número
 * boliviano.
 */

describe('hrefWhatsAppSoporte', () => {
  // Bolivia son 8 dígitos y wa.me exige el código de país: sin el 591 el enlace
  // abre WhatsApp con un número inexistente y el maestro nunca recibe nada.
  it('antepone el 591 a un número local de ocho dígitos', () => {
    const href = hrefWhatsAppSoporte({ telefono: '71234567', mensaje: 'hola' })
    expect(href).toContain('wa.me/59171234567')
  })

  it('no lo duplica si el número ya trae el código de país', () => {
    const href = hrefWhatsAppSoporte({ telefono: '+591 71234567', mensaje: 'hola' })
    expect(href).toContain('wa.me/59171234567')
    expect(href).not.toContain('591591')
  })

  it('cae al teléfono del perfil cuando el reporte no trae uno', () => {
    const href = hrefWhatsAppSoporte({ usuario: { telefono: '76543210' }, mensaje: 'x' })
    expect(href).toContain('wa.me/59176543210')
  })

  it('sin teléfono no hay enlace, y el panel no lo muestra', () => {
    expect(hrefWhatsAppSoporte({ mensaje: 'x' })).toBe('')
    expect(hrefWhatsAppSoporte({ telefono: '123', mensaje: 'x' })).toBe('')
  })

  it('cita el mensaje del maestro para que sepa de qué le hablan', () => {
    const href = hrefWhatsAppSoporte({ telefono: '71234567', mensaje: 'No baja el Word' })
    expect(decodeURIComponent(href)).toContain('No baja el Word')
  })
})

describe('resumenContexto', () => {
  // Es lo que el admin lee de un vistazo; sin esto cada reporte cuesta tres
  // idas y vueltas preguntando dónde estaba y con qué nivel.
  it('junta la acción, el contexto curricular y el navegador', () => {
    const texto = resumenContexto({
      accion: 'descargar el PDC',
      nivel: 'CEA',
      area: 'Parvularia',
      grado: 'Técnico Básico',
      trimestre: 1,
      navegador: 'Chrome · Android · móvil',
      ruta: '/nuevo-pdc',
    })
    expect(texto).toContain('Al descargar el PDC')
    expect(texto).toContain('CEA · Parvularia · Técnico Básico')
    expect(texto).toContain('T1')
    expect(texto).toContain('Chrome · Android · móvil')
  })

  it('omite lo que no se sabe, en vez de dejar huecos', () => {
    expect(resumenContexto({ nivel: 'Primaria' })).toBe('Primaria')
    expect(resumenContexto(null)).toBe('')
  })
})

describe('contextoDeReporte', () => {
  it('conserva lo que aporta la pantalla y descarta lo vacío', () => {
    const ctx = contextoDeReporte({ nivel: 'CEA', area: '', grado: undefined, accion: 'guardar' })
    expect(ctx.nivel).toBe('CEA')
    expect(ctx.accion).toBe('guardar')
    expect('area' in ctx).toBe(false)
    expect('grado' in ctx).toBe(false)
  })

  // No se guarda nada del plan del maestro ni de terceros: sólo dónde estaba y
  // con qué. Si esto cambia, cambia lo que se promete en la propia pantalla.
  it('no arrastra campos que no se le pasaron', () => {
    const ctx = contextoDeReporte()
    expect(Object.keys(ctx).sort()).toEqual(['navegador', 'pantalla', 'ruta', 'version'])
  })
})
