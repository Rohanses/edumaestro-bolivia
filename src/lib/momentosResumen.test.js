import { describe, it, expect } from 'vitest'
import {
  MAX_ACCION,
  MIN_ACCION,
  accionCentral,
  condensarMomentos,
  esFormatoPorSemanas,
  topeAccion,
} from './momentosResumen.js'

/**
 * Texto tal como lo dejaron los PDC multigrado guardados antes del resumen: un
 * bloque por área, dentro un bloque por semana, y los cuatro momentos íntegros
 * del catálogo, cada uno cerrado con su nombre entre paréntesis.
 */
const VIEJO = `COMUNICACIÓN Y LENGUAJES
Semana 1
Antes de leer: la maestra muestra la portada de un texto breve con imágenes del entorno comunitario y pregunta qué creen que va a tratar, qué ven en el dibujo y si han vivido algo parecido. Anotamos las predicciones en la pizarra y luego leemos el texto en voz alta todos juntos. (Práctica)

Aprendemos las tres estrategias de comprensión lectora: ANTES de leer activamos lo que ya sabemos y predecimos, DURANTE subrayamos las ideas importantes y preguntamos lo que no entendemos, y DESPUÉS resumimos con nuestras palabras. (Teoría)

Elaboramos en parejas una ficha de lectura con las tres estrategias, la ilustramos con dibujos del cuento y la pegamos en el cuaderno para usarla durante toda la gestión escolar. (Producción)

¿Qué aprendí sobre la lectura? ¿Cómo lo aprendí? ¿Para qué me sirve leer mejor? ¿Qué dificultades tuve? Valoramos la lectura como herramienta para conocer la historia de nuestra comunidad. (Valoración)

Semana 2
Leemos en voz alta un texto narrativo corto del pueblo, subrayamos las palabras nuevas que aparecen y las buscamos entre todos en el diccionario del aula para entender qué significan. (Práctica)

Nombramos las partes del texto narrativo: el inicio donde se presentan los personajes, el nudo donde aparece el problema y el desenlace donde se resuelve, con el cuento que acabamos de leer. (Teoría)

Escribimos entre todos un final distinto para el cuento, lo pasamos en limpio con letra clara y lo compartimos leyéndolo frente al curso en la ronda de cierre. (Producción)

¿Qué me gustó del cuento? ¿Qué parte cambiaría y por qué? ¿Para qué me sirve escribir? Valoramos la creación literaria propia y la de nuestros compañeros. (Valoración)

MATEMÁTICA
Semana 1
Contamos con material concreto los objetos que hay en el aula, los agrupamos de diez en diez sobre la mesa y registramos cuántos grupos y cuántos sueltos nos quedaron. (Práctica)

Conocemos el valor posicional de las decenas y las unidades usando el ábaco y las tarjetas de números, y comparamos qué cambia cuando una cifra se mueve de lugar. (Teoría)

Armamos un cartel de valor posicional con material reciclado del entorno y lo usamos para representar los números que nos dicta la maestra. (Producción)

¿Qué aprendí de los números? ¿Para qué me sirve contar en el mercado y en la casa? Valoramos la matemática que usa nuestra cultura para medir y contar. (Valoración)`

describe('accionCentral', () => {
  it('quita el nombre del momento con que el catálogo cierra cada texto', () => {
    expect(accionCentral('Abrimos la clase con una ronda. (Práctica)')).toBe(
      'Abrimos la clase con una ronda.',
    )
  })

  it('deja intacto lo que ya es corto', () => {
    expect(accionCentral('Medimos el patio con pasos.', 80)).toBe('Medimos el patio con pasos.')
  })

  it('prefiere cortar en un final de oración antes que a mitad de frase', () => {
    const texto = 'Medimos el patio con pasos. Después comparamos los resultados entre los grupos.'
    expect(accionCentral(texto, 45)).toBe('Medimos el patio con pasos.')
  })

  it('recorta en la palabra cuando ninguna oración entra', () => {
    const texto = 'Comparamos las notas de dos estudiantes con igual promedio pero distinto ritmo.'
    const corto = accionCentral(texto, 40)
    expect(corto.length).toBeLessThanOrEqual(41)
    expect(corto.endsWith('…')).toBe(true)
  })

  it('no revienta con texto vacío', () => {
    expect(accionCentral('')).toBe('')
    expect(accionCentral(null)).toBe('')
  })
})

