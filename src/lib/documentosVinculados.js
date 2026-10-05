/**
 * «Documentos por actualizar»: qué papel ya descargado quedó viejo porque su
 * PDC cambió (pedido del usuario, 02-10-2026: «cuando cambie o añada el PDC
 * faltante tendrán que actualizarse el cuadernillo, la guía, las
 * evaluaciones…»).
 *
 * POR QUÉ ASÍ Y NO UN BOTÓN DE «FORZAR». En la app nada se guarda hecho: cada
 * documento se arma al descargarlo con los PDC del momento, así que lo que se
 * baja siempre sale al día. Lo que se queda viejo es el PAPEL ya impreso, y eso
 * sólo se sabe si se anota con qué versión de cada PDC se armó. Al descargar se
 * guarda la «huella»; si después el PDC de ese casillero cambia, se lo quita,
 * se reemplaza por otro o se borra, el documento aparece aquí con el motivo y
 * un botón para volver a bajarlo.
 *
 * descargas = { [clave]: { tipo, etiqueta, fecha, cursoId, periodoId, mesId, pdcId, huella } }
 * huella    = { [casillero]: { id, v } }   casillero = `${cursoId}|${periodoId}|${num}` o `pdc:${id}`
 */

/** La versión de un PDC: cuándo se modificó (o se creó, si la base aún no lo guarda). */
export const versionDe = (pdc) => String(pdc?.updated_at || pdc?.created_at || '')

/** La huella de unos casilleros: qué PDC había en cada uno y en qué versión. */
export function huellaDe(casilleros = []) {
  return Object.fromEntries(
    casilleros.map(({ clave, pdc }) => [clave, pdc ? { id: pdc.id, v: versionDe(pdc) } : null]),
  )
}

/** Anota (o reemplaza) la descarga de un documento. */
export function registrarDescarga(descargas, { clave, ...registro }) {
  return {
    ...(descargas ?? {}),
    [clave]: { ...registro, fecha: registro.fecha ?? new Date().toISOString() },
  }
}

/** Olvidar un documento: «ya no lo necesito». */
export function olvidarDescarga(descargas, clave) {
  const { [clave]: _fuera, ...resto } = descargas ?? {}
  return resto
}

const ddmm = (iso) => (iso ? `${String(iso).slice(8, 10)}/${String(iso).slice(5, 7)}` : '')

/**
 * Los documentos que quedaron viejos, con qué cambió en cada uno.
 *
 * @param pdcEn (casillero) → el PDC que hoy ocupa ese casillero, o null
 * @param numDe (casillero) → texto corto para nombrarlo («PDC 2 de 6° A»)
 */
export function documentosDesactualizados({ descargas = {}, pdcEn, numDe = (c) => c }) {
  return Object.entries(descargas ?? {})
    .map(([clave, d]) => {
      const cambios = Object.entries(d?.huella ?? {}).flatMap(([casillero, antes]) => {
        const ahora = pdcEn(casillero)
        const nombre = numDe(casillero)
        if (!antes && !ahora) return []
        if (!antes && ahora) return [{ casillero, motivo: `ahora hay ${nombre}` }]
        if (antes && !ahora) return [{ casillero, motivo: `${nombre} ya no está` }]
        if (ahora.id !== antes.id) return [{ casillero, motivo: `${nombre} es otro PDC` }]
        if (versionDe(ahora) !== antes.v)
          return [
            {
              casillero,
              motivo: `${nombre} cambió${ahora.updated_at ? ` el ${ddmm(ahora.updated_at)}` : ''}`,
            },
          ]
        return []
      })
      return cambios.length ? { clave, ...d, cambios } : null
    })
    .filter(Boolean)
    .sort((a, b) => String(b.fecha).localeCompare(String(a.fecha)))
}

/**
 * Los documentos ya descargados (de todas las unidades del cuaderno) que se
 * armaron con este PDC. Para avisar en el editor, al corregirlo, sin esperar a
 * que el maestro abra el cuaderno (05-10-2026).
 */
export function documentosConElPdc(estado, pdcId) {
  if (!estado || !pdcId) return []
  const todas = [
    estado.descargas,
    ...Object.values(estado.unidades?.otras ?? {}).map((u) => u?.estado?.descargas),
  ]
  return todas.flatMap((descargas) =>
    Object.values(descargas ?? {}).filter((d) =>
      Object.values(d?.huella ?? {}).some((h) => h?.id === pdcId),
    ),
  )
}
