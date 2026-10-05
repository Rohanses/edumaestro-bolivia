import { useMemo, useState } from 'react'
import {
  criteriosDeColumna,
  objetivoIntegralDeColumna,
  rotacionSugerida,
  tablaIntegracion,
} from '../lib/multigradoDiferenciacion.js'
import { sugerirNucleos, evaluarNucleo } from '../lib/multigradoNucleo.js'
import { NUCLEOS_SUGERIDOS } from '../constants/multigrado.js'
import AdaptacionesCurriculares from './AdaptacionesCurriculares.jsx'
import Card from './ui/Card.jsx'
import Logo from './Logo.jsx'
import SelectorOrientacion from './SelectorOrientacion.jsx'
import Button from './ui/Button.jsx'
import Icono from './ui/Icono.jsx'
import SelectorTemasMultigrado from './SelectorTemasMultigrado.jsx'
import SugerenciasCampo from './SugerenciasCampo.jsx'
import CuantosTemas from './CuantosTemas.jsx'
import {
  PRODUCTOS_COMUNES,
  holisticoDesdeNucleo,
  sugeridosDe,
} from '../lib/multigradoSugerencias.js'

/**
 * Editor del PDC MULTIGRADO de Primaria.
 *
 * El orden de la pantalla es el de la decisión pedagógica, no el del documento:
 * primero el NÚCLEO COMÚN (sin él el plan sería la suma de varios monogrado),
 * luego el botón que arma todo, y recién después las tablas para revisar y
 * corregir lo generado.
 */
