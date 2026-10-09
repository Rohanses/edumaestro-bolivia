/**
 * Sólo los PDC del maestro que tiene la sesión abierta.
 *
 * POR QUÉ (09-10-2026): la política `admin_lee_pdcs` deja que un admin LEA los
 * PDC de todos los maestros (para el panel de administración), y el historial
 * se pedía sin filtrar por dueño. A la cuenta admin le llegaban 1332 PDC, 125
 * suyos: el cuaderno conectaba a sus cursos PDC de otros docentes y, al querer
 * actualizarlos, la base respondía «Cannot coerce the result to a single JSON
 * object» (la política de UPDATE sólo deja los propios).
 *
 * Una fila sin `user_id` se deja pasar: es un respaldo viejo del propio equipo.
 */
export function soloPropios(pdcs = [], userId) {
  if (!userId) return pdcs
  return pdcs.filter((p) => !p?.user_id || p.user_id === userId)
}
