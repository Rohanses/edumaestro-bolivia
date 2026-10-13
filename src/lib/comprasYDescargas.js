// Sin importar supabase: así lo prueba vitest en Node 20 (ver CLAUDE.md).

/**
 * Lo que se descarga, agrupado por los dos productos que importan: los planes
 * de clase y el Cuaderno pedagógico. Cada `evento` es el que manda `track()`
 * en la pantalla que genera el archivo.
 */
export const PRODUCTOS = [
  {
    grupo: 'Planes de clase',
    items: [
      { evento: 'docx_descargado', nombre: 'PDC en Word' },
      { evento: 'docx_descargado_historial', nombre: 'PDC vuelto a bajar desde Mis PDC' },
      { evento: 'evaluacion_descargada', nombre: 'Evaluación o materiales del PDC' },
      { evento: 'docx_multigrado_descargado', nombre: 'PDC multigrado' },
      { evento: 'docx_modular_descargado', nombre: 'PDC modular (CEA)' },
      { evento: 'cea_semestral_descargado', nombre: 'Plan semestral CEA' },
      { evento: 'docx_especial_descargado', nombre: 'PDC de Educación Especial' },
      { evento: 'ficha_descargada', nombre: 'Fichas de la Biblioteca' },
    ],
  },
  {
    grupo: 'Cuaderno pedagógico',
    items: [
      { evento: 'cuaderno_exportado', nombre: 'Registro pedagógico (Excel)' },
      { evento: 'docx_descargado_cuaderno', nombre: 'PDC bajado desde el Cuaderno' },
      { evento: 'hoy_descargado', nombre: 'Lo de hoy (clase del día)' },
      { evento: 'cuadernillo_descargado', nombre: 'Cuadernillo del mes' },
      { evento: 'cuaderno_credenciales', nombre: 'Credenciales QR' },
      { evento: 'logros_descargados', nombre: 'Logros de los estudiantes' },
      { evento: 'cierre_pdc_descargado', nombre: 'Evaluación de cierre del PDC' },
      { evento: 'demostracion_descargada', nombre: 'Demostración de proyecto' },
      { evento: 'autoevaluacion_fichas', nombre: 'Fichas de autoevaluación' },
      { evento: 'autoevaluacion_registro', nombre: 'Registro de autoevaluación' },
      { evento: 'nee_lista_descargada', nombre: 'Lista de adaptaciones (NEE)' },
    ],
  },
]

export const EVENTOS_DESCARGA = PRODUCTOS.flatMap((g) => g.items.map((i) => i.evento))

/**
 * Cuántos bolivianos fue una venta directa. El libro de créditos sólo guarda
 * los créditos y el motivo («Venta directa · Completo x2»), así que el monto
 * se reconstruye con el precio del paquete. Las primeras, sin paquete en el
 * motivo, eran de 20 créditos: el paquete que da esos créditos.
 */
export function bsDeVentaDirecta(mov, paquetes) {
  const motivo = mov?.motivo ?? ''
  const veces = Number(motivo.match(/\bx(\d+)\b/)?.[1] ?? 1)
  const porNombre = paquetes.find((p) => p.nombre && motivo.includes(p.nombre))
  if (porNombre) return { bs: Number(porNombre.precio) * veces, paquete: porNombre.nombre }
  const cant = Number(mov?.cantidad ?? 0)
  const porCreditos =
    paquetes.find((p) => Number(p.creditos) === cant) ??
    paquetes.find((p) => Number(p.creditos) > 0 && cant % Number(p.creditos) === 0)
  if (porCreditos) {
    const n = cant / Number(porCreditos.creditos)
    return { bs: Number(porCreditos.precio) * n, paquete: porCreditos.nombre }
  }
  return { bs: 0, paquete: 'Venta directa' }
}

/**
 * Todas las compras en una sola lista, de la más nueva a la más vieja: las
 * pagadas con QR (comprobante aprobado) y las vendidas a mano desde el panel
 * (por WhatsApp). Antes el tablero de ventas sólo veía las primeras.
 */
