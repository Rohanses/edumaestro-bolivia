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

      <Seccion titulo="4. Planes, precios y pagos">
        <p>
          El Servicio ofrece un plan gratuito con un límite de tres (3) PDC por mes calendario y un
          plan de pago (“Pro”) con un precio vigente publicado en el Servicio (referencialmente Bs.
          25 por mes), que habilita la creación de PDC sin ese límite. Los precios pueden actualizarse;
          los cambios se comunicarán en el Servicio y regirán para periodos posteriores.
        </p>
        <p>
          El pago del plan Pro se realiza de forma manual: usted efectúa el pago según las
          instrucciones publicadas (por ejemplo, mediante código QR) y carga el comprobante. La
          activación del plan se realiza una vez verificado el pago. La emisión de comprobantes
          fiscales, cuando corresponda, se sujeta a la normativa tributaria boliviana.
        </p>
      </Seccion>

      <Seccion titulo="5. Cancelación y vigencia">
        <p>
          El plan Pro tiene la vigencia correspondiente a los periodos pagados; al vencer, la cuenta
          vuelve a las condiciones del plan gratuito. Usted puede dejar de usar el Servicio o
          solicitar la eliminación de su cuenta en cualquier momento desde su perfil.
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