describe('topeAccion', () => {
  it('reparte el presupuesto entre las columnas del documento', () => {
    expect(topeAccion(2)).toBeGreaterThan(topeAccion(3))
    expect(topeAccion(3)).toBeGreaterThan(topeAccion(6))
  })

  it('también reparte por las áreas que planifica el aula', () => {
    // Un aula de 2 años con 10 áreas escribe más que una de 3 años con 4: los
    // dos factores llenan hojas. Medido sobre un PDC real de 2 años y 10 áreas,
    // sin esto el documento se quedaba en 12,8 hojas en vez de 9,3.
    expect(topeAccion(2, 10)).toBeLessThan(topeAccion(2, 4))
    expect(topeAccion(3, 8)).toBeLessThan(topeAccion(3, 4))
  })

  it('no cambia el aula de referencia con la que se calibró', () => {
    // 3 años y 4 áreas es el caso medido en 8,2 hojas: si este número se mueve,
    // esa medición deja de valer.
    expect(topeAccion(3, 4)).toBe(110)
    expect(topeAccion(2, 4)).toBe(MAX_ACCION)
    expect(topeAccion(6, 4)).toBe(MIN_ACCION)
  })

  it('queda siempre dentro de los límites legibles', () => {
    for (const n of [0, 1, 2, 3, 4, 6, 12, undefined, null]) {
      for (const a of [0, 1, 4, 10, 20, undefined, null]) {
        expect(topeAccion(n, a)).toBeGreaterThanOrEqual(MIN_ACCION)
        expect(topeAccion(n, a)).toBeLessThanOrEqual(MAX_ACCION)
      }
    }
  })
})

/**
 * El texto largo viaja dentro de `pdcs.pdc_areas` y se re-descarga tal cual, así
 * que sin esta migración un PDC guardado antes del cambio seguiría saliendo de
 * ~30 hojas por más que el generador nuevo esté publicado.
 */
describe('migración de los PDC guardados con el formato por semanas', () => {
  it('reconoce el formato anterior', () => {
    expect(esFormatoPorSemanas(VIEJO)).toBe(true)
    expect(esFormatoPorSemanas('MATEMÁTICA\nPráctica: Contamos con material concreto.')).toBe(false)
  })

  it('reagrupa por momento y conserva las dos áreas', () => {
    const nuevo = condensarMomentos(VIEJO, 3)
    expect(nuevo).toContain('COMUNICACIÓN Y LENGUAJES')
    expect(nuevo).toContain('MATEMÁTICA')
    expect(nuevo).not.toContain('Semana 1')
    for (const m of ['Práctica:', 'Teoría:', 'Producción:', 'Valoración:']) {
      expect(nuevo, `falta ${m}`).toContain(m)
    }
  })

  it('junta las dos semanas de un área en la misma línea de momento', () => {
    const practica = condensarMomentos(VIEJO, 3)
      .split('\n')
      .find((l) => l.startsWith('Práctica:'))
    expect(practica).toContain('Antes de leer')
    expect(practica).toContain('Leemos en voz alta')
  })

  it('acorta el texto de forma apreciable en un aula que lo necesita', () => {
    // Con 6 columnas el tope baja y el recorte se nota. Este ejemplo tiene sólo
    // dos áreas y dos semanas; en un PDC real son más y la reducción es mayor:
    // medido sobre uno guardado (2 años, 10 áreas), 49.826 → 18.751 caracteres
    // y de 25,7 a 9,3 hojas.
    expect(condensarMomentos(VIEJO, 6).length).toBeLessThan(VIEJO.length * 0.6)
  })

  it('un aula pequeña conserva más texto que una grande', () => {
    expect(condensarMomentos(VIEJO, 2).length).toBeGreaterThan(condensarMomentos(VIEJO, 6).length)
  })

  it('cada área conserva sólo lo suyo', () => {
    const [comunicacion, matematica] = condensarMomentos(VIEJO, 3).split('\n\n')
    expect(comunicacion).toContain('Antes de leer')
    expect(matematica).not.toContain('Antes de leer')
    expect(matematica).toContain('Contamos con material concreto')
  })

  it('no toca el texto que la maestra redactó a mano', () => {
    // Sin la estructura por semanas no hay nada que reagrupar, y adivinar sería
    // borrarle el trabajo a quien lo escribió.
    const propio = 'Trabajamos el huerto escolar toda la semana con las familias.'
    expect(condensarMomentos(propio, 3)).toBe(propio)
  })

  it('deja el texto como está si tiene la forma pero no se puede clasificar', () => {
    const raro = 'Semana 1\nalgo sin momento ni área'
    expect(condensarMomentos(raro, 3)).toBe(raro)
  })

  it('no revienta con vacío', () => {
    expect(condensarMomentos('', 3)).toBe('')
    expect(condensarMomentos(undefined, 3)).toBe('')
  })

  it('resume más cuanto más años atiende el aula', () => {
    expect(condensarMomentos(VIEJO, 6).length).toBeLessThan(condensarMomentos(VIEJO, 2).length)
  })
})