export function unirCompras(comprobantes = [], directas = [], paquetes = []) {
  const nombreDe = (clave) => paquetes.find((p) => p.clave === clave)?.nombre
  const qr = comprobantes.map((c) => ({
    id: `qr-${c.id}`,
    user_id: c.user_id,
    fecha: c.created_at,
    bs: Number(c.monto ?? 0),
    paquete: nombreDe(c.paquete_clave) ?? 'Paquete anterior',
    via: 'QR',
  }))
  const aMano = directas.map((m) => {
    const { bs, paquete } = bsDeVentaDirecta(m, paquetes)
    return {
      id: `vd-${m.id}`,
      user_id: m.user_id,
      fecha: m.created_at,
      bs,
      paquete,
      via: 'Directa',
    }
  })
  return [...qr, ...aMano].sort((a, b) => String(b.fecha).localeCompare(String(a.fecha)))
}

const claveMes = (iso) => String(iso).slice(0, 7)

/** Los números de cabecera: total, este mes contra el anterior y quién vuelve a comprar. */
export function resumirCompras(compras, ahora = new Date()) {
  const mes = ahora.toISOString().slice(0, 7)
  const previo = new Date(Date.UTC(ahora.getUTCFullYear(), ahora.getUTCMonth() - 1, 1))
    .toISOString()
    .slice(0, 7)
  const porPersona = new Map()
  let bsTotal = 0
  let bsMes = 0
  let bsPrevio = 0
  let nMes = 0
  for (const c of compras) {
    bsTotal += c.bs
    porPersona.set(c.user_id, (porPersona.get(c.user_id) ?? 0) + 1)
    if (claveMes(c.fecha) === mes) {
      bsMes += c.bs
      nMes += 1
    } else if (claveMes(c.fecha) === previo) bsPrevio += c.bs
  }
  const porPaquete = {}
  const porVia = {}
  for (const c of compras) {
    porPaquete[c.paquete] = porPaquete[c.paquete] ?? { n: 0, bs: 0 }
    porPaquete[c.paquete].n += 1
    porPaquete[c.paquete].bs += c.bs
    porVia[c.via] = porVia[c.via] ?? { n: 0, bs: 0 }
    porVia[c.via].n += 1
    porVia[c.via].bs += c.bs
  }
  return {
    bsTotal,
    n: compras.length,
    compradores: porPersona.size,
    recompradores: [...porPersona.values()].filter((n) => n > 1).length,
    ticket: compras.length ? Math.round(bsTotal / compras.length) : 0,
    bsMes,
    bsPrevio,
    nMes,
    porPaquete: Object.entries(porPaquete)
      .map(([paquete, v]) => ({ paquete, ...v }))
      .sort((a, b) => b.bs - a.bs),
    porVia,
  }
}

/**
 * Descargas de los últimos días por producto: cuántas veces y cuántos
 * maestros distintos. Lo segundo es lo que dice si un producto tiene
 * público; lo primero puede ser una sola persona bajando cuarenta veces.
 */
export function contarDescargas(eventos = []) {
  const veces = {}
  const personas = {}
  for (const e of eventos) {
    veces[e.evento] = (veces[e.evento] ?? 0) + 1
    if (e.user_id) (personas[e.evento] ??= new Set()).add(e.user_id)
  }
  return PRODUCTOS.map((g) => {
    const items = g.items.map((i) => ({
      ...i,
      veces: veces[i.evento] ?? 0,
      personas: personas[i.evento]?.size ?? 0,
    }))
    const todos = new Set()
    for (const i of g.items) for (const u of personas[i.evento] ?? []) todos.add(u)
    return {
      grupo: g.grupo,
      items: items.sort((a, b) => b.veces - a.veces),
      veces: items.reduce((t, i) => t + i.veces, 0),
      personas: todos.size,
    }
  })
}
