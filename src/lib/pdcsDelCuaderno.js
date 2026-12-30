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
 *
 * DOS LÍNEAS DE TRABAJO (dueño, 30-12-2026: «un maestro puede entrar a realizar
 * planes de clase quizá para sus colegas y otras personas, pero eso no se puede
 * mezclar con los planes utilizados en el cuaderno pedagógico»). Hasta aquí
 * todo lo que no era «para otro» contaba como del maestro, también los hechos
 * de prueba o al azar, y el cuaderno tomaba solo el más nuevo. Ahora:
 *   · el PDC para sus cursos se guarda marcado `destino: 'cuaderno'` y con la
 *     unidad educativa del cuaderno (`unidad`); sólo esos entran solos, y sólo
 *     a esa unidad (la «U.E. de Prueba» no se mezcla con la de verdad);
 *   · uno sin marca (de antes, o hecho sin cuaderno) es «suelto»: el cuaderno
 *     lo ofrece, nunca lo toma solo; al usarlo queda marcado;
 *   · lo ya fijado en `eleccionesPDC` no se mueve.
 *
 * SÓLO EL CUADERNO CREA PDC PARA EL CUADERNO (dueño, 30-12-2026: «la única
 * forma de añadir PDC al cuaderno que sea por medio del cuaderno y después los
 * PDC se puedan hacer tranquilamente en su botón de elaborar PDC para lo que
 * quieran»). «Elaborar PDC» ya no pregunta para quién es: lo que se hace ahí
 * es libre y se guarda «para otro». Entra al cuaderno sólo lo que el cuaderno
 * crea (lugar vacío → «Crear el PDC N», o «armar» del cuaderno) o corrige. Ya
 * no se pasa un PDC desde «Colegas y pruebas» ni se usa uno suelto: el dueño
 * pidió quitar las dos puertas. Lo ya fijado sigue fijado.
 */

export const DESTINO_OTRO = 'otro'
export const DESTINO_CUADERNO = 'cuaderno'

/** ¿Es un PDC hecho para otra persona u otro colegio? */
export const esParaOtro = (pdc) => pdc?.formato_salida?.destino === DESTINO_OTRO

/** ¿Lo hizo el maestro para su cuaderno? (marcado al guardarlo, 30-12-2026). */
export const esParaCuaderno = (pdc) => pdc?.formato_salida?.destino === DESTINO_CUADERNO

/** La unidad educativa del cuaderno para la que se hizo (o null si no dice). */
export const unidadDelPDC = (pdc) => pdc?.formato_salida?.unidad ?? null

/** Ni para el cuaderno ni para otro: de antes, de prueba o hecho sin cuaderno. */
export const esSuelto = (pdc) => !esParaOtro(pdc) && !esParaCuaderno(pdc)

/** ¿Entra solo al cuaderno de esta unidad? Uno sin unidad vale para cualquiera. */
export function esDeEsteCuaderno(pdc, unidad) {
  if (!esParaCuaderno(pdc)) return false
  const suya = unidadDelPDC(pdc)
  return !suya || !unidad || suya === unidad
}

/**
 * Las dos líneas de «Mis PDC»: 'cuaderno' (marcado o fijado en el cuaderno) u
 * 'otros' (para otra persona y sueltos).
 */
export const lineaDelPDC = (pdc, idsCuaderno = new Set()) =>
  esParaCuaderno(pdc) || idsCuaderno.has(String(pdc?.id)) ? 'cuaderno' : 'otros'

/**
 * El `formato_salida` con la marca de destino. «mios» (la respuesta «Para mis
 * cursos» de siempre) se guarda como 'cuaderno', con la unidad si se sabe.
 * Sin destino, la marca que había se quita: queda suelto.
 */
export function conDestino(formatoSalida, destino, unidad = null) {
  const { destino: _antes, unidad: _unidad, ...resto } = formatoSalida ?? {}
  if (destino === DESTINO_OTRO) return { ...resto, destino: DESTINO_OTRO }
  if (destino === DESTINO_CUADERNO || destino === 'mios')
    return { ...resto, destino: DESTINO_CUADERNO, ...(unidad ? { unidad } : {}) }
  return Object.keys(resto).length ? resto : null
}

/**
 * El destino con que «Elaborar PDC» guarda: 'mios' sólo si el borrador lo abrió
 * el cuaderno (o es la corrección de uno suyo); todo lo demás es libre, «para
 * otro», y nunca entra al cuaderno.
 */
export const destinoAlGuardar = (destino) => (destino === 'mios' ? 'mios' : DESTINO_OTRO)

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
  if (!esParaCuaderno(sugerido) || sugerido.deParalelo) return null
  return String(sugerido.created_at ?? '') > String(fijado.created_at ?? '') ? sugerido : null
}
