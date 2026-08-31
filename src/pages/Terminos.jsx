import LegalLayout, { Seccion } from '../components/LegalLayout.jsx'
import { AVISO_NO_AFILIACION, LEGAL } from '../constants/legal.js'

// BORRADOR de Términos y Condiciones para Bolivia. Revisar con asesoría jurídica
// antes de considerarlo definitivo (régimen tributario/facturación, jurisdicción,
// datos de la persona o empresa titular del servicio).
export default function Terminos() {
  return (
    <LegalLayout titulo="Términos y Condiciones de Uso">
      <p>
        Estos Términos y Condiciones (los “Términos”) regulan el acceso y uso de la plataforma{' '}
        <strong>{LEGAL.empresa}</strong>, disponible en <strong>{LEGAL.sitio}</strong> (el
        “Servicio”). Al crear una cuenta o utilizar el Servicio, usted declara haber leído, entendido
        y aceptado estos Términos y la Política de Privacidad. Si no está de acuerdo, no utilice el
        Servicio.
      </p>

      <Seccion titulo="1. Objeto del Servicio">
        <p>
          El Servicio es una herramienta de apoyo a la planificación docente que permite armar Planes
          de Desarrollo Curricular (PDC) a partir de un catálogo de contenidos, previsualizarlos y
          exportarlos. El Servicio facilita la elaboración de borradores; <strong>no</strong>{' '}
          constituye un documento oficial ni reemplaza la revisión, completado y aprobación que
          correspondan según la normativa educativa vigente.
        </p>
      </Seccion>

      <Seccion titulo="2. No afiliación oficial">
        <p>{AVISO_NO_AFILIACION}</p>
      </Seccion>

      <Seccion titulo="3. Cuenta de usuario">
        <p>
          Para usar el Servicio debe registrarse con datos veraces y mantener la confidencialidad de
          su contraseña. Usted es responsable de la actividad realizada desde su cuenta. El Servicio
          está dirigido a personas mayores de edad que se desempeñan como docentes o en el ámbito
          educativo.
        </p>
      </Seccion>

      <Seccion titulo="4. Créditos, bienvenida y recargas">
        <p>
          El Servicio funciona con un sistema de <strong>créditos</strong>: generar (guardar o
          descargar) un PDC nuevo consume <strong>1 crédito</strong>. Los documentos derivados de un
          PDC ya generado —volver a descargarlo, sus instrumentos de evaluación, actividades,
          cuadernillos y la función de compartir— no consumen créditos adicionales.
        </p>
        <p>
          Al registrarse por primera vez, usted recibe <strong>créditos de bienvenida gratuitos</strong>{' '}
          (la cantidad vigente se informa en el Servicio). Este beneficio se otorga{' '}
          <strong>una sola vez por persona y correo electrónico</strong>; la eliminación y posterior
          re-creación de la cuenta no lo renueva.
        </p>
        <p>
          Puede adquirir créditos adicionales en <strong>paquetes</strong>, al precio y cantidad
          publicados en el Servicio, pagando mediante código QR bancario y enviando el comprobante
          para su verificación. Los créditos se acreditan una vez <strong>verificado el pago</strong>{' '}
          (verificación manual, en horario razonable). Los créditos <strong>no caducan</strong>, no
          son transferibles entre cuentas ni canjeables por dinero. El precio puede actualizarse; los
          cambios no afectan créditos ya acreditados. La emisión de comprobantes fiscales, cuando
          corresponda, se sujeta a la normativa tributaria boliviana.
        </p>
      </Seccion>

      <Seccion titulo="5. Saldo, suspensión y baja">
        <p>
          Sin saldo de créditos, la generación de PDC nuevos queda limitada; usted conserva el acceso
          a su cuenta, a su historial y a los documentos ya generados. Usted puede dejar de usar el
          Servicio o eliminar su cuenta en cualquier momento desde su perfil; al eliminarla, los
          créditos no utilizados <strong>se pierden</strong> y no dan derecho a reembolso, al tratarse
          de un beneficio de uso personal dentro del Servicio.
        </p>
      </Seccion>

      <Seccion titulo="6. Contenido generado y responsabilidad del usuario">
        <p>
          Los PDC y demás documentos generados son <strong>borradores de apoyo</strong>. Usted es la
          persona responsable de revisar su exactitud, pertinencia pedagógica y conformidad con la
          normativa aplicable antes de utilizarlos o presentarlos. El contenido que usted genera con
          el Servicio le pertenece y puede usarlo libremente en su labor docente.
        </p>
      </Seccion>

      <Seccion titulo="7. Propiedad intelectual">
        <p>
          El software, el diseño, las marcas y la organización del catálogo del Servicio son de
          titularidad de {LEGAL.empresa} o de sus licenciantes y están protegidos por la legislación
          aplicable (entre otras, la Ley N° 1322 de Derecho de Autor). Las normas y textos oficiales
          referenciados pertenecen al ámbito público estatal y se citan con fines de apoyo educativo.
        </p>
      </Seccion>

      <Seccion titulo="8. Uso aceptable">
        <p>
          Usted se compromete a no usar el Servicio con fines ilícitos, a no vulnerar su seguridad ni
          la de otros usuarios, y a no cargar contenido que infrinja derechos de terceros o datos
          personales de estudiantes sin la base legal correspondiente.
        </p>
        <p>
          El Servicio se ofrece para que cada docente prepare su propia planificación. En
          consecuencia, usted se compromete además a <strong>no</strong>:
        </p>
        <ul className="ml-5 list-disc space-y-1">
          <li>
            Extraer, copiar o descargar de forma masiva o automatizada el catálogo de contenidos,
            objetivos, momentos, criterios, secuencias o cualquier otro material del Servicio,
            mediante programas, robots, <em>scraping</em> u otros medios distintos del uso normal de
            la aplicación.
          </li>
          <li>
            Usar el catálogo o los materiales del Servicio para crear, alimentar o mejorar un
            producto o servicio que compita con {LEGAL.empresa}, ni para entrenar sistemas de
            inteligencia artificial.
          </li>
          <li>
            Comercializar, redistribuir o ceder a terceros el catálogo o los materiales del Servicio.
            Esto no alcanza a los documentos que usted genera para su propia labor docente, que son
            suyos y puede presentar y compartir libremente.
          </li>
          <li>Crear cuentas con datos falsos, o varias cuentas, para cualquiera de esos fines.</li>
        </ul>
        <p>
          Estas restricciones no se refieren a las normas y textos oficiales del Estado, que son
          públicos y cualquiera puede consultar en su fuente. Se refieren al trabajo propio de{' '}
          {LEGAL.empresa}: la redacción de los desarrollos, objetivos, momentos, criterios y
          secuencias, y la organización del catálogo. El incumplimiento de esta cláusula puede
          motivar la suspensión inmediata de la cuenta, sin perjuicio de las acciones que
          correspondan.
        </p>
      </Seccion>

      <Seccion titulo="9. Disponibilidad y limitación de responsabilidad">
        <p>
          El Servicio se ofrece “tal cual” y “según disponibilidad”. En la máxima medida permitida por
          la ley, {LEGAL.empresa} no será responsable por daños indirectos o por el uso que usted dé a
          los documentos generados. Nada en estos Términos limita derechos irrenunciables que la ley
          reconozca a las usuarias y usuarios.
        </p>
      </Seccion>

      <Seccion titulo="10. Protección al consumidor">
        <p>
          Se respetan los derechos reconocidos por la Ley N° 453 de Defensa de las Usuarias y los
          Usuarios y de las Consumidoras y los Consumidores, incluyendo información clara sobre el
          precio y las características del Servicio.
        </p>
      </Seccion>

      <Seccion titulo="11. Modificaciones">
        <p>
          Podemos actualizar estos Términos. Publicaremos la versión vigente en el Servicio con su
          fecha. El uso continuado tras una actualización implica su aceptación.
        </p>
      </Seccion>

      <Seccion titulo="12. Ley aplicable y jurisdicción">
        <p>
          Estos Términos se rigen por las leyes del Estado Plurinacional de Bolivia. Cualquier
          controversia se someterá a los tribunales competentes de Bolivia.
        </p>
      </Seccion>

      <Seccion titulo="13. Contacto">
        <p>
          Para consultas sobre estos Términos: <strong>{LEGAL.contacto}</strong>.
        </p>
      </Seccion>
    </LegalLayout>
  )
}
