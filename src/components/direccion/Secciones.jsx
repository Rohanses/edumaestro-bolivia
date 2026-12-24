import { useMemo, useState } from 'react'
import { useCarga } from '../../hooks/useCarga.js'
import Button from '../ui/Button.jsx'
import Card from '../ui/Card.jsx'
import Input from '../ui/Input.jsx'
import { useToast } from '../ui/Toast.jsx'
import {
  altaEstudiantes,
  corregirAsistencia,
  crearCurso,
  crearGestion,
  guardarTurno,
  marcasEntre,
  reponerTarjeta,
} from '../../lib/direccion/consultas.js'
import {
  asistenciaDelDia,
  enBolivia,
  nombreCompleto,
  nombreCurso,
  panelDelDia,
  parsearLista,
} from '../../lib/direccion/reglas.js'
import { bajarCSV, diasHabiles, marcasCSV, reporteMensualCSV } from '../../lib/direccion/csv.js'

const hoyBolivia = () => enBolivia(new Date()).fecha
const select = 'w-full rounded-xl border border-border bg-card/70 px-3.5 py-2.5 text-sm'

export function PanelDia({ ue, puedeCorregir, datos }) {
  const { toast } = useToast()
  const [fecha, setFecha] = useState(hoyBolivia())
  const [version, setVersion] = useState(0)
  const [corrigiendo, setCorrigiendo] = useState(null)
  const { data, error } = useCarga(`direccion-dia:${ue.id}|${fecha}|${version}`, () =>
    marcasEntre(ue.id, fecha, fecha),
  )
  const filas = useMemo(
    () =>
      data &&
      asistenciaDelDia({ estudiantes: datos.estudiantes, ...data, turnoDe: datos.turnoDe, fecha }),
    [data, datos.estudiantes, datos.turnoDe, fecha],
  )
  const cargar = () => setVersion((v) => v + 1)

  const panel = filas ? panelDelDia(filas, datos.cursoDe) : null

  async function guardarCorreccion(e) {
    e.preventDefault()
    const f = new FormData(e.currentTarget)
    try {
      await corregirAsistencia(ue.id, {
        estudiante_id: corrigiendo.estudiante.id,
        fecha,
        estado: f.get('estado'),
        motivo: String(f.get('motivo')).trim(),
      })
      toast('Corrección guardada')
      setCorrigiendo(null)
      cargar()
    } catch (err) {
      toast(err.message, 'error')
    }
  }

  return (
    <div className="space-y-4">
      <Input label="Día" type="date" value={fecha} onChange={(e) => setFecha(e.target.value)} />
      {error && <p className="text-danger text-sm">{error.message}</p>}
      {panel && (
        <>
          <Card className="p-4 overflow-x-auto">
            <table className="w-full text-sm">
              <thead>
                <tr className="text-left text-slate-500">
                  <th className="py-1">Curso</th>
                  <th>Presentes</th>
                  <th>Atrasos</th>
                  <th>Faltas</th>
                  <th>Licencias</th>
                </tr>
              </thead>
              <tbody>
                {panel.cursos.map((c) => (
                  <tr key={c.curso} className="border-t border-border">
                    <td className="py-1.5">{c.curso}</td>
                    <td>{c.presente}</td>
                    <td>{c.atraso}</td>
                    <td className={c.falta ? 'text-danger font-semibold' : ''}>{c.falta}</td>
                    <td>{c.licencia}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </Card>
          <Card className="p-4">
            <h3 className="font-semibold mb-2">
              Faltan y no tienen licencia ({panel.ausentes.length})
            </h3>
            <p className="text-xs text-slate-500 mb-2">Para llamar a la familia.</p>
            <ul className="divide-y divide-border">
              {panel.ausentes.map((a) => (
                <li key={a.estudiante.id} className="py-2 flex items-center justify-between gap-2">
                  <span>
                    {nombreCompleto(a.estudiante)}{' '}
                    <span className="text-xs text-slate-500">· {a.curso}</span>
                  </span>
                  {puedeCorregir && (
                    <Button size="sm" variant="ghost" onClick={() => setCorrigiendo(a)}>
                      Corregir
                    </Button>
                  )}
                </li>
              ))}
            </ul>
          </Card>
        </>
      )}
      {corrigiendo && (
        <Card className="p-4">
          <form onSubmit={guardarCorreccion} className="space-y-3">
            <p className="font-semibold">Corregir a {nombreCompleto(corrigiendo.estudiante)}</p>
            <label className="block text-sm" htmlFor="estado-corr">
              Queda como
            </label>
            <select id="estado-corr" name="estado" className={select} defaultValue="presente">
              <option value="presente">Presente</option>
              <option value="atraso">Atraso</option>
              <option value="falta">Falta</option>
              <option value="licencia">Licencia</option>
            </select>
            <Input
              name="motivo"
              label="Motivo (queda anotado quién lo cambió)"
              required
              minLength={3}
              maxLength={200}
            />
            <div className="flex gap-2">
              <Button type="submit">Guardar</Button>
              <Button type="button" variant="secondary" onClick={() => setCorrigiendo(null)}>
                Cancelar
              </Button>
            </div>
          </form>
        </Card>
      )}
    </div>
  )
}

export function Estudiantes({ ue, config, datos, onCarnets }) {
  const { toast } = useToast()
  const [cursoId, setCursoId] = useState(config.cursos[0]?.id ?? '')
  const [texto, setTexto] = useState('')
  const [guardando, setGuardando] = useState(false)
  const lista = parsearLista(texto)
  const delCurso = datos.estudiantes.filter((e) => e.curso_id === cursoId)

  async function alta() {
    setGuardando(true)
    try {
      await altaEstudiantes(ue.id, cursoId, lista.filas)
      toast(`${lista.filas.length} estudiantes agregados, cada uno con su carnet`)
      setTexto('')
      datos.recargar()
    } catch (e) {
      toast(e.message, 'error')
    }
    setGuardando(false)
  }

  if (!config.cursos.length)
    return <p className="text-sm">Primero crea los cursos en Configuración.</p>
  return (
    <div className="space-y-4">
      <label className="block text-sm font-medium" htmlFor="curso-est">
        Curso
      </label>
      <select
        id="curso-est"
        className={select}
        value={cursoId}
        onChange={(e) => setCursoId(e.target.value)}
      >
        {config.cursos.map((c) => (
          <option key={c.id} value={c.id}>
            {nombreCurso(c)}
          </option>
        ))}
      </select>
      <Card className="p-4 space-y-2">
        <label className="block text-sm font-medium" htmlFor="pegar-lista">
          Pega la lista desde Excel: apellidos, nombres y RUDE (opcional), uno por fila
        </label>
        <textarea
          id="pegar-lista"
          rows={6}
          value={texto}
          onChange={(e) => setTexto(e.target.value)}
          className={select}
          placeholder={'Apellido Apellido; Nombre\nApellido Apellido; Nombre; 12345678'}
        />
        {lista.dudosas.length > 0 && (
          <p className="text-xs text-amber-700">
            {lista.dudosas.length} filas no se entienden y no se van a cargar:{' '}
            {lista.dudosas.slice(0, 3).join(' · ')}
          </p>
        )}
        <Button disabled={!lista.filas.length || !cursoId} loading={guardando} onClick={alta}>
          Agregar {lista.filas.length || ''} estudiantes
        </Button>
      </Card>
      <Card className="p-4">
        <div className="flex items-center justify-between mb-2">
          <h3 className="font-semibold">{delCurso.length} estudiantes</h3>
          <Button
            size="sm"
            variant="secondary"
            disabled={!delCurso.length}
            onClick={() => onCarnets(cursoId, delCurso)}
          >
            🪪 Imprimir carnets
          </Button>
        </div>
        <ul className="divide-y divide-border">
          {[...delCurso]
            .sort((a, b) => nombreCompleto(a).localeCompare(nombreCompleto(b), 'es'))
            .map((e) => (
              <li key={e.id} className="py-2 flex items-center justify-between gap-2 text-sm">
                <span>{nombreCompleto(e)}</span>
                <Button
                  size="sm"
                  variant="ghost"
                  onClick={async () => {
                    try {
                      await reponerTarjeta(ue.id, e.id, e.tarjeta?.id)
                      toast('Carnet anterior anulado. Imprime el nuevo.')
                      datos.recargar()
                    } catch (err) {
                      toast(err.message, 'error')
                    }
                  }}
                >
                  Perdió su carnet
                </Button>
              </li>
            ))}
        </ul>
      </Card>
    </div>
  )
}

export function Reportes({ ue, config, datos }) {
  const { toast } = useToast()
  const [mes, setMes] = useState(hoyBolivia().slice(0, 7))
  const [cursoId, setCursoId] = useState(config.cursos[0]?.id ?? '')

  async function mensual() {
    try {
      const dias = diasHabiles(mes)
      const { marcas, correcciones, licencias } = await marcasEntre(ue.id, dias[0], dias.at(-1))
      const estudiantes = datos.estudiantes.filter((e) => e.curso_id === cursoId)
      const filasPorDia = Object.fromEntries(
        dias.map((d) => [
          d,
          asistenciaDelDia({
            estudiantes,
            marcas,
            correcciones,
            licencias,
            turnoDe: datos.turnoDe,
            fecha: d,
          }),
        ]),
      )
      const curso = config.cursos.find((c) => c.id === cursoId)
      bajarCSV(
        `asistencia-${mes}-${nombreCurso(curso).replace(/[^\w]+/g, '-')}.csv`,
        reporteMensualCSV({ mes, estudiantes, filasPorDia, hoy: hoyBolivia() }),
      )
    } catch (e) {
      toast(e.message, 'error')
    }
  }

  async function marcasDelMes() {
    try {
      const dias = diasHabiles(mes)
      const { marcas } = await marcasEntre(ue.id, dias[0], dias.at(-1))
      const nombre = new Map(datos.estudiantes.map((e) => [e.id, nombreCompleto(e)]))
      bajarCSV(
        `marcas-${mes}.csv`,
        marcasCSV(marcas, (id) => nombre.get(id) ?? '(retirado)'),
      )
    } catch (e) {
      toast(e.message, 'error')
    }
  }

  return (
    <Card className="p-4 space-y-3">
      <Input label="Mes" type="month" value={mes} onChange={(e) => setMes(e.target.value)} />
      <label className="block text-sm font-medium" htmlFor="curso-rep">
        Curso
      </label>
      <select
        id="curso-rep"
        className={select}
        value={cursoId}
        onChange={(e) => setCursoId(e.target.value)}
      >
        {config.cursos.map((c) => (
          <option key={c.id} value={c.id}>
            {nombreCurso(c)}
          </option>
        ))}
      </select>
      <div className="flex flex-wrap gap-2">
        <Button onClick={mensual} disabled={!cursoId}>
          Cuadro del mes (Excel, CSV)
        </Button>
        <Button variant="secondary" onClick={marcasDelMes}>
          Todas las marcas del mes
        </Button>
      </div>
      <p className="text-xs text-slate-500">
        Se abren en Excel. P presente, A atraso, F falta, L licencia.
      </p>
    </Card>
  )
}

const TURNOS = ['Mañana', 'Tarde', 'Noche']

export function Configuracion({ ue, config, recargar }) {
  const { toast } = useToast()
  const intentar = (f) => async (e) => {
    e.preventDefault()
    try {
      await f(new FormData(e.currentTarget))
      toast('Guardado')
      recargar()
    } catch (err) {
      toast(err.message, 'error')
    }
  }
  if (!config.gestion) {
    return (
      <Card className="p-4">
        <form
          className="space-y-3"
          onSubmit={intentar((f) => crearGestion(ue.id, Number(f.get('anio'))))}
        >
          <Input
            name="anio"
            type="number"
            label="Gestión escolar"
            defaultValue={new Date().getFullYear() + 1}
            required
          />
          <Button type="submit">Crear gestión</Button>
        </form>
      </Card>
    )
  }
  return (
    <div className="space-y-4">
      <Card className="p-4 space-y-3">
        <h3 className="font-semibold">Turnos · gestión {config.gestion.anio}</h3>
        {TURNOS.map((nombre) => {
          const t = config.turnos.find((x) => x.nombre === nombre)
          return (
            <form
              key={nombre}
              className="grid grid-cols-4 gap-2 items-end"
              onSubmit={intentar((f) =>
                guardarTurno(ue.id, {
                  nombre,
                  hora_entrada: f.get('entrada'),
                  tolerancia_min: Number(f.get('tolerancia')),
                  hora_salida: f.get('salida') || null,
                }),
              )}
            >
              <span className="text-sm font-medium pb-3">{nombre}</span>
              <Input
                name="entrada"
                type="time"
                label="Entrada"
                defaultValue={t?.hora_entrada?.slice(0, 5)}
                required
              />
              <Input
                name="tolerancia"
                type="number"
                min={0}
                max={60}
                label="Tolerancia (min)"
                defaultValue={t?.tolerancia_min ?? 5}
              />
              <Button type="submit" size="sm" variant="secondary">
                Guardar
              </Button>
              <input type="hidden" name="salida" value={t?.hora_salida ?? ''} />
            </form>
          )
        })}
      </Card>
      <Card className="p-4">
        <h3 className="font-semibold mb-2">Cursos</h3>
        <ul className="text-sm mb-3">
          {config.cursos.map((c) => (
            <li key={c.id}>
              {nombreCurso(c)} · Turno{' '}
              {config.turnos.find((t) => t.id === c.turno_id)?.nombre ?? '—'}
            </li>
          ))}
        </ul>
        <form
          className="grid grid-cols-2 sm:grid-cols-5 gap-2 items-end"
          onSubmit={intentar((f) =>
            crearCurso(ue.id, {
              gestion_id: config.gestion.id,
              nivel: f.get('nivel'),
              grado: Number(f.get('grado')),
              paralelo: String(f.get('paralelo')).trim().toUpperCase(),
              turno_id: f.get('turno') || null,
            }),
          )}
        >
          <select name="nivel" className={select} aria-label="Nivel">
            <option>Inicial</option>
            <option>Primaria</option>
            <option>Secundaria</option>
          </select>
          <select name="grado" className={select} aria-label="Grado">
            {[1, 2, 3, 4, 5, 6].map((g) => (
              <option key={g} value={g}>
                {g}.°
              </option>
            ))}
          </select>
          <input
            name="paralelo"
            placeholder="Paralelo (A)"
            className={select}
            maxLength={3}
            aria-label="Paralelo"
          />
          <select name="turno" className={select} aria-label="Turno">
            {config.turnos.map((t) => (
              <option key={t.id} value={t.id}>
                {t.nombre}
              </option>
            ))}
          </select>
          <Button type="submit" size="sm">
            Agregar curso
          </Button>
        </form>
      </Card>
    </div>
  )
}
