import { describe, expect, it } from 'vitest'
import { elegirHermano, necesarias } from './temaHermano.js'

// Temas redactados (con secuencia) de Biología-Geografía 4° de Secundaria, tal
// como están en el catálogo (06-10-2026).
const REDACTADOS = [
  {
    id: 'pisos',
    trimestre: 3,
    titulo: 'Los pisos ecológicos de Bolivia',
    descripcion: 'Estudia los pisos ecológicos de Bolivia según altitud, clima y biodiversidad.',
  },
  {
    id: 'areas',
    trimestre: 3,
    titulo: 'Las áreas protegidas de Bolivia',
    descripcion:
      'Presenta las categorías de áreas protegidas de Bolivia y su función en la conservación.',
  },
  {
    id: 'muscular',
    trimestre: 1,
    titulo: 'El sistema muscular y la fisiología del movimiento',
    descripcion: 'Estudia los tipos de músculos y el mecanismo de la contracción muscular.',
  },
  {
    id: 'articular',
    trimestre: 1,
    titulo: 'El sistema articular y los movimientos del cuerpo',
    descripcion:
      'Analiza las articulaciones, sus tipos y los movimientos que permiten al cuerpo humano.',
  },
  {
    id: 'endemicas',
    trimestre: 3,
    titulo: 'Enfermedades endémicas de Bolivia y su prevención',
    descripcion: 'Analiza las enfermedades endémicas de las regiones bolivianas y sus vectores.',
  },
  {
    id: 'celula',
    trimestre: 1,
    titulo: 'La división celular: mitosis y meiosis',
    descripcion: 'Las células se dividen. La mitosis y la meiosis.',
  },
  {
    id: 'poblacion',
    trimestre: 2,
    titulo: 'La población de Bolivia',
    descripcion:
      'Distribución y crecimiento. La división política: departamentos, provincias, municipios.',
  },
]

const oficial = (titulo, trimestre = 1, descripcion = titulo) => ({
  id: `of-${titulo}`,
  titulo,
  descripcion,
  trimestre,
})

describe('el tema hermano de un enunciado oficial sin secuencia', () => {
  it('encuentra el redactado que trata lo mismo', () => {
    expect(elegirHermano(oficial('Pisos ecológicos de Bolivia', 3), REDACTADOS)?.id).toBe('pisos')
    expect(elegirHermano(oficial('Áreas protegidas', 3), REDACTADOS)?.id).toBe('areas')
    expect(elegirHermano(oficial('Fisiología muscular'), REDACTADOS)?.id).toBe('muscular')
  })

  it('«Tipos de…» es del tema, no de la palabra «tipos»', () => {
    expect(elegirHermano(oficial('Tipos de articulaciones'), REDACTADOS)?.id).toBe('articular')
  })

  it('un enunciado largo, en forma de lista, también encuentra el suyo', () => {
    const t = oficial(
      'Enfermedades endémicas de las regiones malaria, dengue, leishmaniasis, chagas, zika, y otros',
      3,
    )
    expect(elegirHermano(t, REDACTADOS)?.id).toBe('endemicas')
  })

  it('una sola palabra en común no basta: «División de la Química» no es la división celular', () => {
    // El caso real: salía con la práctica de la mitosis y la teoría de la
    // división política de Bolivia.
    expect(elegirHermano(oficial('División de la Química'), REDACTADOS)).toBeNull()
  })

  it('lo común tiene que estar en el TÍTULO del hermano, no sólo en su descripción', () => {
    // Caso real de la medición del 06-10-2026: «Ecosistemas» caía en «El reino
    // animal», cuya descripción menciona los ecosistemas.
    const animal = {
      id: 'animal',
      trimestre: 1,
      titulo: 'El reino animal: invertebrados y vertebrados',
      descripcion: 'Los animales y su papel en los ecosistemas.',
    }
    expect(elegirHermano(oficial('Ecosistemas'), [animal])).toBeNull()
  })

  it('si nada trata lo mismo, no hay hermano (y sale el neutro)', () => {
    expect(elegirHermano(oficial('Respuesta humoral', 2), REDACTADOS)).toBeNull()
    expect(elegirHermano(oficial('Artrología'), REDACTADOS)).toBeNull()
  })

  it('no repite un hermano ya usado en el PDC', () => {
    const usados = new Set(['pisos'])
    expect(
      elegirHermano(oficial('Pisos ecológicos de Bolivia', 3), REDACTADOS, { usados }),
    ).toBeNull()
  })

  it('cuántas palabras del título hacen falta', () => {
    expect([1, 2, 3, 4, 5, 9].map(necesarias)).toEqual([1, 2, 2, 3, 3, 3])
  })
})
