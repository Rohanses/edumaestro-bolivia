import { describe, it, expect } from 'vitest'
import { areaAFormato } from './pdcFormato.js'
import {
  adaptarSinInternet,
  necesitaInternet,
  recursoSinInternet,
  recursosEnLinea,
} from './arreglosPDC.js'

const video = { id: 'v', titulo: 'Video sobre el ciclo del agua', tipo: 'video', url: 'https://x' }
const web = { id: 'w', titulo: 'Página web del SENAMHI', tipo: 'digital' }
const lamina = { id: 'l', titulo: 'Lámina del cuerpo humano', tipo: 'material' }
const libro = { id: 't', titulo: 'Texto de aprendizaje', tipo: 'texto', url: 'https://minedu' }

const area = () => ({
  area: 'Ciencias Naturales',
  semanas: [
    {
      contenido: { titulo: 'El ciclo del agua' },
      secuencia: {
        practica: { texto: 'Observamos un video sobre la lluvia', recursos: [video, lamina] },
        teoria: { texto: 'Estudiamos el ciclo del agua', recursos: [web] },
        produccion: { texto: 'Elaboramos una maqueta', recursos: [] },
        valoracion: { texto: 'Reflexionamos: ¿Qué aprendí?', recursos: [] },
      },
    },
    {
      contenido: { titulo: 'Los estados del agua' },
      secuencia: {
        practica: { texto: 'Vemos videos o fotos del granizo', recursos: [video] },
        teoria: { texto: 'Estudiamos los estados', recursos: [libro] },
      },
    },
  ],
})

describe('aula sin internet', () => {
  it('reconoce lo que necesita conexión y no los textos del Ministerio', () => {
    expect(necesitaInternet(video)).toBe(true)
    expect(necesitaInternet(web)).toBe(true)
    expect(necesitaInternet(lamina)).toBe(false)
    expect(necesitaInternet(libro)).toBe(false)
  })

  it('cuenta cada recurso una vez aunque se repita entre semanas', () => {
    expect(recursosEnLinea(area())).toBe(2)
  })

  it('el video se vuelve láminas sobre lo mismo', () => {
    expect(recursoSinInternet(video).titulo).toBe('Láminas o fotos impresas: el ciclo del agua')
    expect(recursoSinInternet(video).url).toBeUndefined()
    expect(recursoSinInternet(web).titulo).toBe('Fichas impresas con información del SENAMHI')
  })

  it('después de adaptar, el PDC ya no pide internet y la actividad sigue', () => {
    const a = adaptarSinInternet(area())
    expect(recursosEnLinea(a)).toBe(0)
    const doc = areaAFormato(a, { nivel: 'Primaria', grado: '5°' })
    expect(doc.semanas[0].recursos).toContain('Lámina del cuerpo humano')
    expect(doc.semanas[0].recursos).not.toMatch(/video|página web/i)
    expect(doc.semanas[0].momentos).toContain('Observamos láminas sobre la lluvia')
    expect(doc.semanas[1].momentos).toContain('Vemos fotos impresas del granizo')
    // El texto del Ministerio queda como estaba.
    expect(a.semanas[1].secuencia.teoria.recursos).toEqual([libro])
  })

  it('adaptar dos veces no cambia nada más', () => {
    const una = adaptarSinInternet(area())
    expect(adaptarSinInternet(una)).toEqual(una)
  })
})
