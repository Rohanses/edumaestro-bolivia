import { useId } from 'react'

const GUIAS_EJERCICIO = {
  recorrido: [
    'Separa tres conos y marca la llegada.',
    'Muestra cómo caminar entre ellos.',
    'Pide detenerse dentro de la zona.',
  ],
  direccion: [
    'Marca dos tramos formando una L.',
    'Demuestra el recorrido y el giro.',
    'Recorrer ambos tramos caminando.',
  ],
  salto: [
    'Marca una línea cercana en suelo plano.',
    'Si es accesible, saltar con ambos pies.',
    'Detenerse y observar la estabilidad.',
  ],
  rodar: [
    'Prepara una puerta con dos conos.',
    'Desde la marca, rodar la pelota blanda.',
    'Observar si atraviesa la puerta.',
  ],
  recibir: [
    'Acuerda una distancia cómoda.',
    'Avisa y envía suavemente la pelota.',
    'Recibirla con ambas manos.',
  ],
  transportar: [
    'Coloca un recipiente ancho cerca.',
    'Llevar una pelota grande hasta él.',
    'Depositarla sin competir por tiempo.',
  ],
  trasladar: [
    'Coloca tres objetos grandes en un recipiente.',
    'Tomarlos uno a uno.',
    'Soltarlos en el otro recipiente.',
  ],
  pinza: [
    'Ofrece una pinza grande de poca resistencia.',
    'Abrirla con un agarre cómodo.',
    'Sujetarla al borde de una caja estable.',
  ],
  doblar: [
    'Extiende un paño y muestra el doblez.',
    'Tomar el borde con ambas manos.',
    'Aproximarlo al otro borde.',
  ],
  postura: [
    'Elige una postura sentada o de pie accesible.',
    'Mantén los apoyos habituales.',
    'Observar la postura durante 5 segundos.',
  ],
  linea: [
    'Marca un camino ancho de 2 metros en el suelo.',
    'Explica y muestra por dónde avanzar.',
    'Recorrerlo con el desplazamiento habitual.',
  ],
  alcance: [
    'Preparar una posición estable.',
    'Alcanzar un objeto cercano al frente.',
    'Volver sin provocar pérdida de equilibrio.',
  ],
  posiciones: [
    'Usa una silla como referencia.',
    'Demuestra delante, detrás y al lado.',
    'Pide colocar el cono en cada posición.',
  ],
  lados: [
    'Pon una marca de color a cada lado.',
    'Indica una marca por vez, alternándolas.',
    'Tocar dos veces cada lado: cuatro señales.',
  ],
  secuencia: [
    'Deja dos marcas visibles.',
    'Muestra el orden: primera y segunda.',
    'Seguir el recorrido en ese orden.',
  ],
  palmas: [
    'Muestra palma con palma.',
    'Después, ambas manos sobre los muslos.',
    'Repetir la secuencia: cuatro gestos.',
  ],
  dosmanos: [
    'Deja una pelota grande y ligera sobre la mesa.',
    'Elevarla con ambas manos en un rango cómodo.',
    'Devolverla a la mesa.',
  ],
  alternar: [
    'Coloca las manos cerca de la mesa.',
    'Tocar con una mano y luego con la otra.',
    'Alternar lentamente cuatro contactos.',
  ],
}

function Persona({ x = 55, y = 35, pose = 'normal' }) {
  return (
    <g
      transform={`translate(${x} ${y})`}
      stroke="#153a71"
      strokeWidth="5"
      strokeLinecap="round"
      strokeLinejoin="round"
      fill="none"
    >
      <circle cx="0" cy="0" r="9" fill="#fff" />
      <path d="M0 12V42" />
      <path
        d={
          pose === 'recibir'
            ? 'M0 20L18 28L28 17M0 23L17 38L30 29'
            : pose === 'sentado'
              ? 'M0 22L22 30M0 42H25V62M0 42L12 50V66'
              : pose === 'palmas'
                ? 'M0 20L-17 32L0 27M0 20L17 32L0 27'
                : pose === 'muslos'
                  ? 'M0 22L-18 36L-8 50M0 22L18 36L8 50'
                  : 'M0 22L-17 34M0 22L18 30'
        }
      />
      {pose !== 'sentado' && (
        <path d={pose === 'caminar' ? 'M0 42L-17 67M0 42L20 60' : 'M0 42L-10 68M0 42L12 68'} />
      )}
    </g>
  )
}
function Cono({ x, y }) {
  return (
    <g>
      <path
        d={`M${x - 9} ${y + 10}L${x} ${y - 13}L${x + 9} ${y + 10}Z`}
        fill="#f2ab52"
        stroke="#9d6018"
        strokeWidth="2"
      />
      <path d={`M${x - 11} ${y + 11}h22`} stroke="#9d6018" strokeWidth="3" />
    </g>
  )
}
function Pelota({ x, y, r = 12 }) {
  return <circle cx={x} cy={y} r={r} fill="#57b8a9" stroke="#147d78" strokeWidth="2" />
}
function Caja({ x, y }) {
  return (
    <path
      d={`M${x} ${y}l5 32h48l5-32M${x} ${y}h58`}
      fill="#e0ecfb"
      stroke="#3177c9"
      strokeWidth="3"
    />
  )
}

