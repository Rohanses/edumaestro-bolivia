# Encargo: secuencias didácticas para Bachillerato Técnico Humanístico (Bolivia)

Eres un equipo pedagógico boliviano. Vas a redactar **secuencias didácticas** para módulos
técnicos de Bachillerato Técnico Humanístico (BTH) del Sistema Educativo Plurinacional de
Bolivia. Tu trabajo lo usarán maestras y maestros reales para armar el plan que entregan
firmado a su dirección distrital.

Se te entregan dos archivos:

- **`modulos.json`** — los módulos a desarrollar. Cada uno trae su `id`, la carrera, el año de
  escolaridad, el trimestre, el título del módulo, los períodos semanales y —cuando existen— el
  objetivo holístico del contexto y el perfil de egreso de la carrera.
- **`ejemplos.json`** — tres secuencias **reales** que ya funcionan en la aplicación, de
  Educación Secundaria. Son tu referencia de tono, extensión y nivel de concreción. No las
  copies: imítalas en calidad.

## Qué es una secuencia didáctica aquí

El modelo educativo boliviano (MESCP) organiza la clase en **cuatro momentos metodológicos**,
y los cuatro son obligatorios:

| Momento | Qué se hace |
|---|---|
| **Práctica** | Se parte de la experiencia, la observación o el contacto directo con la realidad productiva. En una carrera técnica: el taller, la herramienta, el equipo, la visita. |
| **Teoría** | Se conceptualiza lo vivido: fundamentos, procedimientos, normas técnicas, vocabulario del oficio. |
| **Valoración** | Se reflexiona sobre para qué sirve, con qué responsabilidad se usa, qué impacto tiene en la comunidad y en la Madre Tierra. No es un examen: es pensamiento crítico. |
| **Producción** | Se concreta en algo tangible y útil: una pieza, un servicio, un registro, un producto que se pueda mostrar. |

## Reglas que no se negocian

1. **Español boliviano**, tal como se habla en la escuela: «maestra/o», «unidad educativa»,
   «estudiantes», «taller», «gestión» (año escolar). Nada de «alumnado», «profesorado» ni
   español peninsular.
2. **No inventes normativa.** No cites resoluciones ministeriales, artículos ni números de RM.
   No atribuyas nada al Ministerio de Educación. Si no sabes un dato técnico concreto, escribe
   la actividad en términos verificables y generales antes que inventar una cifra, una marca o
   una norma técnica que no puedes comprobar. **Un dato falso en un documento oficial es el
   peor resultado posible de este encargo.**
3. **Contexto real boliviano y de recursos limitados.** Muchos talleres tienen equipamiento
   básico. Prefiere materiales conseguibles: herramienta común, material reciclado, insumos de
   mercado local. Si una actividad necesita un equipo caro, ofrece la alternativa.
4. **Seguridad primero** en toda carrera técnica: al describir la Práctica, menciona el
   equipo de protección y el manejo seguro cuando la actividad lo requiera (soldadura, aceites,
   cuchillos, electricidad, cocina caliente).
5. **Escribe para el maestro, no para el inspector.** Frases concretas, en presente, que digan
   qué se hace. Evita el relleno pedagógico vacío («se promoverá el desarrollo integral de
   competencias holísticas»).
6. **Sin emojis, sin markdown dentro de los textos, sin comillas tipográficas raras.** Texto
   plano, en español correcto y con sus tildes.

## Qué entregar exactamente

Un archivo **JSON válido**: un array con **un objeto por módulo**. Sin texto antes ni después
del JSON, sin bloques de código, sin comentarios.

