import { DESTINO_OTRO, esParaCuaderno, esParaOtro } from './pdcsDelCuaderno.js'

/**
 * Convierte un PDC guardado (formato de BD) en el borrador del editor NuevoPDC
 * (formato { datos, pdc }) y lo deja en localStorage para que NuevoPDC lo
 * auto-restaure.
 *
 * pdcGuardado: registro de la tabla pdcs.
 * reemplazar: el borrador ACTUALIZA ese mismo PDC al guardar en vez de crear
 *   otro. Lo usa el cuaderno para volver a armar un PDC que se guardó vacío: ya
 *   se cobró, y rehacerlo no debe cobrar de nuevo ni dejar un duplicado.
 */
const STORAGE_KEY = 'edumaestro:borrador-pdc'

export function clonarPDCComoBorrador(
  pdcGuardado,
  { reemplazar = false, grado, desdeCuaderno = false } = {},
) {
  const areas =
    Array.isArray(pdcGuardado.pdc_areas) && pdcGuardado.pdc_areas.length > 0
      ? pdcGuardado.pdc_areas
      : [
          {
            area: pdcGuardado.area,
            objetivoAprendizaje: pdcGuardado.objetivo_aprendizaje,
            semanas: pdcGuardado.semanas ?? [],
            criterios: pdcGuardado.criterios ?? { ser: [], saber: [], hacer: [] },
          },
        ]

  // Reconstruir el formato del editor: { areas: [{ area, objetivo: { texto }, semanas: [{contenido, secuencia, periodos}] }] }
  const areasEditor = areas.map((a) => ({
    area: a.area,
    // La Estrategia desde la materia (lib/estrategiaEnMateria.js): sus líneas
    // ya vienen impresas en los momentos y se reponen desde aquí.
    ...(a.estrategia?.id ? { estrategia: a.estrategia } : {}),
    objetivo: a.objetivoAprendizaje ? { texto: a.objetivoAprendizaje } : null,
    semanas: [0, 1, 2, 3].map((i) => {
      const s = a.semanas?.[i]
      if (!s || (!s.contenido && !s.momentos)) {
        return { contenido: null, secuencia: null, periodos: null }
      }
      // El editor espera contenido y secuencia como objetos referenciables del catálogo.
      // Como es un clon (no del catálogo), creamos objetos sintéticos basados en el texto plano.
      const lineasContenido = String(s.contenido || '').split('\n')
      return {
        contenido: lineasContenido[0]
          ? {
              id: null,
              titulo: lineasContenido[0],
              descripcion: lineasContenido.slice(1).join('\n'),
            }
          : null,
        secuencia: s.momentos
          ? {
              id: null,
              titulo: 'Secuencia clonada',
              descripcion_corta: '',
              enfoque: 'integrada',
              duracion_periodos: Number(s.periodos) || null,
              practica: { texto: s.momentos },
              teoria: { texto: '' },
              produccion: { texto: '' },
              valoracion: { texto: '' },
              criterios: [
                ...(a.criterios?.ser ?? []).map((t) => ({ dimension: 'SER', texto: t })),
                ...(a.criterios?.saber ?? []).map((t) => ({ dimension: 'SABER', texto: t })),
                ...(a.criterios?.hacer ?? []).map((t) => ({ dimension: 'HACER', texto: t })),
              ],
              recursos: String(s.recursos || '')
                .split('\n')
                .filter(Boolean)
                .map((titulo) => ({ titulo })),
            }
          : null,
        periodos: s.periodos ? Number(s.periodos) : null,
        // «¿Para qué me sirve?» quitado (lib/sentido): se marca con el título,
        // que es la clave de un contenido clonado (no trae id).
        ...(s.sinSentido && lineasContenido[0] ? { sinSentido: lineasContenido[0] } : {}),
      }
    }),
  }))

  const datos = {
    nivel: pdcGuardado.nivel,
    areas_iniciales: areasEditor.map((a) => a.area),
    // `grado` cambia a quién va el PDC: «4° A» → «4° A, B y C» (05-10-2026).
    grado: grado || pdcGuardado.grado || '',
    trimestre: Number(pdcGuardado.trimestre) || 1,
    num_pdc: Number(pdcGuardado.num_pdc) || 1,
    periodos_semana: Number(pdcGuardado.periodos_semana) || 4,
    // Un clon es para otro período: fechas en blanco. Si se reemplaza el mismo
    // PDC, sus fechas siguen valiendo.
    fecha_inicio: reemplazar ? pdcGuardado.fecha_inicio || '' : '',
    fecha_fin: reemplazar ? pdcGuardado.fecha_fin || '' : '',
    distrito: pdcGuardado.distrito || '',
    unidad_educativa: pdcGuardado.unidad_educativa || '',
    director: pdcGuardado.director || '',
    maestro: pdcGuardado.maestro || '',
    // Para quién es (lib/pdcsDelCuaderno.js): el mismo PDC lo conserva; un
    // clon, o uno suelto que se corrige por fuera, queda libre («para otro»):
    // sólo el cuaderno crea PDC para el cuaderno (30-12-2026).
    ...(reemplazar
      ? { destino: esParaOtro(pdcGuardado) ? DESTINO_OTRO : esParaCuaderno(pdcGuardado) || desdeCuaderno ? 'mios' : '' }
      : {}),
  }

  localStorage.setItem(
    STORAGE_KEY,
    JSON.stringify({
      datos,
      // Las adaptaciones también: sin esto, «volver a armar» un PDC las borraba.
      pdc: {
        areas: areasEditor,
        ...(reemplazar && pdcGuardado.adaptaciones
          ? { adaptaciones: pdcGuardado.adaptaciones }
          : {}),
        // El fortalecimiento viaja en formato_salida (lib/formatoGuardado.js).
        ...(reemplazar && pdcGuardado.formato_salida?.fortalecimiento?.length
          ? { fortalecimiento: pdcGuardado.formato_salida.fortalecimiento }
          : {}),
        // Cada cuánto toma prueba sigue también en el PDC siguiente: es una
        // costumbre del maestro, no de un PDC.
        ...(pdcGuardado.formato_salida?.pruebas
          ? { pruebas: pdcGuardado.formato_salida.pruebas }
          : {}),
      },
      ...(reemplazar ? { pdcGuardadoId: pdcGuardado.id } : {}),
      // Abierto desde el cuaderno: el único lugar donde se corrige un PDC del
      // cuaderno sobre sí mismo (05-11-2026).
      ...(reemplazar && desdeCuaderno ? { desdeCuaderno: true } : {}),
      ts: Date.now(),
    }),
  )
}