function Escena({ id, arrow }) {
  const path = (d) => (
    <path
      d={d}
      fill="none"
      stroke="#3177c9"
      strokeWidth="3"
      strokeDasharray="5 5"
      markerEnd={`url(#${arrow})`}
    />
  )
  const label = (x, y, text) => (
    <text x={x} y={y} textAnchor="middle" fill="#153a71" fontSize="13" fontWeight="600">
      {text}
    </text>
  )
  switch (id) {
    case 'recorrido':
      return (
        <>
          <Persona x={35} y={25} pose="caminar" />
          {[110, 170, 230].map((x) => (
            <Cono key={x} x={x} y={78} />
          ))}
          {path('M60 102 Q95 30 132 92 Q165 125 194 61 Q225 30 270 95')}
          <rect x="274" y="72" width="55" height="42" rx="8" fill="#dbf1e9" stroke="#147d78" />
          {label(300, 99, 'PARAR')}
        </>
      )
    case 'direccion':
      return (
        <>
          <path d="M45 105H248V28" stroke="#dce7f7" strokeWidth="30" fill="none" />
          <Persona x={48} y={24} pose="caminar" />
          {path('M80 105H247V33')}
          {label(159, 140, 'Caminar y girar')}
        </>
      )
    case 'salto':
      return (
        <>
          <Persona x={72} y={30} />
          <Persona x={265} y={30} />
          <path d="M20 103H335M167 95V111" stroke="#7a899e" strokeWidth="3" />
          {path('M99 63Q167 -9 236 63')}
          {label(176, 136, 'Marca cercana · suelo plano')}
        </>
      )
    case 'rodar':
      return (
        <>
          <Persona x={47} y={28} />
          <Pelota x={101} y={103} />
          <Cono x={283} y={69} />
          <Cono x={283} y={119} />
          {path('M122 103H269')}
          {label(180, 140, 'La pelota rueda por el suelo')}
        </>
      )
    case 'recibir':
      return (
        <>
          <Persona x={42} y={29} pose="recibir" />
          <Pelota x={178} y={57} />
          <g transform="translate(345 0) scale(-1 1)">
            <Persona x={42} y={29} pose="recibir" />
          </g>
          {path('M93 60H151')}
          {path('M198 60H267')}
          {label(179, 136, 'Envío suave, al alcance de las manos')}
        </>
      )
    case 'transportar':
      return (
        <>
          <Persona x={48} y={26} pose="recibir" />
          <Pelota x={82} y={57} />
          <Caja x={276} y={79} />
          {path('M108 74H264')}
          {label(192, 136, 'Llevar y depositar')}
        </>
      )
    case 'trasladar':
      return (
        <>
          <Caja x={38} y={73} />
          {[52, 69, 86].map((x) => (
            <Pelota key={x} x={x} y={82} r={6} />
          ))}
          <Caja x={261} y={73} />
          <Pelota x={171} y={50} />
          {path('M97 68Q160 0 255 67')}
          {label(178, 133, 'Tres objetos · uno a uno')}
        </>
      )
    case 'pinza':
      return (
        <>
          <g stroke="#153a71" strokeWidth="7" strokeLinecap="round">
            <path d="M50 39L123 80M51 79L123 40" />
          </g>
          <circle cx="90" cy="60" r="9" fill="#f2ab52" />
          {path('M143 65H218')}
          <Caja x={244} y={80} />
          <path d="M258 44V93M273 44V93" stroke="#153a71" strokeWidth="7" />
          <circle cx="265" cy="68" r="7" fill="#f2ab52" />
          {label(84, 131, 'Abrir')}
          {label(274, 131, 'Sujetar al borde')}
        </>
      )
    case 'doblar':
      return (
        <>
          <rect
            x="31"
            y="34"
            width="95"
            height="75"
            fill="#dce9fa"
            stroke="#3177c9"
            strokeWidth="3"
          />
          <path d="M31 71H126" stroke="#147d78" strokeDasharray="4 4" />
          {path('M143 72H211')}
          <rect
            x="237"
            y="72"
            width="90"
            height="37"
            fill="#a4d7cf"
            stroke="#147d78"
            strokeWidth="3"
          />
          {label(80, 139, 'Paño extendido')}
          {label(279, 139, 'Bordes juntos')}
        </>
      )
    case 'postura':
      return (
        <>
          <Persona x={65} y={25} />
          <path d="M228 65V103M228 78H265V103" stroke="#7a899e" strokeWidth="4" />
          <Persona x={238} y={14} pose="sentado" />
          <circle cx="159" cy="55" r="27" fill="#e0ecfb" />
          {label(159, 61, '5 s')}
          {label(173, 140, 'Elegir postura y conservar apoyos')}
        </>
      )
    case 'linea':
      return (
        <>
          <rect
            x="26"
            y="81"
            width="300"
            height="35"
            rx="8"
            fill="#dce9fa"
            stroke="#3177c9"
            strokeWidth="2"
          />
          <Persona x={57} y={13} pose="caminar" />
          {path('M102 97H303')}
          {label(183, 61, '2 metros')}
          {label(178, 142, 'Camino ancho al nivel del suelo')}
        </>
      )
    case 'alcance':
      return (
        <>
          <Persona x={81} y={28} pose="recibir" />
          <Pelota x={186} y={59} />
          <path d="M167 76H224M175 76V110M215 76V110" stroke="#7a899e" strokeWidth="4" />
          {path('M114 48Q148 27 177 48')}
          {path('M177 90Q144 110 113 90')}
          {label(180, 140, 'Alcanzar y volver con estabilidad')}
        </>
      )
    case 'posiciones':
      return (
        <>
          <path d="M146 34V102M146 69H195V104" stroke="#153a71" strokeWidth="5" />
          <Cono x={82} y={69} />
          <Cono x={243} y={69} />
          <Cono x={174} y={122} />
          {label(79, 35, 'Detrás')}
          {label(253, 35, 'Delante')}
          {label(229, 136, 'Al lado')}
        </>
      )
    case 'lados':
      return (
        <>
          <Persona x={177} y={23} />
          <circle cx="73" cy="69" r="22" fill="#3177c9" />
          <circle cx="279" cy="69" r="22" fill="#e7a34e" />
          {path('M147 69H108')}
          {path('M210 69H244')}
          {label(176, 136, 'Azul → naranja → azul → naranja')}
        </>
      )
    case 'secuencia':
      return (
        <>
          <Persona x={36} y={23} pose="caminar" />
          <circle cx="134" cy="86" r="27" fill="#dce9fa" />
          <circle cx="276" cy="86" r="27" fill="#c6e8e0" />
          {label(134, 92, '1')}
          {label(276, 92, '2')}
          {path('M70 86H98')}
          {path('M172 86H238')}
          {label(187, 140, 'Mantener el orden visible')}
        </>
      )
    case 'palmas':
      return (
        <>
          <Persona x={77} y={24} pose="palmas" />
          <circle cx="77" cy="51" r="4" fill="#147d78" />
          <Persona x={268} y={24} pose="muslos" />
          {path('M121 58H219')}
          {label(77, 127, 'Palma con palma')}
          {label(269, 127, 'Manos a muslos')}
          {label(175, 150, 'Repetir una vez')}
        </>
      )
    case 'dosmanos':
      return (
        <>
          <path d="M55 103H293M70 103V127M278 103V127" stroke="#7a899e" strokeWidth="4" />
          <Pelota x={109} y={86} r={17} />
          <Pelota x={239} y={44} r={17} />
          <path
            d="M88 86Q105 121 130 86M218 44Q236 79 260 44"
            stroke="#153a71"
            strokeWidth="4"
            fill="none"
          />
          {path('M138 80Q172 31 209 37')}
          {path('M227 87Q179 123 149 100')}
          {label(175, 150, 'Ambas manos · subir y devolver')}
        </>
      )
    case 'alternar':
      return (
        <>
          <rect x="34" y="35" width="283" height="72" rx="10" fill="#e0ecfb" />
          {[65, 140, 215, 290].map((x, i) => (
            <g key={x}>
              <circle cx={x} cy={71} r={19} fill={i % 2 ? '#f2ab52' : '#3177c9'} />
              <text x={x} y={76} textAnchor="middle" fill="#153a71" fontSize="15">
                {i + 1}
              </text>
            </g>
          ))}
          {label(177, 137, 'Una mano → otra → una → otra')}
        </>
      )
    default:
      return null
  }
}

export default function GuiaEjercicio({ item }) {
  const arrow = useId()
  const steps = GUIAS_EJERCICIO[item.id]
  if (!steps) return null
  return (
    <details className="aula-exercise-guide" open>
      <summary>Cómo realizarlo · guía visual</summary>
      <div className="aula-exercise-layout">
        <svg
          viewBox="0 0 360 164"
          role="img"
          aria-label={`Esquema de ${item.name}: ${steps.join(' ')}`}
        >
          <defs>
            <marker id={arrow} markerWidth="8" markerHeight="8" refX="7" refY="3" orient="auto">
              <path d="M0 0L7 3L0 6" fill="none" stroke="#3177c9" strokeWidth="1.5" />
            </marker>
          </defs>
          <Escena id={item.id} arrow={arrow} />
        </svg>
        <ol>
          {steps.map((step, index) => (
            <li key={step}>
              <span aria-hidden="true">{index + 1}</span>
              {step}
            </li>
          ))}
        </ol>
      </div>
      <p>
        Esquema orientativo, sin escala. Sigue la consigna y registra distancias, materiales y
        ayudas. Adapta la participación según lo indicado en esta ficha.
      </p>
    </details>
  )
}
