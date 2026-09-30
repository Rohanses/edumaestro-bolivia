import { useEffect, useState } from 'react'
import Modal from './ui/Modal.jsx'
import { TIPOS_NEE } from './AdaptacionesCurriculares.jsx'
import { fetchAdaptaciones } from '../lib/catalogoQueries.js'
import { subtiposDe } from '../lib/adaptacionesBanco.js'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'
import {
  ALCANCES,
  esDeAcceso,
  nombreNecesidad,
  ponerNee,
  quitarNee,
  resumenSeguimiento,
} from '../lib/neeCuaderno.js'
import { useToast } from './ui/Toast.jsx'

const sinTildes = (t) =>
  String(t ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toUpperCase()

/**
 * Anotar qué estudiantes de un curso tienen necesidades educativas.
 *
 * Se anota la necesidad por categoría (las de la RM 0001/2026) y los apoyos que
 * le sirven, nunca un diagnóstico clínico (ver lib/neeCuaderno.js). El tipo
 * sale del mismo banco que usan las adaptaciones del PDC, para que al traerlo
 * al PDC las barreras sugeridas coincidan.
 */
export default function EstudiantesNee({
  abierto,
  onCerrar,
  cursos = [],
  cursoInicial,
  nee = {},
  onNee,
}) {
  const [cursoId, setCursoId] = useState(cursoInicial ?? cursos[0]?.id ?? '')
  const [abiertoClave, setAbiertoClave] = useState(null)
  const [busqueda, setBusqueda] = useState('')
  const [banco, setBanco] = useState([])
  const { confirmar } = useToast()
  const curso = cursos.find((c) => c.id === cursoId) ?? cursos[0]

  useEffect(() => {
    let activo = true
    fetchAdaptaciones()
      .then((rows) => {
        if (activo) setBanco(rows ?? [])
      })
      .catch(() => {})
    return () => {
      activo = false
    }
  }, [])

  if (!curso) return null
  const delCurso = nee?.[curso.id] ?? {}
  const marcados = curso.students.filter((s) => delCurso[claveEstudiante(s, curso)]?.tipo).length
  const filtro = sinTildes(busqueda.trim())
  const visibles = curso.students
    .map((s, i) => ({ s, i, clave: claveEstudiante(s, curso) }))
    .filter(({ s }) => !filtro || sinTildes(s.name).includes(filtro))

  const cambiar = (clave, datos) => onNee(ponerNee(nee, { cursoId: curso.id, clave, datos }))

  const pie = (
    <div className="flex w-full items-center justify-between gap-2 text-xs text-slate-500">
      <span>
        {marcados
          ? `${marcados} ${marcados === 1 ? 'estudiante' : 'estudiantes'} con necesidades en ${curso.label}.`
          : 'Nadie marcado todavía en este curso.'}
      </span>
      <button
        type="button"
        onClick={onCerrar}
        className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary/90"
      >
        Listo
      </button>
    </div>
  )

  return (
    <Modal
      open={abierto}
      onClose={onCerrar}
      title="🧩 Estudiantes con necesidades educativas"
      size="lg"
      footer={pie}
    >
      <p className="text-xs text-slate-500">
        Anota la necesidad por su categoría y los apoyos que le sirven,{' '}
        <strong>no el diagnóstico médico</strong>. Es un dato sensible de un menor: queda en tu
        cuaderno y al PDC pasa sólo la necesidad, sin el nombre.
      </p>
      <div className="mt-3 flex flex-wrap gap-2">
        <select
          aria-label="Curso"
          value={curso.id}
          onChange={(event) => {
            setCursoId(event.target.value)
            setAbiertoClave(null)
          }}
          className="rounded-lg border border-slate-300 bg-card px-3 py-1.5 text-sm font-semibold"
        >
          {cursos.map((c) => (
            <option key={c.id} value={c.id}>
              {c.label}
            </option>
          ))}
        </select>
        <input
          type="search"
          aria-label="Buscar estudiante"
          placeholder="Buscar estudiante…"
          value={busqueda}
          onChange={(event) => setBusqueda(event.target.value)}
          className="min-w-0 flex-1 rounded-lg border border-slate-300 bg-card px-3 py-1.5 text-sm"
        />
      </div>

      <ul className="mt-3 divide-y divide-border rounded-xl border border-border">
        {visibles.map(({ s, i, clave }) => {
          const n = delCurso[clave]
          const abierta = abiertoClave === clave
          const subtipos = n?.tipo ? subtiposDe(banco, n.tipo) : []
          const seg = resumenSeguimiento(n)
          return (
            <li key={clave} className={n?.tipo ? 'bg-primary/5' : ''}>
              <button
                type="button"
                aria-expanded={abierta}
                onClick={() => setAbiertoClave(abierta ? null : clave)}
                className="flex w-full items-center gap-2 px-3 py-2 text-left text-sm hover:bg-primary/5"
              >
                <span className="w-6 text-xs text-slate-400">{i + 1}</span>
                <span className="min-w-0 flex-1 truncate">{s.name}</span>
                {n?.tipo ? (
                  <span className="shrink-0 rounded-full bg-primary/15 px-2 py-0.5 text-xs font-medium text-primary">
                    {nombreNecesidad(n)}
                    {esDeAcceso(n) ? ' · acceso' : ''}
                  </span>
                ) : (
                  <span className="shrink-0 text-xs text-slate-400">
                    {abierta ? 'Cerrar' : 'Marcar'}
                  </span>
                )}
              </button>
              {abierta ? (
                <div className="space-y-2 px-3 pb-3 pl-11">
                  <div className="flex flex-wrap gap-1.5">
                    {TIPOS_NEE.map((t) => (
                      <button
                        key={t}
                        type="button"
                        aria-pressed={n?.tipo === t}
                        onClick={() =>
                          cambiar(clave, { tipo: t, subtipo: n?.tipo === t ? n.subtipo : '' })
                        }
                        className={`rounded-lg border px-2 py-1 text-xs font-medium ${
                          n?.tipo === t
                            ? 'border-primary bg-primary text-white'
                            : 'border-border bg-card text-slate-600 hover:border-primary/50'
                        }`}
                      >
                        {t}
                      </button>
                    ))}
                  </div>
                  {n?.tipo === 'Otro' ? (
                    <input
                      aria-label="Cuál necesidad"
                      placeholder="¿Cuál? Ej. Hospitalización prolongada"
                      value={n.tipoOtro ?? ''}
                      onChange={(event) => cambiar(clave, { tipoOtro: event.target.value })}
                      className="w-full rounded-lg border border-slate-300 bg-card px-3 py-1.5 text-sm"
                    />
                  ) : null}
                  {subtipos.length ? (
                    <select
                      aria-label="Tipo"
                      value={n.subtipo ?? ''}
                      onChange={(event) => cambiar(clave, { subtipo: event.target.value })}
                      className="w-full rounded-lg border border-slate-300 bg-card px-3 py-1.5 text-sm"
                    >
                      <option value="">¿De qué tipo? (para sugerir sus adaptaciones)</option>
                      {subtipos.map((st) => (
                        <option key={st} value={st}>
                          {st}
                        </option>
                      ))}
                    </select>
                  ) : null}
                  {n?.tipo ? (
                    <>
                      {/* Decide dónde va en el PDC: los de acceso, a la adaptación
                          de todo el curso; los significativos, a la tabla. */}
                      <div className="grid gap-1.5 sm:grid-cols-2">
                        {ALCANCES.map((a) => {
                          const elegido = (esDeAcceso(n) ? 'acceso' : 'significativa') === a.valor
                          return (
                            <button
                              key={a.valor}
                              type="button"
                              aria-pressed={elegido}
                              onClick={() => cambiar(clave, { alcance: a.valor })}
                              className={`rounded-lg border px-2 py-1.5 text-left text-xs ${
                                elegido
                                  ? 'border-primary bg-primary/10 text-slate-800'
                                  : 'border-border bg-card text-slate-600 hover:border-primary/50'
                              }`}
                            >
                              <span className="block font-semibold">
                                {elegido ? '✓ ' : ''}
                                {a.etiqueta}
                              </span>
                              <span className="block text-[11px] text-slate-500">{a.ayuda}</span>
                            </button>
                          )
                        })}
                      </div>
                      <textarea
                        aria-label="Apoyos que le sirven"
                        rows={2}
                        placeholder="Apoyos que le sirven (opcional). Ej. se sienta adelante, material en letra grande, más tiempo en las evaluaciones"
                        value={n.apoyo ?? ''}
                        onChange={(event) => cambiar(clave, { apoyo: event.target.value })}
                        className="w-full rounded-lg border border-slate-300 bg-card px-3 py-1.5 text-sm"
                      />
                      {seg.clases ? (
                        <p className="text-xs text-slate-500">
                          Seguimiento en {seg.clases} {seg.clases === 1 ? 'clase' : 'clases'}: ✓
                          funcionó {seg.bien} · ~ a medias {seg.medias} · ✗ no {seg.no}
                          {seg.ultima?.nota ? ` · Última: «${seg.ultima.nota}»` : ''}
                        </p>
                      ) : null}
                      <button
                        type="button"
                        onClick={async () => {
                          // Quitar la marca borra también su seguimiento clase a clase.
                          if (
                            seg.clases &&
                            !(await confirmar({
                              titulo: 'Quitar la marca',
                              mensaje: `Se borra también el seguimiento de ${s.name} (${seg.clases} clases anotadas).`,
                              textoConfirmar: 'Quitar',
                              peligro: true,
                            }))
                          )
                            return
                          onNee(quitarNee(nee, { cursoId: curso.id, clave }))
                          setAbiertoClave(null)
                        }}
                        className="text-xs font-medium text-danger hover:underline"
                      >
                        Quitar la marca
                      </button>
                    </>
                  ) : null}
                </div>
              ) : null}
            </li>
          )
        })}
      </ul>
    </Modal>
  )
}
