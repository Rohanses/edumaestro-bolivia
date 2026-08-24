/**
 * Miniatura de un formato de PDC: la tabla vacía, con sus columnas reales.
 *
 * Por qué se dibuja y no es una imagen: una captura del formato vacío se
 * desactualiza en cuanto alguien toca una columna, y nadie se acuerda de
 * regenerarla. Aquí las columnas salen de `FORMATOS_PDC`, la misma fuente que
 * usa el generador del .docx, así que la miniatura no puede mentir.
 *
 * Los anchos son porcentajes relativos tomados del documento real, para que la
 * proporción entre columnas se parezca a lo que el maestro va a recibir.
 */
export default function MiniaturaFormato({ formato, seleccionado = false }) {
  const { columnas } = formato
  const total = columnas.reduce((s, c) => s + c.ancho, 0)

  return (
    <div
      aria-hidden="true"
      className={`overflow-hidden rounded-lg border bg-white p-1.5 transition-colors ${
        seleccionado ? 'border-primary' : 'border-border'
      }`}
    >
      {/* Encabezado del documento: el título y los datos referenciales. */}
      <div className="mb-1 h-1 w-1/2 rounded-sm bg-slate-300" />
      <div className="mb-1.5 grid grid-cols-4 gap-[2px]">
        {Array.from({ length: 8 }, (_, i) => (
          <div key={i} className="h-[3px] rounded-sm bg-slate-100" />
        ))}
      </div>

      {/* La tabla: fila de encabezados con los nombres reales + 4 semanas. */}
      <div className="flex gap-[1px]">
        {columnas.map((c) => (
          <div key={c.etiqueta} style={{ width: `${(c.ancho / total) * 100}%` }}>
            <div
              className={`flex h-4 items-center justify-center rounded-sm px-[1px] text-center text-[4px] font-semibold leading-[1.1] ${
                c.destacada ? 'bg-primary/20 text-primary' : 'bg-slate-200 text-slate-600'
              }`}
            >
              <span className="line-clamp-2">{c.etiqueta}</span>
            </div>
            {/* Una celda por semana. La columna fusionada se dibuja como un
                bloque alto: es lo que se ve en el documento (rowSpan). */}
            {c.fusionada ? (
              <div className="mt-[1px] h-[27px] rounded-sm bg-slate-50 ring-[0.5px] ring-slate-200" />
            ) : (
              Array.from({ length: 4 }, (_, f) => (
                <div
                  key={f}
                  className="mt-[1px] h-[6px] rounded-sm bg-slate-50 ring-[0.5px] ring-slate-200"
                />
              ))
            )}
          </div>
        ))}
      </div>

      {/* Franja de adaptaciones curriculares: va a lo ancho, bajo la tabla. */}
      <div className="mt-[2px] h-[4px] rounded-sm bg-slate-100" />
    </div>
  )
}
