/**
 * Guía para la familia (dueño, 04-11-2026): «una guía de padres sobre esta
 * estrategia muy simple, por si no les gustan los juegos o si los acaban,
 * podrían continuar por su lado».
 *
 * Dos partes, como la maqueta aprobada:
 *   1. Una hoja general que sirve para cualquier grado: qué es la Estrategia,
 *      cinco reglas, qué hacer en cada escalón e ideas sin celular.
 *   2. Una hoja por grado y área (Primaria) o por capacidad (Secundaria), con
 *      una actividad en casa por aprendizaje y cuándo ya lo logra.
 *
 * No hay contenido nuevo por grado: sale de las actividades en casa que ya
 * están en la app (lib/familiaAprendizajes, lib/familiaSecundaria/casa.js),
 * así la guía y los juegos dicen lo mismo. Son propuestas de pdcfaster, no un
 * documento del Ministerio, y así lo dice el pie.
 */
import { APRENDIZAJES } from './familiaAprendizajesIndice.js'
import { CAPACIDADES } from './estrategiaSecundariaDatos.js'
import { CASA } from './familiaSecundaria/casa.js'

// El mismo orden que el Espacio familia de Secundaria: primero las que tienen juego.
const ORDEN_CAP = ['lec', 'log', 'esc', 'ora', 'ind']
const CON_JUEGO = new Set(['lec', 'log'])

export const QUE_ES =
  'El Ministerio de Educación pide que cada estudiante logre los aprendizajes fundamentales de su grado: lo que no puede faltarle para pasar bien al año siguiente. En la escuela, su maestra o maestro ve en qué está cada uno y lo refuerza en clase. En casa, usted lo acompaña unos minutos al día.'

export const QUE_ES_SECUNDARIA =
  'En Secundaria, la Estrategia Nacional trabaja cinco capacidades en todas las materias: leer, escribir, hablar, razonar con números e investigar. Su hija o hijo las practica en clase. En casa usted no tiene que enseñar: acompaña, pregunta y escucha.'

export const REGLAS = [
  '10 a 15 minutos al día, mejor siempre a la misma hora.',
  'Con cosas de la casa: tapitas, granos, precios, recetas, el periódico.',
  'Primero que intente solo. Después ayude.',
  'Felicite el esfuerzo, no solo la respuesta.',
  'Terminen siempre con algo que le sale bien.',
]

/**
 * Los tres escalones de los juegos con sus nombres de la Estrategia (No
 * logrado / En proceso / Logrado), para que la familia y la maestra hablen
 * con las mismas palabras.
 */
export const ESCALONES_GUIA = [
  {
    nivel: 'N',
    nombre: 'Le cuesta',
    estrategia: 'No logrado',
    que: 'Use objetos y números chicos. Háganlo juntos, paso a paso.',
  },
  {
    nivel: 'P',
    nombre: 'Va avanzando',
    estrategia: 'En proceso',
    que: 'Dibujos y práctica. Que lo haga y usted revise.',
  },
  {
    nivel: 'L',
    nombre: 'Ya lo hace',
    estrategia: 'Logrado',
    que: 'Que invente sus propios problemas y se lo explique a alguien.',
  },
]

export const IDEAS = [
  {
    area: 'mat',
    texto: 'La tiendita: precios, vueltos y cuántos panes hacen falta para la familia.',
  },
  { area: 'mat', texto: 'Cocinar: medir tazas, contar cucharas, repartir en platos iguales.' },
  { area: 'mat', texto: 'El calendario: cuántos días faltan para un cumpleaños o una fiesta.' },
  { area: 'cyl', texto: 'Leer juntos 10 minutos y preguntar: ¿qué pasó primero?, ¿por qué?' },
  { area: 'cyl', texto: 'Contar el día en la cena, con orden: primero, después, al final.' },
  { area: 'cyl', texto: 'Escribir a mano la lista de compras o un mensaje para la abuela.' },
]

