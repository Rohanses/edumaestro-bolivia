import { supabase } from './supabase.js'

/**
 * Guarda una secuencia didáctica creada por el docente.
 * - Crea los 4 momentos en cat_momentos_formativos
 * - Crea la secuencia en cat_secuencias_didacticas con origen='comunidad' o 'personal'
 * - Devuelve la secuencia recién creada (con sus ids)
 *
 * Estructura de `datos`:
 * {
 *   contenido_id: uuid,
 *   nivel, area,
 *   titulo, descripcion_corta, enfoque,
 *   duracion_periodos, materiales_nivel, costo_aprox,
 *   requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
 *   momentos: { practica, teoria, produccion, valoracion },
 *   compartir,    // true = origen 'comunidad'; false = origen 'personal'
 *   user_id,
 * }
 */
export async function guardarSecuenciaPersonal(datos) {
  // Recursos asignados a cada momento (ids del catálogo). Coherencia
  // recurso↔momento: cada momento guarda solo los recursos que usa.
  const rpm = datos.recursosPorMomento ?? {}
  const recursosDe = (clave) => [...new Set(rpm[clave] ?? [])]

  // 1) Insertar los 4 momentos
  const momentosACrear = [
    { momento: 'Práctica', texto: datos.momentos.practica, recursos_ids: recursosDe('practica') },
    { momento: 'Teoría', texto: datos.momentos.teoria, recursos_ids: recursosDe('teoria') },
    {
      momento: 'Producción',
      texto: datos.momentos.produccion,
      recursos_ids: recursosDe('produccion'),
    },
    {
      momento: 'Valoración',
      texto: datos.momentos.valoracion,
      recursos_ids: recursosDe('valoracion'),
    },
  ].map((m) => ({
    nivel: datos.nivel,
    area: datos.area,
    momento: m.momento,
    texto: m.texto.trim(),
    recursos_ids: m.recursos_ids,
    contenido_id: datos.contenido_id,
  }))

  const { data: momentosRes, error: errMom } = await supabase
    .from('cat_momentos_formativos')
    .insert(momentosACrear)
    .select('id, momento')

  if (errMom) throw new Error(`No se pudieron guardar los momentos: ${errMom.message}`)

  const idPorMomento = (etiqueta) => momentosRes.find((m) => m.momento === etiqueta)?.id ?? null

  // 2) Insertar la secuencia
  const secuenciaACrear = {
    contenido_id: datos.contenido_id,
    titulo: datos.titulo.trim(),
    descripcion_corta: datos.descripcion_corta?.trim() ?? '',
    enfoque: datos.enfoque,
    duracion_periodos: datos.duracion_periodos,
    materiales_nivel: datos.materiales_nivel,
    costo_aprox: datos.costo_aprox,
    requiere_salir_aula: !!datos.requiere_salir_aula,
    fuera_aula_descripcion: datos.fuera_aula_descripcion?.trim() ?? '',
    estacion_mes_sugerido: datos.estacion_mes_sugerido || null,
    practica_id: idPorMomento('Práctica'),
    teoria_id: idPorMomento('Teoría'),
    produccion_id: idPorMomento('Producción'),
    valoracion_id: idPorMomento('Valoración'),
    // Unión de todos los recursos asignados (fallback a nivel de secuencia).
    recursos_sugeridos: [
      ...new Set([
        ...recursosDe('practica'),
        ...recursosDe('teoria'),
        ...recursosDe('produccion'),
        ...recursosDe('valoracion'),
      ]),
    ],
    origen: datos.compartir ? 'comunidad' : 'personal',
    created_by: datos.user_id,
    estado_revision: 'aprobada', // las personales y de comunidad nacen aprobadas
    // y el sistema de votos las modera después
  }

  const { data: secRes, error: errSec } = await supabase
    .from('cat_secuencias_didacticas')
    .insert(secuenciaACrear)
    .select('*')
    .single()

  if (errSec) throw new Error(`No se pudo guardar la secuencia: ${errSec.message}`)
  return secRes
}
