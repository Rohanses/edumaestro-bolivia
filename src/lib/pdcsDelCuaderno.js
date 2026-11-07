/**
 * Los PDC del cuaderno, aparte de los que se hacen para otros.
 *
 * POR QUÉ (pedido del usuario, 05-11-2026): «mis planes de clase que uso en el
 * cuaderno guárdalos bien o sepáralos del resto». El cuaderno sólo recordaba
 * los PDC que el maestro cambió a mano; los demás los tomaba solo, el MÁS
 * NUEVO del mismo grado, área, trimestre y N°. Un PDC hecho para un colega o
 * para otro colegio reemplazaba en silencio al del maestro, que se usa todo el
 * año como referencia. Y al crear ese PDC para otro se le cargaban solas las
 * adaptaciones de la lista del maestro.
 *
 * Ahora:
 *   · el PDC puede marcarse «para otra persona u otro colegio» (va en
 *     `formato_salida.destino`, sin cambiar la base). El cuaderno nunca lo toma
 *     solo y no recibe nada del cuaderno (lista, adaptaciones, paralelos);
 *   · el cuaderno FIJA los que usa (los guarda en `eleccionesPDC`): uno nuevo
 *     ya no los mueve. Sólo se cambian desde el cuaderno;
 *   · «Mis PDC» sabe cuáles son, los marca y no deja borrarlos por fuera.
 */

export const DESTINO_OTRO = 'otro'

/** ¿Es un PDC hecho para otra persona u otro colegio? */
export const esParaOtro = (pdc) => pdc?.formato_salida?.destino === DESTINO_OTRO

/** El `formato_salida` con la marca de destino (o sin ella). */
export function conDestino(formatoSalida, destino) {
  const { destino: _antes, ...resto } = formatoSalida ?? {}
  if (destino === DESTINO_OTRO) return { ...resto, destino: DESTINO_OTRO }
  return Object.keys(resto).length ? resto : null
}

/** ¿El maestro tiene un cuaderno con al menos un curso? */
export const tieneCuaderno = (estado) =>
  Boolean(estado?.data?.groups?.length) ||
  Object.values(estado?.unidades?.otras ?? {}).some((u) => u?.estado?.data?.groups?.length)

/** Los id de los PDC que usa el cuaderno, en todas sus unidades. */
export function idsDelCuaderno(estado) {
  const ids = new Set()
  const sumar = (e) => {
    for (const id of Object.values(e?.eleccionesPDC ?? {})) if (id) ids.add(String(id))
  }
  sumar(estado)
  for (const u of Object.values(estado?.unidades?.otras ?? {})) sumar(u?.estado)
  return ids
}

/**
 * Lo que hay que fijar: los PDC que el cuaderno tomó solo y todavía no tiene
 * guardados. Uno vacío no se fija: cuando se llene, o llegue el lleno, se toma.
 *
 * @param planes   { [cursoId]: { [periodoId]: { elegidos: { 1, 2, 3 } } } }
 * @param elecciones las de `eleccionesPDC` ("curso|periodo|N°" → id o "")
 * @param vacio    (pdc) → true si no tiene contenido
 * @returns { [clave]: id } — vacío si no hay nada nuevo que fijar
 */
export function porFijar(planes = {}, elecciones = {}, vacio = () => false) {
  const nuevos = {}
  for (const [cursoId, periodos] of Object.entries(planes ?? {})) {
    for (const [periodoId, x] of Object.entries(periodos ?? {})) {
      for (const num of [1, 2, 3]) {
        const clave = `${cursoId}|${periodoId}|${num}`
        const p = x?.elegidos?.[num]
        if (clave in elecciones || !p?.id || vacio(p)) continue
        nuevos[clave] = p.id
      }
    }
  }
  return nuevos
}

/**
 * Hay uno más nuevo y propio (no «para otro») del mismo grado, área, trimestre
 * y N° que el fijado: se ofrece, nunca se cambia solo.
 */
export function masNuevoQueElFijado(fijado, sugerido) {
  if (!fijado?.id || !sugerido?.id || sugerido.id === fijado.id) return null
  if (esParaOtro(sugerido) || sugerido.deParalelo) return null
  return String(sugerido.created_at ?? '') > String(fijado.created_at ?? '') ? sugerido : null
}