export const HABLAR_MAESTRA =
  'Hable con la maestra o el maestro cada mes: «¿En qué aprendizaje está mi hijo? ¿Qué practicamos en casa?».'

export const PIE =
  'pdcfaster · Espacio familia. Basado en la Estrategia Nacional de Fortalecimiento de Logro de Aprendizajes 2026 (Minedu). Las actividades son propuestas de pdcfaster: no es un documento oficial del Ministerio.'

export const AREAS_GUIA = { mat: 'Matemática', cyl: 'Comunicación y Lenguajes' }

/** Sin el punto final del Anexo 1, que en una lista corta estorba. */
const sinPunto = (t) => String(t ?? '').replace(/\.$/, '')

/**
 * La hoja de un grado de Primaria. `actividad(id, nivel)` es la de
 * lib/familiaHijos.js (con el archivo del curso ya cargado); si una actividad
 * todavía no llegó, la fila igual sale con el aprendizaje.
 */
export function guiaPrimaria(grado, actividad) {
  const g = Number(grado)
  const areas = Object.entries(AREAS_GUIA).map(([area, nombre]) => {
    const lista = APRENDIZAJES.filter(
      (a) => a.nivel === 'Primaria' && a.grado === g && a.area === area,
    )
    return {
      area,
      nombre,
      aprendizajes: lista.map((a, i) => {
        const inicio = actividad(a.id, 'N')
        const meta = actividad(a.id, 'L')
        return {
          id: a.id,
          n: i + 1,
          dominio: a.dominio,
          texto: sinPunto(a.texto),
          enCasa: inicio
            ? {
                titulo: inicio.titulo,
                minutos: inicio.minutos,
                materiales: inicio.materiales ?? [],
              }
            : null,
          // «Ya lo logra cuando…»: el logro del último escalón es la meta del año.
          logro: meta?.logro ?? inicio?.logro ?? '',
        }
      }),
    }
  })
  return {
    nivel: 'Primaria',
    grado: g,
    titulo: `${g}.° de Primaria`,
    areas: areas.filter((x) => x.aprendizajes.length),
    // La Estrategia dice que lo consolidado en un grado es la base del siguiente.
    base:
      g > 1
        ? `¿Le cuesta mucho algo? Practiquen primero lo de ${g - 1}.°: es la base de este año.`
        : '¿Le cuesta mucho algo? Bajen a números más chicos y usen objetos de la casa.',
  }
}

/** La hoja de Secundaria: una actividad en casa por capacidad. */
export function guiaSecundaria(grado) {
  return {
    nivel: 'Secundaria',
    grado: Number(grado),
    titulo: `${grado}.° de Secundaria`,
    areas: [
      {
        area: 'sec',
        nombre: 'Las 5 capacidades',
        aprendizajes: ORDEN_CAP.map((k, i) => {
          const c = CAPACIDADES.find((x) => x.k === k) ?? { nombre: k }
          const inicio = CASA[k]?.N
          const meta = CASA[k]?.L
          return {
            id: `sec-${k}`,
            n: i + 1,
            dominio: CON_JUEGO.has(k) ? 'Con juego en el celular' : 'En casa',
            texto: c.nombre,
            enCasa: inicio
              ? {
                  titulo: inicio.titulo,
                  minutos: inicio.minutos,
                  materiales: inicio.materiales ?? [],
                }
              : null,
            logro: meta?.logro ?? inicio?.logro ?? '',
          }
        }),
      },
    ],
    base: '¿Le cuesta mucho? Empiecen con textos o problemas más cortos y conversen antes de escribir.',
  }
}

export const nombreArchivoGuia = (guia, apodo = '') =>
  `guia-familia-${guia.grado}-${guia.nivel.toLowerCase()}${apodo ? `-${apodo}` : ''}`
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^a-zA-Z0-9-]+/g, '-')
    .toLowerCase()
