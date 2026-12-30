import { trimestreDe } from '../juegosFamilia/cartilla.js'

/**
 * El mini proyecto comunitario del trimestre, en CHISPA (dueño, 29-12-2026:
 * «ese mini proyecto de para qué sirve debería ir en chispa también, adecuado a
 * ese espacio y para ese contexto»).
 *
 * En el PDC el proyecto es del curso y tiene tres fases, una por PDC
 * (lib/sentido/miniProyecto.js). Aquí es de la FAMILIA: lo hacen juntos en casa
 * o en el barrio, en tres pasos de 15 a 30 minutos (investigamos, hacemos,
 * mostramos), y cierra con la misma pregunta del aula, «Y a nosotros, ¿para qué
 * nos sirvió?», que se conversa y no se escribe en la app.
 *
 * Cuidados que vienen del contexto: siempre con un adulto, nada que obligue a
 * salir solo a la calle, ninguna foto ni dato de nadie sube a la app (las
 * marcas quedan en este celular) y nada que cueste plata.
 *
 * Uno por tramo (1.° a 3.° de Primaria, 4.° a 6.° de Primaria, Secundaria) y
 * trimestre. Inicial no lleva: su Espacio familia no tiene juegos.
 */

const paso = (fase, que, minutos) => ({ fase, que, minutos })

export const PROYECTOS_FAMILIA = {
  p13: {
    1: {
      id: 'agua-casa',
      titulo: '¿Cuánta agua usamos en casa?',
      usa: ['Matemática', 'Ciencias Naturales'],
      problema:
        'El agua se acaba si la gastamos sin cuidar. Vamos a ver cuánta usamos y cómo ahorrarla.',
      pasos: [
        paso(
          'Investigamos',
          'Contamos cuántos baldes o jarras de agua usamos para lavar los platos de un día. Dibujamos una rayita por cada uno.',
          15,
        ),
        paso(
          'Hacemos',
          'Hacemos un cartel con un dibujo que diga «Cierra el grifo» y lo pegamos donde se lava.',
          20,
        ),
        paso(
          'Mostramos',
          'Le contamos a la abuela, al abuelo o a un vecino cuántos baldes usamos y cómo los vamos a ahorrar.',
          15,
        ),
      ],
    },
    2: {
      id: 'semilla',
      titulo: 'Nuestra semilla crece',
      usa: ['Ciencias Naturales', 'Matemática'],
      problema: 'Las plantas nos dan comida. ¿Qué necesita una semilla para crecer?',
      pasos: [
        paso(
          'Investigamos',
          'Ponemos frijoles o habas en un vaso o botella con algodón mojado, cerca de la ventana.',
          15,
        ),
        paso(
          'Hacemos',
          'Cada tres días medimos con una regla o con los dedos cuánto creció y lo dibujamos.',
          15,
        ),
        paso(
          'Mostramos',
          'Mostramos los dibujos a la familia y contamos qué necesitó la planta: agua, luz y cuidado.',
          15,
        ),
      ],
    },
    3: {
      id: 'oficios-barrio',
      titulo: 'Los trabajos de mi barrio',
      usa: ['Comunicación', 'Matemática'],
      problema:
        'En el barrio hay muchas personas que trabajan. ¿Qué hacen y qué usan de lo que aprendo en la escuela?',
      pasos: [
        paso(
          'Investigamos',
          'Con mamá, papá o un adulto, le preguntamos a alguien que trabaja cerca (la tienda, el mercado, el taller): ¿qué hace? ¿usa números o letras?',
          20,
        ),
        paso(
          'Hacemos',
          'Dibujamos a esa persona en su trabajo y escribimos (o dictamos) una oración de lo que nos contó.',
          20,
        ),
        paso('Mostramos', 'Le regalamos el dibujo a esa persona o lo mostramos en la casa.', 10),
      ],
    },
  },
  p46: {
    1: {
      id: 'basura-semana',
      titulo: 'La basura de la casa en una semana',
      usa: ['Matemática', 'Ciencias Naturales'],
      problema: 'Mucha basura se podría separar o volver a usar. ¿Qué botamos más en casa?',
      pasos: [
        paso(
          'Investigamos',
          'Durante una semana anotamos cada día qué botamos: plástico, papel, restos de comida, vidrio. Hacemos una tabla con rayitas.',
          15,
        ),
        paso(
          'Hacemos',
          'Con la tabla hacemos un gráfico de barras y elegimos una cosa para reducir o reutilizar.',
          25,
        ),
        paso(
          'Mostramos',
          'Le mostramos el gráfico a la familia y acordamos juntos un cambio para la próxima semana.',
          15,
        ),
      ],
    },
    2: {
      id: 'mercado-precios',
      titulo: 'Los precios del mercado',
      usa: ['Matemática', 'Ciencias Sociales'],
      problema:
        'Los precios cambian de una tienda a otra. ¿Dónde conviene comprar lo de cada semana?',
      pasos: [
        paso(
          'Investigamos',
          'Cuando vamos de compras con un adulto, anotamos el precio de cinco productos (pan, arroz, papa, huevo, aceite) en dos tiendas o puestos.',
          25,
        ),
        paso(
          'Hacemos',
          'Hacemos una tabla, calculamos la diferencia y armamos una lista de compras con un presupuesto.',
          25,
        ),
        paso(
          'Mostramos',
          'Le explicamos a la familia cuánto se ahorraría al mes comprando donde conviene.',
          15,
        ),
      ],
    },
    3: {
      id: 'historia-barrio',
      titulo: 'La historia de mi barrio o comunidad',
      usa: ['Ciencias Sociales', 'Comunicación'],
      problema: 'Los mayores saben cómo era antes el lugar donde vivimos. ¿Qué cambió?',
      pasos: [
        paso(
          'Investigamos',
          'Le preguntamos a una persona mayor de la familia cómo era el barrio o la comunidad cuando era niña o niño.',
          20,
        ),
        paso('Hacemos', 'Hacemos una línea del tiempo con dibujos: antes, después y ahora.', 25),
        paso(
          'Mostramos',
          'Le mostramos la línea del tiempo a quien nos contó la historia y le preguntamos si falta algo.',
          15,
        ),
      ],
    },
  },
  sec: {
    1: {
      id: 'energia-casa',
      titulo: 'La luz que gastamos en casa',
      usa: ['Física', 'Matemática'],
      problema:
        'La factura de luz depende de cuántos aparatos usamos y cuántas horas. ¿Dónde se gasta más en casa?',
      pasos: [
        paso(
          'Investigamos',
          'Anotamos la potencia (los watts) de los focos y aparatos de la casa y cuántas horas se usan al día.',
          25,
        ),
        paso(
          'Hacemos',
          'Calculamos los kilovatios hora del mes y proponemos tres cambios para ahorrar.',
          30,
        ),
        paso(
          'Mostramos',
          'Lo explicamos a la familia y comparamos con la próxima factura de luz.',
          15,
        ),
      ],
    },
    2: {
      id: 'agua-tierra',
      titulo: '¿Cómo está la tierra de las macetas o el huerto?',
      usa: ['Química', 'Biología-Geografía'],
      problema:
        'Las plantas no crecen igual en toda tierra. Una parte de la diferencia es si la tierra es ácida o básica.',
      pasos: [
        paso(
          'Investigamos',
          'Hacemos un indicador hirviendo repollo morado con un adulto y lo probamos con limón y bicarbonato.',
          25,
        ),
        paso(
          'Hacemos',
          'Mezclamos un poco de tierra con agua, le echamos el indicador y anotamos el color de cada muestra.',
          25,
        ),
        paso(
          'Mostramos',
          'Contamos a la familia qué tierra es más ácida y qué se le podría poner (ceniza, abono).',
          15,
        ),
      ],
    },
    3: {
      id: 'oficio-familia',
      titulo: 'Un oficio de mi familia',
      usa: ['Matemática', 'Comunicación y Lenguajes'],
      problema:
        'Todos los trabajos usan algo de lo que se aprende en el colegio. ¿Qué usa el trabajo de alguien de mi familia?',
      pasos: [
        paso(
          'Investigamos',
          'Entrevistamos a un familiar sobre su trabajo: qué hace, qué cálculos o lecturas usa, qué le gustaría haber aprendido.',
          25,
        ),
        paso(
          'Hacemos',
          'Armamos una ficha o un audio corto con lo que contó, sin nombres ni fotos de nadie más.',
          25,
        ),
        paso(
          'Mostramos',
          'Se la mostramos a la familia y le contamos qué materia del colegio vimos en su trabajo.',
          15,
        ),
      ],
    },
  },
}

