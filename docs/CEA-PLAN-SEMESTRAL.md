# CEA · Planificación semestral: lo que dice la norma y qué falta en la app

Investigación del 05-10-2026, a pedido del usuario («para el CEA teníamos que extender para
crear planes semestrales»). Leída de los PDF oficiales con `pdfplumber`, no de memoria.
Complementa [`CEA-TECNICA-NORMATIVA.md`](CEA-TECNICA-NORMATIVA.md).

Fuentes:

- **Lineamientos Curriculares EPJA 2023** (`_material-fuente/.../lineamientos-epja-2023.pdf`).
- **Planes y Programas EPJA 2023**, humanística y técnica (misma carpeta).
- **RM 0001/2026, Subsistema de Educación Alternativa y Especial** (minedu.gob.bo).

---

## 1. En EPJA el tiempo es el SEMESTRE, no el trimestre

- «La formación de la Educación de Personas Jóvenes y Adultas […] tiene como tiempo referencial
  **el semestre académico que representa 5 meses calendario**» (Lineamientos §5.8, p. 52).
- Primaria EPJA: 4 semestres (2 años). Secundaria EPJA: 6 semestres (3 años). Técnica: 4
  semestres (Técnico Básico, Auxiliar, Medio I, Medio II).
- Período de 40 minutos. Lunes a viernes, **cuatro períodos diarios en Humanística y cinco en
  Técnica** (RM 0001/2026 Alternativa, art. 31).

**Calendario 2026** (RM 0001/2026 Alternativa, art. 12):

| | Diagnóstico | Desarrollo curricular | Cierre administrativo |
|---|---|---|---|
| 1er semestre | 2 al 6 de febrero | 9 de febrero al 29 de junio | 30 de junio al 6 de julio |
| 2do semestre | 13 al 17 de julio | 20 de julio al 1 de diciembre | 2 al 11 de diciembre |

## 2. Qué se planifica

- **RM 0001/2026 Alternativa, art. 28.I.a.2:** los maestros elaboran el **Plan Curricular por
  módulos** a partir de Lineamientos, Planes y Programas y Reglamento de Evaluación. No fija
  columnas.
- **Lineamientos §5.9.3 (p. 54):** la evaluación diagnóstica permite «ajustar la
  **planificación curricular semestral/anual, de módulo**». Son dos niveles: el del semestre y
  el del módulo.
- La evaluación comunitaria «es recomendable realizarla **al final del módulo o semestre**».

## 3. Cuánto dura un módulo

**Técnica** (Lineamientos §5.18, p. 83, y cuadro de carga, p. 71):

- 5 módulos por semestre, de 100 h cada uno: **500 h por semestre**.
- Carga de referencia: 5 períodos diarios, 25 semanales, **100 mensuales, 500 semestrales** →
  **un módulo ≈ un mes**.
- El V y el X son **emergentes** (los define el centro con la comunidad; no se precargan), el XV
  es **Emprendimiento Productivo** y el XX **Modalidades de Graduación**.

**Humanística secundaria** (Planes y Programas EPJA, p. 25-26):

- Cada etapa (Aplicados, Complementarios, Especializados) es un año con **Módulo 1 y Módulo 2
  por área**, de 100 h. En el **1er semestre** van Ciencias Naturales y Matemática; en el
  **2do**, Comunicación y Lenguajes y Ciencias Sociales (más los emergentes): 400 h por semestre.
- Carga: 2 períodos diarios por área, 10 semanales, 40 mensuales, 200 semestrales (dos módulos).

**Humanística primaria** (Planes y Programas EPJA, p. 13):

- Módulos Integrados Fundamentales (MIF) de 80 a 120 h y Emergentes (MIE) de 40 a 60 h: 4 o 5
  por semestre, 400 h. La duración del módulo es variable según el tema generador
  (Lineamientos p. 62).

## 4. Cómo está la app hoy (05-10-2026)

- CEA pasa por el flujo del PDC regular: **trimestre 1-3 y N° de PDC 1-3**, cuatro semanas.
  En la base hay 9 planes de CEA de 4 facilitadores, todos así («Trimestre 3 · PDC 1»).
- El catálogo reparte los 5 módulos de cada etapa técnica en «trimestres» 1-3 de forma
  artificial (`CONTRATO-CEA-BTH.md` lo pedía así).
- El semestre es un **campo de texto libre** del formulario; el módulo (`modulo_numero`) existe
  pero no ordena nada.
- El formato **`modular_semestre`** (el módulo completo del semestre, columnas Contenidos ·
  Temas generadores · Actividades articuladas al POA · Producto · Tiempo) **está programado pero
  fuera del selector** (`niveles: []` en `formatosPDC.js`) por no estar pulido.
- El cuaderno ya maneja semestres para EPJA (`config.sistema === 'epja'`).

## 5. Propuesta

1. **Plan de módulo** (lo de hoy, bien rotulado): en CEA se elige **Semestre (1.º/2.º de la
   gestión)** y **Módulo** (I-XX en técnica; Módulo 1/2 del área en humanística) en vez de
   trimestre y N° de PDC. El plan cubre el mes del módulo con las unidades temáticas de su
   desglose.
2. **Plan semestral** (nuevo): un documento por carrera/área, etapa y semestre con **todos los
   módulos del semestre**: objetivo holístico de cada módulo, unidades temáticas, producto,
   **tiempo en meses** (sale del calendario de la RM) y criterios en las **cuatro dimensiones**,
   DECIDIR incluido (en EPJA lleva criterio propio). Los módulos emergentes quedan para que los
   escriba el facilitador; Emprendimiento y Graduación, con su contenido. (El formato
   `modular_semestre` resultó ser de UN módulo, no del semestre: el plan semestral es nuevo.)
3. Primero técnica (los módulos ya están en el catálogo), después humanística.

## 6. Hecho el 06-10-2026 (formación técnica)

- **Plan de módulo** («Nuevo PDC» → CEA → carrera técnica): se elige **Semestre de la gestión**
  y **Módulo** (con su número I-XX y su título) en vez de trimestre y N° de PDC. Los temas
  sugeridos son las unidades de ESE módulo. Se guarda en `trimestre` (semestre 1-2) y `num_pdc`
  (módulo 1-5), sin migración. El siguiente pasa del módulo 5 al 1 del otro semestre.
- **Plan semestral** (página `plan-semestral-cea`, también desde «El semestre completo» en el
  paso 1): los 5 módulos con unidades, objetivo holístico graduado por nivel, producto,
  criterios Ser · Saber · Hacer · Decidir y tiempo calculado del calendario. Se guarda con
  `num_pdc = 9` y `pdc_areas.cea_semestral.areas` = los módulos, así la base cobra lo mismo que
  la app (`materias_de_pdc`: 5 módulos → tope de 4 créditos). Guardar es gratis.
- Datos: 79 de 80 etapas técnicas traen 5 módulos; Gastronomía · Técnico Básico trae 6 (uno sin
  desglose) y `modulosDeEtapa` lo descarta para no numerar un «VI» que es de Auxiliar.

Pendiente: la **humanística** (módulos por área en secundaria, MIF/MIE en primaria), que se
organiza distinto.
