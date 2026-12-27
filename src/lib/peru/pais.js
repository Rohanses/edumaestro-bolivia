/**
 * País del documento (27-12-2026). PDCFaster nació para Bolivia; Perú entra como
 * prueba piloto (sesión de aprendizaje de Primaria, CNEB, Comunicación y
 * Matemática).
 *
 * POR QUÉ está cerrado: el dueño pidió construir sin abrirlo al público de Perú,
 * sin cobrar y sin tocar la base hasta que él lo apruebe. Mientras
 * `PERU_ABIERTO` sea false, sólo el administrador ve la opción y la ruta; un
 * maestro boliviano no nota nada. Abrirlo es cambiar esta constante en un PR
 * aparte, con el «sí» del dueño.
 */
export const PERU_ABIERTO = false

export const PAISES = [
  { id: 'bolivia', nombre: 'Bolivia', bandera: '🇧🇴', documento: 'PDC', ruta: '/nuevo-pdc' },
  {
    id: 'peru',
    nombre: 'Perú',
    bandera: '🇵🇪',
    documento: 'Sesión de aprendizaje',
    ruta: '/peru/sesion',
  },
]

/** ¿Esta cuenta puede ver lo de Perú? El administrador siempre, para probarlo. */
export function puedeVerPeru(profile, abierto = PERU_ABIERTO) {
  if (abierto) return true
  return profile?.rol === 'admin'
}

/** Países que esta cuenta puede elegir al crear un documento. */
export function paisesDisponibles(profile, abierto = PERU_ABIERTO) {
  return PAISES.filter((p) => p.id === 'bolivia' || puedeVerPeru(profile, abierto))
}
