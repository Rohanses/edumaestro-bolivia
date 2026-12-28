import LegalLayout, { Seccion } from '../components/LegalLayout.jsx'
import { LEGAL } from '../constants/legal.js'

// BORRADOR de Política de Privacidad para Bolivia. A mi corte de conocimiento,
// Bolivia no contaba con una ley integral de protección de datos; la protección
// deriva de la CPE (Arts. 21 y 130 — autodeterminación informática / habeas
// data) y normas sectoriales (Ley 164 y su Reglamento DS 1793). Revisar y
// ajustar si existe legislación más reciente.
export default function Privacidad() {
  return (
    <LegalLayout titulo="Política de Privacidad">
      <p>
        Esta Política explica qué datos personales trata <strong>{LEGAL.empresa}</strong>{' '}
        (“nosotros”) a través de <strong>{LEGAL.sitio}</strong> (el “Servicio”), con qué finalidad y
        qué derechos le asisten. Tratamos sus datos respetando el derecho a la privacidad y a la
        autodeterminación informática reconocidos en la Constitución Política del Estado (Arts. 21 y
        130).
      </p>

      <Seccion titulo="1. Responsable del tratamiento">
        <p>
          {LEGAL.empresa}. Contacto para asuntos de datos personales:{' '}
          <strong>{LEGAL.contacto}</strong>.
        </p>
      </Seccion>

      <Seccion titulo="2. Datos que recolectamos">
        <ul className="list-disc space-y-1 pl-5">
          <li>
            <strong>Datos de cuenta:</strong> nombre completo y correo electrónico (obligatorios);
            distrito educativo y unidad educativa (opcionales).
          </li>
          <li>
            <strong>Datos de uso del Servicio:</strong> los PDC que usted crea y guarda.
          </li>
          <li>
            <strong>Recargas de créditos:</strong> la cantidad de paquetes solicitados y la imagen
            del comprobante de pago que usted sube para su verificación. El pago se realiza fuera de
            la aplicación (QR bancario): no procesamos pagos en línea ni almacenamos datos de
            tarjetas o cuentas bancarias.
          </li>
          <li>
            <strong>Cuaderno pedagógico (opcional):</strong> la lista de su curso —nombres, RUDE,
            C.I. y fecha de nacimiento, según lo que traiga la nómina que usted cargue—, su horario,
            las asistencias que registre y la configuración de su cuaderno. Esta información{' '}
            <strong>se guarda en su cuenta</strong> para que pueda abrir su cuaderno desde cualquier
            dispositivo. La primera vez que ocurre se lo avisamos, y puede{' '}
            <strong>desactivarlo en el propio cuaderno</strong> («Mi cuaderno va con mi cuenta»): en
            ese caso permanece únicamente en el navegador de su equipo.
          </li>
          <li>
            <strong>Espacio de familias y CHISPA (opcional):</strong> la cuenta es siempre de la
            madre, el padre o el tutor; las niñas y los niños no tienen cuenta propia. Por cada hija
            o hijo guardamos el apodo que usted elija (no hace falta el nombre real), el nivel, el
            grado, el paralelo, el departamento, el municipio y la unidad educativa, y el avance en
            los juegos (resultados, medallas y chispas). No pedimos correo, teléfono, foto ni
            ubicación de la niña o el niño, no mostramos publicidad y no compartimos estos datos con
            terceros.
          </li>
          <li>
            <strong>Micrófono en la lectura en voz alta (opcional):</strong> si usted toca «Empezar
            y que el celular escuche», el servicio de reconocimiento de voz del propio celular o
            navegador (en Android, el de Google) convierte en texto lo que la niña o el niño lee,
            para marcar las palabras leídas. {LEGAL.empresa} no graba ni guarda la voz ni ese texto:
            sólo queda el resultado (palabras por minuto y palabras bien leídas). Sin ese botón, el
            micrófono no se usa.
          </li>
          <li>
            <strong>Datos técnicos mínimos:</strong> los necesarios para mantener su sesión
            iniciada.
          </li>
        </ul>
        <p>
          El Servicio está dirigido a docentes y, en el espacio de familias, a madres, padres y
          tutores. <strong>No recolectamos datos de estudiantes por nuestra cuenta</strong>: los
          únicos datos de estudiantes que pueden llegar a nuestros servidores son los que usted
          cargue en el cuaderno pedagógico, y quedan{' '}
          <strong>accesibles únicamente para usted</strong>: ningún otro docente ni la
          administración del Servicio puede consultarlos. Usted es responsable de contar con la
          autorización de su unidad educativa para tratar esa información. Puede borrarla en
          cualquier momento desde el propio cuaderno, y se elimina junto con su cuenta. Las
          adaptaciones curriculares se registran de forma genérica (“Estudiante 1”), sin nombres ni
          datos identificables.
        </p>
      </Seccion>

      <Seccion titulo="3. Finalidad y base del tratamiento">
        <p>
          Usamos sus datos para crear y gestionar su cuenta, activar y prestar el Servicio (armar y
          guardar PDC), atender sus solicitudes de activación, brindar soporte y cumplir
          obligaciones legales. La base del tratamiento es su <strong>consentimiento</strong>{' '}
          (otorgado al registrarse) y la ejecución de la relación de servicio.
        </p>
      </Seccion>

      <Seccion titulo="4. Proveedores y dónde se almacenan los datos">
        <p>
          Utilizamos proveedores de infraestructura que actúan por cuenta nuestra:{' '}
          <strong>Supabase</strong> (base de datos y autenticación) y el proveedor de alojamiento
          del sitio. Estos proveedores pueden almacenar la información en servidores ubicados{' '}
          <strong>fuera de Bolivia</strong>; al aceptar esta Política usted consiente esa
          transferencia internacional con las debidas medidas de seguridad. Si en el futuro se
          habilitan funciones de inteligencia artificial, se informará el proveedor correspondiente.
        </p>
      </Seccion>

      <Seccion titulo="5. Conservación">
        <p>
          Conservamos sus datos mientras su cuenta exista. Si elimina su cuenta, borramos sus datos
          asociados, salvo aquello que debamos conservar por obligación legal por el plazo que exija
          la normativa.
        </p>
        <p>
          Como única excepción técnica, conservamos un <strong>código irreversible (hash)</strong>{' '}
          derivado de su correo electrónico, con la exclusiva finalidad de que el beneficio de
          créditos de bienvenida se otorgue una sola vez por correo. Ese código no permite
          reconstruir su correo ni identificarle, y no se usa para ningún otro fin.
        </p>
      </Seccion>

      <Seccion titulo="6. Seguridad">
        <p>
          Aplicamos medidas técnicas razonables, incluyendo control de acceso por usuario (cada
          persona solo accede a sus propios datos) y almacenamiento privado de los comprobantes de
          pago.
        </p>
      </Seccion>

      <Seccion titulo="7. Sus derechos">
        <p>
          Usted puede acceder, rectificar y eliminar sus datos. Puede editar sus datos y{' '}
          <strong>eliminar su cuenta</strong> desde la sección “Mi perfil”. También puede ejercer la
          acción de protección de privacidad (habeas data) prevista en la Constitución. Para
          solicitudes, escríbanos a <strong>{LEGAL.contacto}</strong>.
        </p>
      </Seccion>

      <Seccion titulo="8. Almacenamiento local (cookies)">
        <p>
          El Servicio usa el almacenamiento local de su navegador para mantener su sesión, guardar
          borradores y, si usted lo elige, conservar en ese equipo la lista y las asistencias de su
          cuaderno pedagógico. No utilizamos cookies de publicidad ni de seguimiento de terceros.
        </p>
      </Seccion>

      <Seccion titulo="9. Cambios a esta Política">
        <p>
          Podemos actualizar esta Política. Publicaremos la versión vigente con su fecha; los
          cambios relevantes se comunicarán a través del Servicio.
        </p>
      </Seccion>

      <Seccion titulo="10. Contacto">
        <p>
          Para cualquier consulta sobre privacidad: <strong>{LEGAL.contacto}</strong>.
        </p>
      </Seccion>
    </LegalLayout>
  )
}
