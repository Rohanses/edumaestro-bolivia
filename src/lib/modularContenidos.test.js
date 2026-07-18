import { describe, expect, it } from 'vitest'
import {
  aInfinitivo,
  primeraOracion,
  triadaSemanal,
  variarActitudinal,
} from './modularContenidos.js'

describe('variarActitudinal', () => {
  it('sin rotación deja la frase intacta', () => {
    expect(variarActitudinal('Valorar la música como medio de expresión', 0)).toBe(
      'Valorar la música como medio de expresión',
    )
  })

  it('rota los sinónimos de Valorar semana a semana', () => {
    expect(variarActitudinal('Valorar la música andina', 1)).toBe('Apreciar la música andina')
    expect(variarActitudinal('Valorar la música andina', 2)).toBe(
      'Reconocer el valor de la música andina',
    )
    expect(variarActitudinal('Valorar la música andina', 3)).toBe(
      'Demostrar interés por la música andina',
    )
  })

  it('con coordinación «y» solo usa sinónimos de una palabra', () => {
    expect(variarActitudinal('Valorar y cuidar los materiales escolares', 1)).toBe(
      'Apreciar y cuidar los materiales escolares',
    )
    // rotación 2 con solo 2 compatibles → vuelve a Valorar (intacta)
    expect(variarActitudinal('Valorar y cuidar los materiales escolares', 2)).toBe(
      'Valorar y cuidar los materiales escolares',
    )
  })

  it('con complemento personal «a» evita los sinónimos compuestos', () => {
    expect(variarActitudinal('Valorar a su familia y describirla con respeto', 3)).toBe(
      'Apreciar a su familia y describirla con respeto',
    )
  })

  it('no toca verbos fuera del diccionario de sinónimos', () => {
    expect(variarActitudinal('Asumir con responsabilidad la lectura', 2)).toBe(
      'Asumir con responsabilidad la lectura',
    )
  })
})

describe('aInfinitivo', () => {
  it('convierte verbos del diccionario pedagógico', () => {
    expect(aInfinitivo('Valora la música como medio de expresión')).toBe(
      'Valorar la música como medio de expresión',
    )
    expect(aInfinitivo('Reconoce los elementos del sonido')).toBe(
      'Reconocer los elementos del sonido',
    )
    expect(aInfinitivo('Ejecuta patrones rítmicos sencillos')).toBe(
      'Ejecutar patrones rítmicos sencillos',
    )
  })

  it('maneja irregulares del diccionario (asume, resuelve, promueve)', () => {
    expect(aInfinitivo('Asume con responsabilidad la lectura')).toBe(
      'Asumir con responsabilidad la lectura',
    )
    expect(aInfinitivo('Resuelve problemas del contexto')).toBe(
      'Resolver problemas del contexto',
    )
    expect(aInfinitivo('Promueve el trabajo comunitario')).toBe(
      'Promover el trabajo comunitario',
    )
  })

  it('convierte también el verbo coordinado si es seguro', () => {
    expect(aInfinitivo('Clasifica y produce textos según su propósito')).toBe(
      'Clasificar y producir textos según su propósito',
    )
  })

  it('usa la heurística regular para verbos fuera del diccionario', () => {
    expect(aInfinitivo('Dibuja el plano de la comunidad')).toBe(
      'Dibujar el plano de la comunidad',
    )
  })

  it('devuelve la frase intacta si no puede convertir con seguridad', () => {
    expect(aInfinitivo('¿Qué aprendí hoy?')).toBe('¿Qué aprendí hoy?')
    expect(aInfinitivo('')).toBe('')
  })
})

describe('triadaSemanal', () => {
  const secuencia = {
    criterios: [
      { dimension: 'SER', texto: 'Valora el aporte de la química a la comunidad' },
      { dimension: 'SABER', texto: 'Diferencia los hidrocarburos por su enlace' },
      { dimension: 'HACER', texto: 'Elabora modelos moleculares con material local' },
    ],
  }

  it('arma la tríada Ser/Saber/Hacer en infinitivo (estilo modular)', () => {
    expect(triadaSemanal(secuencia, 'Los alcanos')).toBe(
      'Valorar el aporte de la química a la comunidad\n' +
        'Diferenciar los hidrocarburos por su enlace\n' +
        'Elaborar modelos moleculares con material local',
    )
  })

  it('cae al título del tema si la secuencia no trae criterios', () => {
    expect(triadaSemanal(null, 'Los alcanos')).toBe('Los alcanos')
    expect(triadaSemanal({ criterios: [] }, 'Los alcanos')).toBe('Los alcanos')
  })
})

describe('primeraOracion', () => {
  it('recorta a la primera oración y quita la etiqueta del momento', () => {
    expect(
      primeraOracion(
        'Partimos de pesar vinagre y bicarbonato antes y después de mezclarlos en una botella cerrada. Luego registramos los resultados en una tabla. (Práctica)',
      ),
    ).toBe(
      'Partimos de pesar vinagre y bicarbonato antes y después de mezclarlos en una botella cerrada.',
    )
  })
})