export default function EditorMultigrado({
  datos,
  pdc,
  columnas = [],
  ejes = [],
  observaciones = [],
  // Hasta que el maestro intenta avanzar, un campo vacío no es un error: es un
  // campo que todavía no llenó. Antes el editor abría con "Falta el núcleo
  // común" en rojo sin que hubiera podido escribir una letra, y eso se lee como
  // que la app está rota.
  intentado = false,
  armando = false,
  onChange,
  onArmar,
  onVolver,
  onGuardar,
  onDescargar,
  onVistaPrevia = null,
  orientacion = 'horizontal',
  onCambiarOrientacion = null,
  guardando = false,
  descargando = false,
  bloqueado = false,
  avisoCreditos = '',
  // Lo anotado en el cuaderno para los años de esta aula (sin nombres).
  necesidadesCuaderno = [],
  autoTraer = false,
  // Temas: el catálogo de cada área y año, y elegirlos (05-10-2026).
  catalogo = null,
  cargandoCatalogo = false,
  onTemas = null,
  // Los objetivos oficiales del catálogo para estos años y áreas.
  objetivosCatalogo = null,
  objetivoHolisticoBase = '',
  cuantos = 4,
  onCuantos = null,
}) {
  const [elegirTemas, setElegirTemas] = useState(null) // { area, anio }
  const [ejemplosAbiertos, setEjemplosAbiertos] = useState(false)
  // Sugerencias sacadas de los contenidos que el maestro YA tiene en el plan:
  // el núcleo es lo más difícil de inventar delante de un campo vacío, y la app
  // sabe qué temas comparten sus años.
  const sugerencias = useMemo(
    () => sugerirNucleos(pdc.areas ?? [], datos.anios ?? []),
    [pdc.areas, datos.anios],
  )
  const avisosNucleo = useMemo(
    () =>
      evaluarNucleo(
        pdc.nucleo ?? '',
        (pdc.areas ?? []).flatMap((a) =>
          Object.values(a.temasPorAnio ?? {})
            .flat()
            .map((t) => t?.titulo)
            .filter(Boolean),
        ),
      ),
    [pdc.nucleo, pdc.areas],
  )

  const set = (parcial) => onChange({ ...pdc, ...parcial })
  const temasDeColumna = (c) =>
    (pdc.areas ?? []).flatMap((a) => a.temasPorAnio?.[c.anios[c.anios.length - 1]] ?? [])
  const setColumna = (etiqueta, parcial) =>
    onChange({
      ...pdc,
      porColumna: {
        ...pdc.porColumna,
        [etiqueta]: { ...(pdc.porColumna?.[etiqueta] ?? {}), ...parcial },
      },
    })

  const hayPlan = Object.keys(pdc.porColumna ?? {}).length > 0
  const integracion = tablaIntegracion(pdc.areas ?? [], columnas, datos.semanas ?? 4)
  const rotacion = rotacionSugerida(columnas)
  const errores = intentado ? observaciones.filter((o) => o.tipo === 'error') : []
  const avisos = observaciones.filter((o) => o.tipo === 'aviso')

  /** Lleva el foco al campo que falta: el mensaje sin el campo obliga a buscarlo. */
  const irAlCampo = (o) => {
    if (!o.campo) return
    if (o.campo === 'mg-nucleo') setEjemplosAbiertos(true)
    const el = document.getElementById(o.campo)
    el?.scrollIntoView({ behavior: 'smooth', block: 'center' })
    el?.focus({ preventScroll: true })
  }

  const areaTexto =
    'w-full resize-y rounded-xl border border-border bg-surface p-3 text-sm leading-relaxed text-slate-800 placeholder:text-slate-400 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary'

  return (
    <div className="space-y-4">
      {/* Cabecera del aula */}
      <div className="rounded-2xl bg-primary p-4 text-white shadow-sm">
        <p className="text-xs font-semibold uppercase tracking-wide opacity-80">
          PDC N° {datos.num_pdc} · Multigrado
        </p>
        <h2 className="text-lg font-semibold leading-tight">
          {columnas.map((c) => c.etiqueta).join(' · ')}
        </h2>
        <p className="text-sm opacity-90">
          {datos.areas_iniciales.length} áreas · {datos.trimestre}° trimestre
        </p>
      </div>

      {/* 0. Los temas de cada año, ya propuestos: de ellos salen las
          sugerencias del núcleo, así que van antes. */}
      {onTemas && (
        <Card>
          <h3 className="mb-1 text-sm font-semibold text-slate-900">Temas de cada año</h3>
          <p className="mb-3 text-xs text-slate-500">
            Ya vienen los del catálogo para el PDC {datos.num_pdc} de este trimestre. Cámbialos si
            tu aula va por otro lado: de estos temas salen el plan y las sugerencias del núcleo.
          </p>
          {onCuantos && (
            <CuantosTemas
              valor={cuantos}
              onCambiar={onCuantos}
              className="mb-3 rounded-xl border border-border bg-surface p-2.5"
            />
          )}
          {cargandoCatalogo && !catalogo ? (
            <div className="flex items-center gap-2 text-xs text-slate-500">
              <Logo size={15} girando /> Trayendo los temas del catálogo…
            </div>
          ) : (
            <div className="space-y-3">
              {(pdc.areas ?? []).map((a) => (
                <div key={a.area}>
                  <p className="mb-1 text-xs font-semibold uppercase tracking-wide text-slate-500">
                    {a.area}
                  </p>
                  <ul className="space-y-1.5">
                    {[...(datos.anios ?? [])].sort().map((anio) => {
                      const temas = a.temasPorAnio?.[anio] ?? []
                      return (
                        <li
                          key={anio}
                          className="flex flex-wrap items-start gap-2 rounded-xl border border-border bg-surface p-2"
                        >
                          <span className="w-8 shrink-0 pt-0.5 text-sm font-semibold text-slate-700">
                            {anio}
                          </span>
                          <span className="min-w-0 flex-1 text-xs text-slate-700">
                            {temas.length ? (
                              temas.map((t) => t.titulo).join(' · ')
                            ) : (
                              <span className="italic text-slate-400">Sin temas del catálogo</span>
                            )}
                          </span>
                          <button
                            type="button"
                            onClick={() => setElegirTemas({ area: a.area, anio })}
                            className="shrink-0 rounded-lg border border-primary/40 px-2.5 py-1.5 text-xs font-semibold text-primary hover:bg-primary/10"
                          >
                            {temas.length ? 'Cambiar' : 'Elegir'}
                          </button>
                        </li>
                      )
                    })}
                  </ul>
                </div>
              ))}
            </div>
          )}
        </Card>
      )}

      {/* Fuera de la tarjeta: con su fondo de vidrio, la ventana quedaba atrapada adentro. */}
      {elegirTemas && (
        <SelectorTemasMultigrado
          abierto
          area={elegirTemas.area}
          anio={elegirTemas.anio}
          contenidos={catalogo?.[elegirTemas.area]?.[elegirTemas.anio] ?? []}
          elegidos={
            (pdc.areas ?? []).find((a) => a.area === elegirTemas.area)?.temasPorAnio?.[
              elegirTemas.anio
            ] ?? []
          }
          sugeridos={sugeridosDe(
            catalogo,
            elegirTemas.area,
            elegirTemas.anio,
            datos.num_pdc,
            cuantos,
          )}
          onGuardar={(temas) => {
            onTemas(elegirTemas.area, elegirTemas.anio, temas)
            setElegirTemas(null)
          }}
          onCerrar={() => setElegirTemas(null)}
        />
      )}

      {/* 1. Núcleo común: la decisión que hace que esto sea multigrado */}
      <Card>
        <label htmlFor="mg-nucleo" className="mb-1 block text-sm font-semibold text-slate-900">
          Núcleo común del plan <span className="text-danger">*</span>
          <span className="ml-1 text-xs font-normal text-slate-500">(obligatorio)</span>
        </label>
        {/* El Art. 5 de la RM 0001/2026 hace que el PDC sustituya y unifique la
            intencionalidad del PSP y del Plan de Convivencia: en multigrado ese
            peso lo carga este campo, así que la ayuda nombra lo comunitario y la
            convivencia, no sólo lo académico. */}
        <p className="mb-2 text-xs text-slate-500">
          El problema, la experiencia o el producto que viven TODOS los años. De aquí cuelga la
          diferenciación: cambia la demanda y la evidencia, no el tema. Elige algo de la vida de la
          comunidad: aquí se juega también lo sociocomunitario y la convivencia del curso.
        </p>
        <input
          id="mg-nucleo"
          aria-required="true"
          aria-invalid={intentado && !String(pdc.nucleo ?? '').trim() ? 'true' : undefined}
          value={pdc.nucleo ?? ''}
          onChange={(e) => set({ nucleo: e.target.value })}
          placeholder="Ej.: El agua que usamos: conocerla, medirla y cuidarla"
          className="w-full rounded-xl border border-border bg-surface p-3 text-sm text-slate-800 placeholder:text-slate-400 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
        />

        {/* Lo que la app puede responder sola: qué asunto comparten los años
            que atiende. Cada propuesta dice de dónde sale —en qué años y áreas
            aparece—, porque una sugerencia sin motivo es tan ciega como el
            campo vacío. */}
        {sugerencias.length > 0 && (
          <div className="mt-3 rounded-xl border border-primary/30 bg-primary/5 p-3">
            <p className="mb-2 text-xs font-semibold text-primary">
              Salen de tus propios contenidos:
            </p>
            <div className="flex flex-col gap-1.5">
              {sugerencias.map((s) => (
                <button
                  key={s.nucleo}
                  type="button"
                  onClick={() => set({ nucleo: s.nucleo, productoComun: s.producto ?? '' })}
                  className="rounded-lg border border-border bg-card px-2.5 py-1.5 text-left text-xs text-slate-700 transition-colors hover:border-primary/50 hover:bg-primary/10"
                >
                  {s.nucleo}
                  {s.producto && (
                    <span className="mt-0.5 block text-[11px] text-slate-600">
                      Producto: {s.producto}
                    </span>
                  )}
                  <span className="mt-0.5 block text-[11px] text-slate-500">{s.porque}</span>
                </button>
              ))}
            </div>
          </div>
        )}

        {/* Los reparos al núcleo escrito. Nunca bloquean: la app no puede
            decidir que la comunidad del maestro no vive eso, sólo advertir de
            los errores que se repiten en los PDC reales. */}
        {avisosNucleo.map((a, i) => (
          <p key={i} className="mt-2 flex items-start gap-1.5 text-xs text-amber-700">
            <span aria-hidden="true">ℹ</span>
            <span>{a.mensaje}</span>
          </p>
        ))}

        {/* Ejemplos: colapsados para no tapar el campo en el teléfono, y como
            filas de texto completo (no pastillas) porque son frases largas.
            Elegir uno sólo PRELLENA: el campo sigue siendo libre y editable. */}
        <button
          type="button"
          onClick={() => setEjemplosAbiertos((v) => !v)}
          aria-expanded={ejemplosAbiertos}
          className="mt-2 text-xs font-medium text-primary hover:underline"
        >
          {ejemplosAbiertos
            ? 'Ocultar ejemplos'
            : sugerencias.length > 0
              ? 'Ver más ejemplos'
              : '¿No sabes qué poner? Ver ejemplos'}
        </button>

        {ejemplosAbiertos && (
          <div className="mt-2 rounded-xl border border-border bg-surface p-3">
            <p className="mb-2 text-xs text-slate-500">
              <strong>Adáptalos a tu comunidad.</strong> Un núcleo copiado tal cual no describe a
              tus estudiantes: cámbiale el lugar, el producto o la situación.
            </p>
            {NUCLEOS_SUGERIDOS.map((grupo) => (
              <div key={grupo.categoria} className="mb-2 last:mb-0">
                <p className="mb-1 text-[11px] font-semibold uppercase tracking-wide text-slate-400">
                  {grupo.categoria}
                </p>
                <div className="flex flex-col gap-1">
                  {grupo.ejemplos.map((ej) => (
                    <button
                      key={ej}
                      type="button"
                      onClick={() => {
                        set({ nucleo: ej })
                        setEjemplosAbiertos(false)
                      }}
                      className="rounded-lg border border-border bg-card px-2.5 py-1.5 text-left text-xs text-slate-700 transition-colors hover:border-primary/50 hover:bg-primary/5"
                    >
                      {ej}
                    </button>
                  ))}
                </div>
              </div>
            ))}
          </div>
        )}

        {/* El producto común: lo que cada año aporta a un MISMO resultado. Es lo
            que impide que la diferenciación se convierta en tres trabajos
            distintos que no se juntan nunca (§7 de la referencia del PDC
            multigrado 2026). Opcional: si el maestro no lo pone, el plan sigue
            siendo válido. */}
        <label
          htmlFor="mg-producto"
          className="mb-1 mt-4 block text-sm font-semibold text-slate-900"
        >
          Producto común <span className="text-xs font-normal text-slate-500">(opcional)</span>
        </label>
        <p className="mb-2 text-xs text-slate-500">
          El resultado al que todos aportan, cada año con lo suyo: un mural, una feria, un mapa
          parlante. Es lo que hace que los tres años estén haciendo lo mismo aunque cada uno
          entregue algo distinto.
        </p>
        <input
          id="mg-producto"
          value={pdc.productoComun ?? ''}
          onChange={(e) => set({ productoComun: e.target.value })}
          placeholder="Ej.: Un mural con nuestros compromisos para cuidar el agua"
          className="w-full rounded-xl border border-border bg-surface p-3 text-sm text-slate-800 placeholder:text-slate-400 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
        />
        <SugerenciasCampo
          opciones={[
            ...sugerencias
              .filter((s) => s.producto)
              .map((s) => ({ texto: s.producto, detalle: `Va con «${s.nucleo}»` })),
            ...PRODUCTOS_COMUNES.map((texto) => ({ texto })),
          ]}
          onUsar={(texto) => set({ productoComun: texto })}
        />

        <p className="mb-1.5 mt-4 text-sm font-semibold text-slate-900">¿Por dónde diferencias?</p>
        <div className="flex flex-wrap gap-1.5">
          {ejes.map((e) => (
            <button
              key={e.id}
              type="button"
              aria-pressed={pdc.eje === e.id}
              onClick={() => set({ eje: e.id })}
              title={e.ejemplo}
              className={`rounded-full border px-3 py-1.5 text-xs font-medium transition-colors
                ${
                  pdc.eje === e.id
                    ? 'border-primary bg-primary text-white'
                    : 'border-border bg-card text-slate-600 hover:border-primary/50'
                }`}
            >
              {e.diferencia}
            </button>
          ))}
        </div>
        {ejes.find((e) => e.id === pdc.eje) && (
          <p className="mt-2 text-xs text-slate-500">
            Común: {ejes.find((e) => e.id === pdc.eje).comun}. Ejemplo:{' '}
            {ejes.find((e) => e.id === pdc.eje).ejemplo}
          </p>
        )}
      </Card>

      {/* 2. Armar */}
      <div className="rounded-2xl border border-border bg-card p-4 text-center">
        <Button onClick={onArmar} disabled={armando} size={hayPlan ? 'md' : 'lg'}>
          {armando ? (
            <>
              <Logo size={17} girando />
              Armando tu plan…
            </>
          ) : (
            <>
              <Icono nombre="rayo" />{' '}
              {hayPlan ? 'Volver a armar el plan' : 'Armar mi plan automáticamente'}
            </>
          )}
        </Button>
        <p className="mx-auto mt-2 max-w-lg text-xs text-slate-500">
          Con los temas de arriba redactamos el objetivo, los momentos y los criterios con la
          demanda que corresponde a cada año. Después ajustas lo que quieras: casi todos los campos
          traen sugerencias.
        </p>
      </div>

      {(errores.length > 0 || avisos.length > 0) && (
        <div className="rounded-2xl border border-border bg-card/70 p-3 text-sm">
          <ul className="space-y-1">
            {[...errores, ...avisos].map((o, i) => (
              <li
                key={i}
                className={`flex items-start gap-2 ${o.tipo === 'error' ? 'text-danger' : 'text-amber-600'}`}
              >
                <span aria-hidden="true">{o.tipo === 'error' ? '⚠' : 'ℹ'}</span>
                {o.campo ? (
                  <button
                    type="button"
                    onClick={() => irAlCampo(o)}
                    className="text-left underline decoration-dotted underline-offset-2 hover:opacity-80"
                  >
                    {o.mensaje} <span className="whitespace-nowrap">→ ir al campo</span>
                  </button>
                ) : (
                  <span>{o.mensaje}</span>
                )}
              </li>
            ))}
          </ul>
        </div>
      )}

      {/* 3. Objetivo holístico */}
      <Card>
        <label htmlFor="mg-holistico" className="mb-1 block text-sm font-semibold text-slate-900">
          Objetivo holístico
        </label>
        <textarea
          id="mg-holistico"
          rows={4}
          value={pdc.objetivoHolistico ?? ''}
          onChange={(e) => set({ objetivoHolistico: e.target.value })}
          className={areaTexto}
        />
        <SugerenciasCampo
          opciones={[
            pdc.nucleo?.trim()
              ? { texto: holisticoDesdeNucleo(pdc.nucleo), detalle: 'Armado desde tu núcleo común' }
              : null,
            ...(objetivosCatalogo?.holisticos ?? []).map((o) => ({
              texto: o.texto,
              detalle: `Oficial de ${o.area} · ${o.anio}`,
            })),
            objetivoHolisticoBase
              ? { texto: objetivoHolisticoBase, detalle: 'El de Primaria (general)' }
              : null,
          ].filter(Boolean)}
          onUsar={(texto) => set({ objetivoHolistico: texto })}
        />
      </Card>

      {/* 4. Integración de contenidos por años */}
      {hayPlan && (
        <Card>
          <h3 className="mb-2 text-sm font-semibold text-slate-900">
            Integración de contenidos por años
          </h3>
          <div className="overflow-x-auto">
            <table className="w-full min-w-[640px] border-collapse text-xs">
              <thead>
                <tr className="bg-surface text-slate-600">
                  <th className="border border-border p-2 text-left">Semana</th>
                  <th className="border border-border p-2 text-left">Área</th>
                  {columnas.map((c) => (
                    <th key={c.etiqueta} className="border border-border p-2 text-left">
                      {c.etiqueta}
                    </th>
                  ))}
                </tr>
              </thead>
              <tbody>
                {integracion.flatMap((s) =>
                  s.filas.map((f, i) => (
                    <tr key={`${s.semana}-${f.area}`}>
                      {i === 0 && (
                        <td
                          rowSpan={s.filas.length}
                          className="border border-border bg-surface p-2 font-medium text-slate-700"
                        >
                          Semana {s.semana}
                        </td>
                      )}
                      <td className="border border-border p-2 font-medium text-slate-700">
                        {f.area}
                      </td>
                      {columnas.map((c) => (
                        <td key={c.etiqueta} className="border border-border p-2 text-slate-600">
                          {f.porColumna[c.etiqueta] || (
                            <span className="italic text-slate-400">—</span>
                          )}
                        </td>
                      ))}
                    </tr>
                  )),
                )}
              </tbody>
            </table>
          </div>
          <p className="mt-2 text-xs text-slate-500">
            Un guion significa que el catálogo todavía no tiene contenido para esa área en ese año y
            trimestre. Puedes completarlo a mano en el documento.
          </p>
        </Card>
      )}

      {/* 5. Desarrollo por año: lo que el maestro revisa y corrige */}
      {columnas.map((c) => {
        const bloque = pdc.porColumna?.[c.etiqueta] ?? {}
        const id = `mg-${c.etiqueta.replace(/[^a-zA-Z0-9]/g, '')}`
        return (
          <Card key={c.etiqueta}>
            <h3 className="mb-2 text-sm font-semibold text-slate-900">{c.etiqueta}</h3>
            <div className="space-y-3">
              <div>
                <label
                  htmlFor={`${id}-obj`}
                  className="mb-1 block text-xs font-medium text-slate-600"
                >
                  Objetivo de aprendizaje
                </label>
                <textarea
                  id={`${id}-obj`}
                  rows={3}
                  value={bloque.objetivo ?? ''}
                  onChange={(e) => setColumna(c.etiqueta, { objetivo: e.target.value })}
                  placeholder="Se redacta al armar el plan; puedes reescribirlo."
                  className={areaTexto}
                />
                <SugerenciasCampo
                  opciones={[
                    {
                      texto: objetivoIntegralDeColumna(c, {
                        nucleo: pdc.nucleo,
                        temas: temasDeColumna(c),
                      }),
                      detalle: 'Con tu núcleo común y los temas de este año',
                    },
                    ...c.anios.flatMap((anio) =>
                      (objetivosCatalogo?.aprendizaje?.[anio] ?? []).map((o) => ({
                        texto: o.texto,
                        detalle: `Oficial de ${o.area} · ${anio}`,
                      })),
                    ),
                  ].filter((o) => o.texto && o.texto !== bloque.objetivo)}
                  onUsar={(texto) => setColumna(c.etiqueta, { objetivo: texto })}
                />
              </div>
              <div>
                <label
                  htmlFor={`${id}-mom`}
                  className="mb-1 block text-xs font-medium text-slate-600"
                >
                  Momentos del proceso formativo
                </label>
                <textarea
                  id={`${id}-mom`}
                  rows={6}
                  value={bloque.momentos ?? ''}
                  onChange={(e) => setColumna(c.etiqueta, { momentos: e.target.value })}
                  className={areaTexto}
                />
              </div>
              <div className="grid gap-3 sm:grid-cols-[1fr_120px]">
                <div>
                  <label
                    htmlFor={`${id}-rec`}
                    className="mb-1 block text-xs font-medium text-slate-600"
                  >
                    Recursos (uno por línea)
                  </label>
                  <textarea
                    id={`${id}-rec`}
                    rows={3}
                    value={(bloque.recursos ?? []).join('\n')}
                    onChange={(e) =>
                      setColumna(c.etiqueta, {
                        recursos: e.target.value.split('\n').filter((r) => r.trim()),
                      })
                    }
                    className={areaTexto}
                  />
                </div>
                <div>
                  <label
                    htmlFor={`${id}-per`}
                    className="mb-1 block text-xs font-medium text-slate-600"
                  >
                    Períodos
                  </label>
                  <input
                    id={`${id}-per`}
                    type="number"
                    min="0"
                    value={bloque.periodos ?? ''}
                    onChange={(e) => setColumna(c.etiqueta, { periodos: e.target.value })}
                    className="w-full rounded-xl border border-border bg-surface p-3 text-sm text-slate-800 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
                  />
                </div>
              </div>
              <div className="grid gap-2 sm:grid-cols-3">
                {['ser', 'saber', 'hacer'].map((dim) => (
                  <div key={dim}>
                    <label
                      htmlFor={`${id}-${dim}`}
                      className="mb-1 block text-xs font-medium uppercase text-slate-600"
                    >
                      {dim}
                    </label>
                    <textarea
                      id={`${id}-${dim}`}
                      rows={3}
                      value={bloque.criterios?.[dim] ?? ''}
                      onChange={(e) =>
                        setColumna(c.etiqueta, {
                          criterios: { ...(bloque.criterios ?? {}), [dim]: e.target.value },
                        })
                      }
                      className={areaTexto}
                    />
                    <SugerenciasCampo
                      titulo="Sugerencia"
                      opciones={[
                        { texto: criteriosDeColumna(c, temasDeColumna(c))?.[dim] ?? '' },
                      ].filter((o) => o.texto && o.texto !== bloque.criterios?.[dim])}
                      onUsar={(texto) =>
                        setColumna(c.etiqueta, {
                          criterios: { ...(bloque.criterios ?? {}), [dim]: texto },
                        })
                      }
                    />
                  </div>
                ))}
              </div>
            </div>
          </Card>
        )
      })}

      {/* 6. Rotación sugerida: no va al documento, es apoyo para dar la clase */}
      {hayPlan && rotacion.length > 0 && (
        <Card>
          <h3 className="mb-1 text-sm font-semibold text-slate-900">
            Rotación sugerida del bloque
          </h3>
          <p className="mb-2 text-xs text-slate-500">
            Referencia para dar la clase (no se incluye en el documento). Cada grupo recibe atención
            directa: ninguno queda todo el bloque en trabajo autónomo.
          </p>
          <ul className="space-y-1 text-xs text-slate-600">
            {rotacion.map((f, i) => (
              <li key={i} className="flex gap-2">
                <span className="w-20 shrink-0 font-medium text-slate-500">
                  {f.desde}–{f.hasta} min
                </span>
                <span>
                  <strong>{f.organizacion}.</strong> {f.accion}
                </span>
              </li>
            ))}
          </ul>
        </Card>
      )}

      {/* 7. Adaptaciones */}
      <AdaptacionesCurriculares
        valor={pdc.adaptaciones}
        onChange={(adaptaciones) => set({ adaptaciones })}
        desdeCuaderno={necesidadesCuaderno}
        autoTraer={autoTraer}
        contenidosDelPlan={(pdc.areas ?? []).flatMap((a) =>
          Object.values(a.temasPorAnio ?? {})
            .flat()
            .map((t) => ({ area: a.area, titulo: t?.titulo }))
            .filter((c) => c.titulo),
        )}
      />

      {avisoCreditos && <p className="text-center text-[11px] text-slate-500">{avisoCreditos}</p>}

      <div className="flex flex-wrap items-center justify-between gap-3">
        <button type="button" onClick={onVolver} className="text-sm text-primary hover:underline">
          ← Volver a los datos
        </button>
        <div className="flex flex-wrap items-center gap-2">
          {/* Sin vista previa en este nivel: la elección va junto a la descarga. */}
          {onCambiarOrientacion && (
            <SelectorOrientacion valor={orientacion} onCambiar={onCambiarOrientacion} />
          )}
          {onVistaPrevia && (
            <Button variant="secondary" onClick={onVistaPrevia}>
              <Icono nombre="ojo" /> Vista previa
            </Button>
          )}
          <Button variant="secondary" onClick={onGuardar} disabled={guardando}>
            <Icono nombre="guardar" /> {guardando ? 'Guardando…' : 'Guardar'}
          </Button>
          <Button onClick={onDescargar} disabled={descargando || bloqueado}>
            <Icono nombre="descargar" /> {descargando ? 'Generando…' : 'Descargar Word'}
          </Button>
        </div>
      </div>
    </div>
  )
}
