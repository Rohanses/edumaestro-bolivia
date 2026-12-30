import { useCarga } from '../../hooks/useCarga.js'
import Card from '../ui/Card.jsx'
import { misEstudiantes } from '../../lib/direccion/consultas.js'
import { nombreCurso } from '../../lib/direccion/reglas.js'
import { agruparPorCurso } from '../../lib/direccion/personal.js'

/**
 * «Mis cursos» del docente (datos por colegio, paso 4, 30-12-2026): sólo los
 * estudiantes de los cursos que le asignó la dirección. La base no le manda
 * nada más (direccion_mis_estudiantes): ni otros cursos ni el RUDE.
 */
export default function MisCursos({ ue, config }) {
  const { data, error } = useCarga(`direccion-mis-cursos:${ue.id}`, () => misEstudiantes(ue.id))
  if (error) return <p className="p-4 text-sm text-slate-600">{error.message}</p>
  if (!data) return <p className="p-4 text-sm text-slate-600">Cargando…</p>
  const grupos = agruparPorCurso(data, config.cursos)
  if (!grupos.length)
    return (
      <Card className="p-4 text-sm text-slate-600">
        Todavía no tienes cursos asignados. La dirección de {ue.nombre} te los asigna en «Personal».
      </Card>
    )
  return (
    <div className="space-y-4">
      {grupos.map((g) => (
        <Card key={`${g.curso?.id}-${g.area}`} className="p-4">
          <h3 className="font-semibold">
            {nombreCurso(g.curso)}
            {g.area ? ` · ${g.area}` : ''}
            <span className="ml-2 text-sm font-normal text-slate-500">
              {g.estudiantes.length} estudiantes
            </span>
          </h3>
          <ol className="mt-2 list-decimal pl-6 text-sm">
            {g.estudiantes.map((e) => (
              <li key={e.estudiante_id}>
                {e.apellidos} {e.nombres}
              </li>
            ))}
          </ol>
        </Card>
      ))}
    </div>
  )
}