/** El tramo del hijo, o null si no lleva proyecto (Inicial). */
export function tramoDe(hijo) {
  if (hijo?.nivel === 'Secundaria') return 'sec'
  if (hijo?.nivel !== 'Primaria') return null
  return Number(hijo.grado) >= 4 ? 'p46' : 'p13'
}

/** El proyecto del trimestre para el hijo en esa fecha (AAAA-MM-DD), o null. */
export function proyectoDelHijo(hijo, fecha) {
  const tramo = tramoDe(hijo)
  if (!tramo) return null
  const trimestre = trimestreDe(fecha)
  return { ...PROYECTOS_FAMILIA[tramo][trimestre], trimestre, anio: String(fecha).slice(0, 4) }
}

// Las marcas viven en este celular: no hay datos del menor que subir (la regla
// de familiaHijos.js: del menor se guarda lo mínimo).
const clave = (hijoId, p) => `familia-proyecto:${hijoId}:${p.anio}-T${p.trimestre}:${p.id}`

export function pasosHechos(hijoId, proyecto, almacen = globalThis.localStorage) {
  try {
    const v = JSON.parse(almacen?.getItem(clave(hijoId, proyecto)) ?? '[]')
    return Array.isArray(v)
      ? v.filter((i) => Number.isInteger(i) && i >= 0 && i < proyecto.pasos.length)
      : []
  } catch {
    return []
  }
}

/** Marca o desmarca un paso. Devuelve los pasos hechos. */
export function marcarPaso(hijoId, proyecto, i, hecho, almacen = globalThis.localStorage) {
  const antes = new Set(pasosHechos(hijoId, proyecto, almacen))
  if (hecho) antes.add(i)
  else antes.delete(i)
  const lista = [...antes].sort((a, b) => a - b)
  try {
    almacen?.setItem(clave(hijoId, proyecto), JSON.stringify(lista))
  } catch {
    // Sin espacio o en modo privado: la marca dura lo que dura la pantalla.
  }
  return lista
}

export const PREGUNTA_CIERRE = 'Y a nosotros, ¿para qué nos sirvió?'
