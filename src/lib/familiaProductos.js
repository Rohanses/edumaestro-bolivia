/**
 * «Todo para tu familia» (dueño, 24-11-2026): lo que ofrece el Espacio familia,
 * ordenado en una sola pantalla para los papás. Antes estaba repartido entre
 * el Inicio del niño, el camino y el patio, y un papá no sabía todo lo que
 * tenía. Cada cosa dice con claridad si es Gratis, va Con pase o ya está
 * Incluida: nada escondido.
 *
 * Sólo se muestra lo que sirve para el nivel de sus hijos (Secundaria no ve el
 * camino de Primaria; Inicial no tiene juegos, sólo lo de casa).
 * Maqueta aprobada: https://claude.ai/artifact/XoeK7FB6pzLfPSNfRTGA9K
 */
import { packsParaHijo } from './packsFamilia.js'

export const GRUPOS = [
  { id: 'jugar', titulo: 'Para jugar y aprender en la app', icono: '🎮' },
  { id: 'casa', titulo: 'Para hacer en casa', icono: '🏠' },
]

/**
 * `vista` es a dónde lleva en el Espacio familia; `cobro` dice si necesita el
 * pase ('pase') o es de la Estrategia misma y nunca se cobra ('gratis').
 */
export const PRODUCTOS = [
  {
    id: 'camino',
    grupo: 'jugar',
    niveles: ['Primaria'],
    titulo: 'Camino de aprendizaje',
    detalle: 'Matemática y Lenguaje, paso a paso',
    img: 'camino',
    vista: 'aprendizajes',
    cobro: 'pase',
    nota: 'El primer juego de cada materia es gratis',
  },
  {
    id: 'detective',
    grupo: 'jugar',
    niveles: ['Secundaria'],
    titulo: 'Detective de textos',
    detalle: 'Lecturas de Bolivia y problemas de todos los días',
    img: 'detective',
    vista: 'aprendizajes',
    cobro: 'pase',
  },
  {
    id: 'patio',
    grupo: 'jugar',
    niveles: ['Primaria'],
    titulo: 'Patio de juegos',
    detalle: 'La tiendita, el ábaco y más',
    img: 'patio',
    vista: 'patio',
    cobro: 'pase',
  },
  {
    id: 'rincon',
    grupo: 'jugar',
    niveles: ['Primaria'],
    titulo: 'Rincón de lectura',
    detalle: 'Cuentos y el cronómetro lector',
    img: 'rincon',
    vista: 'patio',
    cobro: 'pase',
  },
  {
    id: 'aldea',
    grupo: 'jugar',
    niveles: ['Primaria', 'Secundaria'],
    titulo: 'Aldea navideña',
    detalle: 'Arma casitas de papel con sus chispas',
    img: 'aldea',
    vista: 'aldea',
    cobro: 'pase',
  },
  {
    id: 'casa',
    grupo: 'casa',
    niveles: ['Inicial', 'Primaria', 'Secundaria'],
    titulo: 'Actividades en casa',
    detalle: '10 minutos, con lo que hay en casa',
    img: 'casa',
    vista: 'aprendizajes',
    cobro: 'gratis',
  },
  {
    id: 'guia',
    grupo: 'casa',
    niveles: ['Primaria'],
    titulo: 'Guía para papá y mamá',
    detalle: 'Cómo ayudar sin hacerle la tarea · PDF',
    img: 'guia',
    vista: 'guia',
    cobro: 'gratis',
  },
  {
    // Los packs didácticos en versión casa (dueño, 25-11-2026). Inicial 1.ª
    // sección no tiene ninguno: por eso `paraHijo`, además del nivel.
    id: 'imprimir',
    grupo: 'casa',
    niveles: ['Inicial', 'Primaria'],
    paraHijo: (h) => packsParaHijo(h).length > 0,
    titulo: 'Juegos para imprimir',
    detalle: 'La tiendita, la llamita y más. Con papel y lápiz, sin celular',
    img: 'imprimir',
    vista: 'imprimir',
    cobro: 'pase',
    nota: 'Uno gratis para su curso',
  },
]

export const imgProducto = (img) => `/familia/productos/${img}.webp`

/**
 * La etiqueta de un producto para estos hijos. `estadoDe(hijo)` es el estado
 * del pase de cada uno (lib/paseFamilia.js: 'pase' | 'prueba' | 'cerrado' |
 * 'abierto'). Con varios hijos manda el peor: si uno no tiene pase, se dice.
 */
export function etiquetaProducto(p, hijos, estadoDe) {
  if (p.cobro === 'gratis') return { texto: 'Gratis', tono: 'gratis' }
  const estados = (hijos ?? []).map((h) => estadoDe(h))
  if (estados.length && estados.every((e) => e === 'pase' || e === 'abierto'))
    return { texto: 'Incluido', tono: 'incluido' }
  if (estados.length && estados.every((e) => e !== 'cerrado'))
    return { texto: 'Prueba gratis', tono: 'incluido' }
  return { texto: 'Con pase', tono: 'pase' }
}

/** Los grupos con sus productos para estos hijos; cada producto, con qué hijos lo usan. */
export function productosParaHijos(hijos, estadoDe = () => 'cerrado') {
  return GRUPOS.map((g) => ({
    ...g,
    productos: PRODUCTOS.filter((p) => p.grupo === g.id)
      .map((p) => {
        const suyos = (hijos ?? []).filter(
          (h) => p.niveles.includes(h.nivel) && (!p.paraHijo || p.paraHijo(h)),
        )
        return { ...p, hijos: suyos, etiqueta: etiquetaProducto(p, suyos, estadoDe) }
      })
      .filter((p) => p.hijos.length > 0),
  })).filter((g) => g.productos.length > 0)
}
