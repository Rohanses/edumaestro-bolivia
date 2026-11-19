// Interruptor del Espacio familia. Con `true` las familias ven «Estamos
// preparando novedades» y solo el administrador entra. Para reabrir: `false`
// y publicar. No toca la base de datos ni borra nada.
export const ESPACIO_FAMILIA_CERRADO = false

export const puedeEntrarAFamilia = (profile) =>
  !ESPACIO_FAMILIA_CERRADO || profile?.rol === 'admin'
