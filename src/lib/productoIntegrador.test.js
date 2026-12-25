import { describe, it, expect } from 'vitest'
import { areaAFormato } from './pdcFormato.js'
import { agregarProductoIntegrador, puedeLlevarIntegrador } from './arreglosPDC.js'

const semana = (titulo, produccion = 'Elaboramos un esquema') => ({
  contenido: { titulo },
  secuencia: { practica: { texto: 'Observamos' }, produccion: { texto: produccion } },
})
const area = (nombre, temas) => ({ area: nombre, semanas: temas.map((t) => semana(t)) })

describe('producto que une los temas del PDC', () => {
  it('va en la Producción de la última semana, sin tocar lo que había', () => {
    const a = agregarProductoIntegrador(
      area('Ciencias Sociales', ['La mita colonial', 'El virreinato', 'La Audiencia de Charcas']),
    )
    const p = a.semanas[2].secuencia.produccion.texto
    expect(p).toMatch(/^Elaboramos un esquema\n/)
    expect(p).toContain(
      'Producto integrador: elaboramos un periódico mural que reúne lo trabajado en «La mita colonial», «El virreinato» y «La Audiencia de Charcas».',
    )
    // Las otras semanas quedan como estaban.
    expect(a.semanas[0].secuencia.produccion.texto).toBe('Elaboramos un esquema')
    // Y sale en el documento, dentro de los momentos: no hay apartado nuevo.
    const doc = areaAFormato(a, { nivel: 'Secundaria', grado: '2°' })
    expect(doc.semanas[2].momentos).toContain('Producto integrador')
    expect(Object.keys(doc)).not.toContain('productoIntegrador')
  })

  it('el producto se elige según el área', () => {
    const texto = (nombre) =>
      agregarProductoIntegrador(area(nombre, ['A', 'B'])).semanas[1].secuencia.produccion.texto
    expect(texto('Matemática')).toContain('un problemario')
    expect(texto('Biología-Geografía')).toContain('una feria de ciencias')
    expect(texto('Educación Física y Deportes')).toContain('una demostración')
    expect(texto('Comunicación y Lenguajes')).toContain('una revista')
    expect(texto('Técnica Tecnológica General')).toContain('un prototipo')
  })

  it('no se ofrece con un solo tema, ni dos veces', () => {
    expect(puedeLlevarIntegrador(area('Matemática', ['Porcentaje', 'Porcentaje']))).toBe(false)
    const una = agregarProductoIntegrador(area('Matemática', ['Porcentaje', 'Regla de tres']))
    expect(puedeLlevarIntegrador(una)).toBe(false)
    expect(agregarProductoIntegrador(una)).toBe(una)
  })
})
