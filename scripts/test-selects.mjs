import pg from 'pg'
const c = new pg.Client({
  host: process.env.PGHOST,
  port: 5432,
  user: 'postgres',
  database: 'postgres',
  password: process.env.PGPASSWORD,
  ssl: { rejectUnauthorized: false },
})
const tries = [
  ['cat_objetivos_aprendizaje', 'id, texto, variante, ejes, num_pdc'],
  [
    'cat_contenidos',
    'id, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador',
  ],
  [
    'cat_secuencias_didacticas',
    'id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido, origen, estado_comunidad, estrellas_promedio, total_votos, total_reportes, uso_count, practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos, created_by',
  ],
  ['cat_momentos_formativos', 'id, momento, texto, duracion_aprox'],
  ['cat_criterios_evaluacion', 'id, dimension, texto, tipo_contenido'],
]
await c.connect()
for (const [t, cols] of tries) {
  try {
    await c.query(`select ${cols} from public.${t} limit 1`)
    console.log('OK   ', t)
  } catch (e) {
    console.log('FALLA', t, '->', e.message)
  }
}
await c.end()
