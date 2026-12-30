/**
 * Función 4 del plan «¿Para qué me sirve?» (29-12-2026): una ficha por área de
 * Secundaria con los trabajos que usan sus temas y las carreras del Bachillerato
 * Técnico Humanístico (BTH) que siguen ese camino.
 *
 * POR QUÉ. La Ley 070 pide orientación vocacional y el BTH ya tiene sus carreras
 * cargadas en la app (supabase/migrations/*bth*.sql): la ficha une lo que el
 * estudiante ve en clase con oficios reales y con la carrera técnica que puede
 * elegir en 4.° de Secundaria. Las carreras BTH se nombran como en el catálogo.
 * No se nombran institutos ni universidades: cambian por región y año, y una
 * lista equivocada en un papel firmado hace más daño que una pregunta abierta.
 *
 * Sólo letras WinAnsi: la ficha sale en PDF con Helvetica.
 */

const O = (nombre, hace, temas) => ({ nombre, hace, temas })

export const OFICIOS_POR_AREA = [
  {
    id: 'matematica',
    area: /^matematica/,
    nombre: 'Matemática',
    intro:
      'Medir, calcular, comparar precios y decidir con datos: casi todos los trabajos usan la matemática todos los días.',
    oficios: [
      O(
        'Contador',
        'lleva las cuentas de negocios e instituciones',
        'porcentajes, ecuaciones, interés',
      ),
      O(
        'Asesor de créditos',
        'calcula cuotas y explica préstamos',
        'interés simple y compuesto, sucesiones',
      ),
      O('Topógrafo', 'mide terrenos, calles y obras', 'trigonometría, geometría, coordenadas'),
      O(
        'Maestro mayor de obra',
        'calcula materiales y costos de una construcción',
        'áreas, volúmenes, proporciones',
      ),
      O('Programador', 'escribe programas y aplicaciones', 'lógica, funciones, algoritmos'),
      O(
        'Estadístico o encuestador',
        'junta datos y saca conclusiones',
        'estadística, probabilidad',
      ),
      O('Comerciante', 'fija precios y controla ganancias', 'porcentajes, proporcionalidad'),
      O(
        'Ingeniero',
        'diseña y optimiza máquinas, obras y procesos',
        'funciones, derivadas, integrales',
      ),
    ],
    bth: [
      'Contaduría General',
      'Administración de Empresas',
      'Sistemas Informáticos',
      'Construcción Civil',
      'Mercadotecnia',
    ],
  },
  {
    id: 'fisica',
    area: /^fisica/,
    nombre: 'Física',
    intro:
      'Movimiento, energía, electricidad y ondas: la física está en el minibús, la cocina, el celular y la obra.',
    oficios: [
      O(
        'Electricista',
        'instala y repara la electricidad de casas y talleres',
        'circuitos, ley de Ohm, potencia',
      ),
      O(
        'Mecánico automotriz',
        'repara motores, frenos y suspensiones',
        'fuerzas, rozamiento, máquinas térmicas',
      ),
      O('Técnico en electrónica', 'arma y repara aparatos', 'electrostática, capacitores, ondas'),
      O('Técnico en energía solar', 'instala paneles y baterías', 'energía, potencia, circuitos'),
      O(
        'Técnico en refrigeración',
        'mantiene refrigeradores y aire acondicionado',
        'calor, termodinámica, presión',
      ),
      O('Plomero', 'instala tuberías y tanques de agua', 'presión, caudal, Pascal'),
      O(
        'Técnico de radiología',
        'toma radiografías y tomografías',
        'ondas electromagnéticas, física nuclear',
      ),
      O(
        'Ingeniero civil',
        'diseña puentes, edificios y caminos',
        'equilibrio, fuerzas, materiales',
      ),
    ],
    bth: [
      'Electricidad Industrial',
      'Electrónica',
      'Electromecánica',
      'Mecánica Automotriz',
      'Mecánica Industrial',
      'Robótica',
    ],
  },
  {
    id: 'quimica',
    area: /^quimica/,
    nombre: 'Química',
    intro:
      'Transformar la materia es un trabajo: en la cocina, la mina, el laboratorio, el campo y la farmacia.',
    oficios: [
      O(
        'Técnico de laboratorio',
        'analiza agua, alimentos y minerales',
        'soluciones, pH, química analítica',
      ),
      O(
        'Técnico en alimentos',
        'controla la calidad y conserva alimentos',
        'reacciones, cinética, biomoléculas',
      ),
      O(
        'Bioquímico farmacéutico',
        'prepara y controla medicamentos',
        'nomenclatura, soluciones, química orgánica',
      ),
      O(
        'Ingeniero químico',
        'dirige procesos en fábricas y plantas',
        'estequiometría, equilibrio, termoquímica',
      ),
      O('Técnico agrícola', 'mide el suelo y elige abonos', 'pH, sales, fertilizantes'),
      O(
        'Ingeniero metalúrgico',
        'saca y purifica metales de los minerales',
        'redox, electrólisis, tabla periódica',
      ),
      O(
        'Técnico de agua potable',
        'trata y vigila el agua de la ciudad',
        'soluciones, concentración, desinfección',
      ),
      O(
        'Técnico en una planta de litio o de gas',
        'opera procesos de la industria boliviana',
        'electroquímica, hidrocarburos',
      ),
    ],
    bth: [
      'Química Industrial',
      'Transformación de Alimentos',
      'Gestión Ambiental',
      'Agroecología',
      'Viticultura y Enología',
    ],
  },
  {
    id: 'biologia',
    area: /^biologia/,
    nombre: 'Biología-Geografía',
    intro:
      'La vida, la salud, el territorio y el clima: la biología y la geografía cuidan a las personas y a la Madre Tierra.',
    oficios: [
      O(
        'Enfermero',
        'cuida a pacientes en centros de salud',
        'cuerpo humano, salud, microorganismos',
      ),
      O('Agrónomo', 'mejora cultivos y cuida el suelo', 'plantas, ecosistemas, genética'),
      O(
        'Veterinario',
        'cuida la salud de animales de granja y mascotas',
        'animales, reproducción, herencia',
      ),
      O('Guardaparque', 'protege áreas protegidas y su fauna', 'biodiversidad, ecosistemas'),
      O(
        'Técnico en gestión de riesgos',
        'prevé inundaciones, sequías y deslizamientos',
        'clima, relieve, cuencas',
      ),
      O('Nutricionista', 'arma dietas sanas', 'alimentación, metabolismo'),
      O('Guía de turismo', 'muestra paisajes y culturas de Bolivia', 'geografía, pisos ecológicos'),
      O(
        'Técnico en piscicultura o apicultura',
        'cría peces o abejas',
        'ciclos de vida, ecosistemas',
      ),
    ],
    bth: [
      'Salud y Primeros Auxilios',
      'Veterinaria y Zootecnia',
      'Agropecuaria',
      'Agroecología',
      'Gestión Ambiental',
      'Turismo y Hotelería',
    ],
  },
  {
    id: 'sociales',
    area: /^ciencias sociales/,
    nombre: 'Ciencias Sociales',
    intro:
      'Entender la historia, las leyes y la economía ayuda a trabajar con la gente y a defender sus derechos.',
    oficios: [
      O(
        'Abogado',
        'defiende derechos y resuelve conflictos',
        'Constitución, derechos, organización del Estado',
      ),
      O('Periodista', 'investiga y cuenta lo que pasa', 'historia, actualidad, fuentes'),
      O(
        'Guía de turismo',
        'explica la historia de lugares y pueblos',
        'culturas, patrimonio, historia de Bolivia',
      ),
      O(
        'Trabajador social',
        'acompaña a familias y comunidades',
        'sociedad, derechos, organización comunitaria',
      ),
      O(
        'Dirigente o autoridad comunal',
        'organiza y representa a su comunidad',
        'participación, normas, gestión pública',
      ),
      O('Economista', 'estudia precios, empleo y producción', 'economía, recursos naturales'),
      O('Archivista o bibliotecario', 'cuida documentos y libros', 'fuentes históricas, memoria'),
    ],
    bth: [
      'Turismo y Hotelería',
      'Secretariado Ejecutivo',
      'Administración de Empresas',
      'Comunicación',
    ],
  },
  {
    id: 'comunicacion',
    area: /^comunicacion|^lengua (castellana|originaria)|^lengua originaria/,
    nombre: 'Comunicación y Lenguajes',
    intro:
      'Hablar, leer y escribir bien abre puertas en cualquier trabajo, y en Bolivia hablar dos lenguas vale el doble.',
    oficios: [
      O(
        'Locutor de radio',
        'informa y anima en la radio de la comunidad',
        'oralidad, textos informativos',
      ),
      O('Periodista', 'escribe noticias y reportajes', 'redacción, entrevista, argumentación'),
      O('Secretario ejecutivo', 'redacta cartas, actas e informes', 'textos formales, ortografía'),
      O(
        'Traductor de lengua originaria',
        'traduce en hospitales, juzgados y escuelas',
        'bilingüismo, gramática',
      ),
      O('Creador de contenido', 'escribe guiones para redes y videos', 'narración, publicidad'),
      O('Maestro', 'enseña y explica con claridad', 'comprensión lectora, expresión oral'),
      O('Corrector o editor', 'revisa textos antes de imprimirlos', 'ortografía, cohesión'),
    ],
    bth: ['Comunicación', 'Secretariado Ejecutivo', 'Teatro', 'Mercadotecnia'],
  },
  {
    id: 'extranjera',
    area: /^lengua extranjera|^ingles/,
    nombre: 'Lengua Extranjera',
    intro:
      'Un idioma extranjero permite atender turistas, leer manuales y estudiar con materiales de todo el mundo.',
    oficios: [
      O(
        'Guía de turismo',
        'acompaña a visitantes en Uyuni, el lago o la selva',
        'conversación, vocabulario de viaje',
      ),
      O('Recepcionista de hotel', 'atiende reservas y huéspedes', 'saludos, preguntas, números'),
      O('Traductor e intérprete', 'traduce documentos y conversaciones', 'gramática, comprensión'),
      O('Técnico en sistemas', 'lee manuales y programa en inglés', 'lectura técnica'),
      O('Azafata o tripulante', 'atiende pasajeros en vuelos', 'conversación, instrucciones'),
      O(
        'Vendedor por internet',
        'ofrece productos a clientes de otros países',
        'redacción breve, comercio',
      ),
    ],
    bth: [
      'Traductor e Intérprete de Lengua Extranjera: Inglés',
      'Turismo y Hotelería',
      'Sistemas Informáticos',
    ],
  },
  {
    id: 'educacion-fisica',
    area: /^educacion fisica|deport/,
    nombre: 'Educación Física y Deportes',
    intro:
      'El movimiento y la salud también son trabajo: entrenar, cuidar el cuerpo y organizar eventos.',
    oficios: [
      O(
        'Entrenador deportivo',
        'prepara equipos y deportistas',
        'capacidades físicas, planificación',
      ),
      O('Fisioterapeuta', 'ayuda a recuperarse de lesiones', 'cuerpo humano, movimiento'),
      O('Instructor de gimnasio', 'guía rutinas de ejercicio', 'resistencia, fuerza, flexibilidad'),
      O('Árbitro', 'dirige partidos con reglas claras', 'reglamentos, juego limpio'),
      O(
        'Socorrista o rescatista',
        'atiende emergencias y rescates',
        'primeros auxilios, condición física',
      ),
      O(
        'Organizador de eventos deportivos',
        'arma campeonatos y carreras',
        'organización, trabajo en equipo',
      ),
    ],
    bth: ['Salud y Primeros Auxilios', 'Turismo y Hotelería', 'Administración de Empresas'],
  },
  {
    id: 'musica',
    area: /^educacion musical|^musica/,
    nombre: 'Educación Musical',
    intro:
      'La música es un trabajo en las fiestas, la radio, las iglesias, los estudios y las escuelas.',
    oficios: [
      O(
        'Músico de banda o conjunto',
        'toca en fiestas, entradas y eventos',
        'ritmo, lectura musical, ensamble',
      ),
      O(
        'Técnico de sonido',
        'instala y maneja parlantes y consolas',
        'sonido, frecuencia, volumen',
      ),
      O('Profesor de música', 'enseña un instrumento o canto', 'teoría musical, práctica'),
      O('Luthier', 'fabrica y repara charangos, guitarras y vientos', 'instrumentos, afinación'),
      O('Productor musical', 'graba y mezcla canciones', 'géneros, arreglos'),
      O('Director de coro', 'prepara y dirige grupos de canto', 'voz, armonía'),
    ],
    bth: [
      'Canto',
      'Instrumento Musical: Cuerda',
      'Instrumento Musical: Viento',
      'Instrumento Musical: Percusión',
      'Danza Folklórica',
    ],
  },
  {
    id: 'artes',
    area: /^artes plasticas|^artes/,
    nombre: 'Artes Plásticas y Visuales',
    intro:
      'Dibujar, diseñar y crear con las manos son oficios que piden las imprentas, las ferias, las tiendas y las redes.',
    oficios: [
      O(
        'Diseñador gráfico',
        'crea logos, afiches y publicaciones',
        'composición, color, tipografía',
      ),
      O(
        'Artesano',
        'hace cerámica, tejidos y tallados para vender',
        'técnicas, formas, materiales',
      ),
      O('Fotógrafo', 'registra eventos y productos', 'encuadre, luz'),
      O('Muralista o rotulista', 'pinta murales y letreros', 'dibujo, color, escala'),
      O('Diseñador de modas', 'diseña prendas y polleras', 'textura, patrón, color'),
      O('Ilustrador', 'dibuja para libros y campañas', 'dibujo, narración visual'),
    ],
    bth: [
      'Diseño Gráfico',
      'Arte y Artesanía',
      'Cerámica y Alfarería',
      'Tejidos y Telares',
      'Textiles y Confecciones',
    ],
  },
  {
    id: 'tecnica',
    area: /^tecnica tecnologica|^tecnica/,
    nombre: 'Técnica Tecnológica General',
    intro:
      'Hacer, reparar y emprender: la técnica es el primer paso hacia una carrera del Bachillerato Técnico Humanístico.',
    oficios: [
      O('Carpintero', 'fabrica muebles y estructuras de madera', 'medición, herramientas, diseño'),
      O('Técnico en sistemas', 'arregla computadoras y redes', 'informática, mantenimiento'),
      O('Emprendedor', 'inicia y maneja su propio negocio', 'costos, producción, venta'),
      O('Soldador', 'une piezas de metal para puertas y estructuras', 'materiales, seguridad'),
      O('Técnico en robótica', 'arma y programa máquinas automáticas', 'electrónica, programación'),
      O(
        'Productor agropecuario',
        'cultiva y cría con técnicas mejoradas',
        'producción, herramientas',
      ),
    ],
    bth: [
      'Carpintería en Madera y Metal',
      'Sistemas Informáticos',
      'Robótica',
      'Mecánica Industrial',
      'Agropecuaria',
      'Gastronomía',
    ],
  },
  {
    id: 'cosmovisiones',
    area: /^cosmovisiones/,
    nombre: 'Cosmovisiones, Filosofía y Psicología',
    intro:
      'Pensar con orden, escuchar y entender a las personas sirve en todos los trabajos que tratan con gente.',
    oficios: [
      O('Psicólogo', 'acompaña a personas y familias', 'emociones, conducta, desarrollo'),
      O(
        'Orientador escolar',
        'ayuda a elegir una carrera y a convivir',
        'proyecto de vida, valores',
      ),
      O(
        'Mediador o conciliador',
        'ayuda a resolver conflictos sin pelear',
        'diálogo, argumentación, ética',
      ),
      O(
        'Recursos humanos',
        'selecciona y cuida al personal de una empresa',
        'personalidad, trabajo en equipo',
      ),
      O(
        'Maestro o investigador',
        'enseña y busca respuestas nuevas',
        'lógica, pensamiento crítico',
      ),
      O(
        'Comunicador comunitario',
        'lleva la palabra de la comunidad',
        'cosmovisiones, saberes ancestrales',
      ),
    ],
    bth: [
      'Salud y Primeros Auxilios',
      'Secretariado Ejecutivo',
      'Comunicación',
      'Administración de Empresas',
    ],
  },
  {
    id: 'valores',
    area: /^valores/,
    nombre: 'Valores, Espiritualidades y Religiones',
    intro:
      'La ética, el respeto y el servicio son parte de cada trabajo, y algunos oficios viven de ellos.',
    oficios: [
      O('Trabajador social', 'apoya a familias en situación difícil', 'solidaridad, derechos'),
      O(
        'Voluntario o promotor comunitario',
        'organiza campañas en el barrio',
        'servicio, responsabilidad',
      ),
      O('Defensor de derechos', 'acompaña a víctimas de violencia', 'dignidad, justicia'),
      O('Cuidador de adultos mayores o niños', 'cuida a quien lo necesita', 'respeto, empatía'),
      O(
        'Guía espiritual o catequista',
        'acompaña a su comunidad de fe',
        'espiritualidad, convivencia',
      ),
      O('Mediador', 'ayuda a que la gente se entienda', 'diálogo, paz'),
    ],
    bth: ['Salud y Primeros Auxilios', 'Comunicación', 'Secretariado Ejecutivo'],
  },
]

const sinTildes = (t) =>
  String(t ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()
    .trim()

/** La ficha de oficios del área, sólo en Secundaria; null si no tiene. */
export function fichaDeOficios({ nivel, area }) {
  if (!/secundaria/i.test(String(nivel ?? ''))) return null
  const a = sinTildes(area)
  if (!a) return null
  return OFICIOS_POR_AREA.find((f) => f.area.test(a)) ?? null
}
