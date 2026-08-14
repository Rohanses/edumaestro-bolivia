import { describe, it, expect } from 'vitest'
// Se importa del módulo PURO (no de tutorialesQueries.js): ese carga el cliente
// de Supabase, que revienta en el Node 20 del CI por falta de WebSocket nativo.
import { extraerYoutubeId, urlEmbed, etiquetaSeccion } from './youtube.js'

describe('extraerYoutubeId', () => {
  const ID = 'dQw4w9WgXcQ'

  it('acepta el id pelado', () => {
    expect(extraerYoutubeId(ID)).toBe(ID)
  })

  it('acepta las formas comunes de enlace', () => {
    const enlaces = [
      `https://www.youtube.com/watch?v=${ID}`,
      `https://www.youtube.com/watch?v=${ID}&t=30s`,
      `https://youtu.be/${ID}`,
      `https://youtu.be/${ID}?si=abc123`,
      `https://www.youtube.com/embed/${ID}`,
      `https://www.youtube.com/shorts/${ID}`,
      `https://www.youtube.com/live/${ID}`,
      `  https://m.youtube.com/watch?v=${ID}  `,
    ]
    for (const url of enlaces) expect(extraerYoutubeId(url)).toBe(ID)
  })

  it('devuelve vacío si no reconoce el enlace', () => {
    expect(extraerYoutubeId('')).toBe('')
    expect(extraerYoutubeId(null)).toBe('')
    expect(extraerYoutubeId('https://vimeo.com/12345')).toBe('')
    expect(extraerYoutubeId('no es un enlace')).toBe('')
  })
})

describe('urlEmbed', () => {
  it('usa el dominio sin cookies de seguimiento', () => {
    expect(urlEmbed('abc')).toBe('https://www.youtube-nocookie.com/embed/abc')
  })
})

describe('etiquetaSeccion', () => {
  it('traduce las secciones conocidas y cae al id crudo', () => {
    expect(etiquetaSeccion('pdc')).toBe('Crear un PDC')
    expect(etiquetaSeccion('inventada')).toBe('inventada')
  })
})
