import { useEffect, useMemo } from 'react'

/** Las URL para mostrar fotos guardadas; se liberan al cerrar. */
export function useUrlsDeFotos(fotos) {
  const urls = useMemo(
    () =>
      Object.fromEntries(
        (fotos ?? []).map((f) => [f.id, f.blob instanceof Blob ? URL.createObjectURL(f.blob) : '']),
      ),
    [fotos],
  )
  useEffect(() => () => Object.values(urls).forEach((u) => u && URL.revokeObjectURL(u)), [urls])
  return urls
}