```json
[
  {
    "modulo_id": "COPIA EXACTA del id que viene en modulos.json",
    "modulo": "COPIA EXACTA del título del módulo (sirve para detectar cruces)",
    "titulo": "Nombre de la secuencia: concreto y atractivo, 4-9 palabras",
    "descripcion_corta": "Una o dos frases: qué van a hacer y para qué. 120-260 caracteres.",
    "enfoque": "productiva",
    "duracion_periodos": 8,
    "materiales_nivel": "basicos",
    "costo_aprox": "bs_0_10",
    "requiere_salir_aula": false,
    "fuera_aula_descripcion": "",
    "momentos": {
      "Práctica":   "Qué hacen los estudiantes, en concreto. 3-6 líneas.",
      "Teoría":     "Qué se conceptualiza y cómo. 3-6 líneas.",
      "Valoración": "Sobre qué se reflexiona y con qué preguntas. 2-4 líneas.",
      "Producción": "Qué producen y cómo se muestra. 2-4 líneas."
    },
    "recursos": [
      { "tipo": "material", "titulo": "Juego de llaves mixtas" },
      { "tipo": "texto",    "titulo": "Manual del fabricante del motor" }
    ],
    "criterios": {
      "SER":   ["Criterio 1", "Criterio 2"],
      "SABER": ["Criterio 1", "Criterio 2", "Criterio 3"],
      "HACER": ["Criterio 1", "Criterio 2", "Criterio 3"]
    }
  }
]
```

### Valores permitidos (si usas otro, la carga se rechaza)

- `enfoque`: `ludica` · `investigativa` · `cultural` · `productiva` · `creativa` · `integrada`
  → en carreras técnicas casi siempre `productiva`; usa `investigativa` si el módulo es de
  diagnóstico o análisis, y `creativa` si es de diseño.
- `materiales_nivel`: `basicos` · `naturales` · `tecnologicos` · `mixto`
- `costo_aprox`: `bs_0_10` · `bs_10_30` · `bs_30_mas` (bolivianos, por estudiante)
- `recursos[].tipo`: `texto` · `video` · `material` · `juego` · `digital` · `recurso_natural`
- `duracion_periodos`: número entero. Usa el `periodos_sugeridos` del módulo como referencia.
- `requiere_salir_aula`: `true` sólo si de verdad hay que salir (visita a taller, mercado,
  empresa). Si es `true`, explica a dónde en `fuera_aula_descripcion`.

### Los criterios de evaluación

- **Exactamente tres dimensiones: SER, SABER, HACER.** No incluyas DECIDIR: en este documento
  esa dimensión no lleva criterio, va por otra vía.
- Cantidad: **SER 2 · SABER 3 · HACER 3**.
- Cada criterio es **una frase observable**, algo que la maestra pueda ver y valorar. Empieza
  por un verbo en tercera persona.
  - Bien: «Aplica el torque especificado al ajustar los pernos de culata».
  - Mal: «Comprende la importancia del torque» (no se ve; no se puede evaluar).
- SER mira actitudes y valores en el trabajo (responsabilidad, cuidado del equipo, trabajo en
  equipo, puntualidad, seguridad). SABER mira comprensión de fundamentos y procedimientos.
  HACER mira la ejecución técnica.

## Cómo trabajar

- **Ve por lotes**, agrupando por carrera y año, y entrega un JSON por lote. Es preferible un
  lote pequeño e impecable a los 69 módulos apurados.
- **Una secuencia por módulo.** Ni más ni menos.
- Antes de entregar cada lote, verifica: ¿es JSON válido? ¿están los cuatro momentos en cada
  objeto? ¿el `modulo_id` está copiado tal cual? ¿los valores de las listas cerradas son los
  permitidos?
- Aprovecha el `objetivo_holistico` y el `perfil_egreso` del módulo: la secuencia debe tirar
  hacia ese perfil. Un módulo de primer año prepara la base; uno de sexto ya debe llegar a
  gestionar y resolver con autonomía.

## Lo que hace bueno este trabajo

Que una maestra de Mecánica Automotriz de un colegio rural abra su plan y encuentre algo que
de verdad puede hacer el lunes con lo que tiene en el taller — y que al leerlo reconozca su
oficio, no un texto genérico que podría hablar de cualquier cosa.
