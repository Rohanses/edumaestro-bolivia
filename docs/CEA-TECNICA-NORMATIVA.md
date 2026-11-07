# CEA · Educación Técnica Tecnológica Productiva: lo que dice la norma

Apuntes verificados **leyendo los PDF oficiales**, no de memoria ni de resúmenes.
Existe para no repetir la investigación y para que quien desarrolle los apartados de CEA
tenga la referencia al lado.

Fuentes leídas directamente:

- **Lineamientos Curriculares de la Educación de Personas Jóvenes y Adultas** (2023) —
  <https://www.minedu.gob.bo/files/DGEA/ETTP.pdf>, 92 páginas.
- **RM 0001/2026, Subsistema de Educación Alternativa y Especial** —
  <https://www.minedu.gob.bo/files/documentos-normativos/resoluciones-ministeriales/3_RM_0001_EDUCACIN_ALTERNATIVA_Y_ESPECIAL.pdf>, 56 páginas.

> Para leerlos hace falta `pdfplumber`; este entorno no lo traía y se instala con
> `python -m ensurepip && python -m pip install pdfplumber`. Un extractor casero no
> sirve: los PDF del Ministerio usan fuentes con codificación propia y sale ilegible.

---

## 1. La malla: cuatro semestres, veinte módulos de 100 horas

Lineamientos §5.18. Es la estructura completa de la formación técnica:

| Semestre | Nivel | Módulos | Carga |
|---|---|---|---:|
| 1er | **Técnico Básico** | I a V | 500 h |
| 2do | **Técnico Auxiliar** | VI a X | 500 h |
| 3er | **Técnico Medio I** | XI a XV | 500 h |
| 4to | **Técnico Medio II** | XVI a XX | 500 h |

Cada módulo son **100 horas**. Los módulos se numeran con romanos, de I a XX, corridos a lo
largo de los dos años.

**El quinto módulo de cada semestre no es un módulo más:**

| | Módulo | Qué es |
|---|---|---|
| 1er semestre | V | **EMERGENTE**, según la región y el contexto |
| 2do semestre | X | **EMERGENTE**, según la región y el contexto |
| 3er semestre | XV | **EMPRENDIMIENTO PRODUCTIVO** |
| 4to semestre | XX | **MODALIDADES DE GRADUACIÓN** |

Los módulos emergentes los define el facilitador con la comunidad a partir del diagnóstico
del contexto: por definición **no están en los Planes y Programas** y no pueden precargarse.

## 2. Perfiles de egreso por nivel

Lineamientos §5.17.3. Son perfiles **del nivel**, distintos de los perfiles por carrera que
traen los Planes y Programas. La progresión es explícita:

- **Técnico Básico** — conocimientos y destrezas *básicos*; liderazgo aplicado al trabajo con
  iniciativas de emprendimiento individuales, familiares o comunitarias.
- **Técnico Auxiliar** — capacidades *integrales*, «con mayor profundidad y precisión», ya
  desde la especialidad; implementa emprendimientos productivos.
- **Técnico Medio** — capacidades *especializadas* según estándares de calidad; realiza «con
  autonomía y liderazgo» la gestión, administración, supervisión y control de procesos.

Esa gradación —básico → integral → especializado, y ejecutar → implementar → gestionar— es la
que debería notarse al redactar objetivos y criterios de cada nivel.

## 3. Las ocho áreas técnicas

Lineamientos §5.17.3.1: Comercial, Agropecuaria, Artes, Deportes, Industrial, Salud,
Servicios y Turismo. Cada una agrupa carreras. Las tres cargadas en la app —Gastronomía,
Mecánica Automotriz y Contaduría General— pertenecen a Servicios, Industrial y Comercial
respectivamente.

## 4. El instrumento se llama «Plan Curricular por módulos»

RM 0001/2026, **Art. 28.I.a.2**: a partir de los Lineamientos, los Planes y Programas y el
Reglamento de Evaluación, los maestros elaboran el **Plan Curricular por módulos**. No es un
PDC: el PDC es de Educación Regular.

El **POA** lo elabora el CEA (Art. 28.I.a.1) y se remite en **formato digital** a la Dirección
Distrital **hasta el primer trimestre** (Art. 28.II). Por eso el Objetivo General POA encabeza
la planificación modular: es el marco del centro dentro del cual vive cada módulo.

## 5. Evaluación

Lineamientos §5.9. La evaluación en EPJA es a la vez **cualitativa y cuantitativa**,
participativa y comunitaria —involucra al participante, al facilitador, al director y a la
comunidad— y es **integral por las cuatro dimensiones: Ser, Saber, Hacer y Decidir**.

Esto es lo que separa a CEA del PDC de Regular, donde DECIDIR no lleva criterio (Art. 29 II de
la RM 0001/2026 de Regular lo manda a la autoevaluación). En EPJA DECIDIR se evalúa con
criterio propio, y por eso la planificación modular lo trae en su columna de evaluación.

## 6. Qué cambió en 2026

De la RM 0001/2026 y su presentación oficial:

1. **La planificación institucional se simplifica y se centraliza en el POA**; las actividades
   anuales bajan de diez a cuatro.
2. **Los informes extensos se sustituyen por reportes ejecutivos digitales** (Art. 34, reporte
   ejecutivo de cierre de gestión).
3. **Las carreras con transitabilidad a Educación Superior pasan de 6 a 14.**
4. Se elimina el certificado de nacimiento como requisito de inscripción.
5. Entran lineamientos de **Educación Diversa** para soldados, marineros, trabajadoras del
   hogar y personas en contextos de encierro.

## 7. Una confusión que conviene no repetir

Los **diez componentes** del módulo —ámbitos de aprendizaje, tema generador, PSP, campos y
áreas, dimensiones, momentos metodológicos, recursos, criterios, producto— son de los
**Módulos Integrados de la formación HUMANÍSTICA** (los MIF y MIE de §5.13), no de la
formación técnica.

La formación técnica se planifica con la tabla de seis columnas que usan los centros:

| Unidad temática | Contenidos mínimos | Metodología | Recursos educativos | Tiempo | Evaluación |
|---|---|---|---|---|---|

Comprobado contra una planificación modular real de un CEA. Meterle a la técnica los diez
componentes de la humanística sería inventar un instrumento que nadie pide.

## 7 bis. Los dos formatos que circulan, y qué respalda a cada uno

La app ofrece dos plantillas para CEA técnico. No es indecisión: es que las dos circulan y
ninguna deroga a la otra.

| | Origen | Año | Columnas |
|---|---|---|---|
| **Modular** | Planificación real de un CEA en ejercicio | 2026 | Unidad temática · Contenidos mínimos · Metodología · Recursos · Tiempo · Evaluación |
| **Semestral por módulos** | [Guía Metodológica del Viceministerio](https://www.minedu.gob.bo/files/publicaciones/veaye/GUIA-PLANIFICACION-ALTERNATIVA.pdf), p. 33 | **2018** | Campos de saberes · Tema generador · Módulo y temas · Objetivo holístico del módulo · **Producto** |

**Cuidado con llamar «oficial» a la segunda.** Se comprobó que:

- La Guía es de **2018** y se declara a sí misma «Documento de trabajo».
- Los **Lineamientos EPJA 2023** describen los componentes del módulo pero **no traen plantilla
  tabulada**.
- Los **Planes y Programas Técnicos 2023** traen caracterización, objetivos por nivel y módulos,
  pero **tampoco traen plantilla**.
- La **RM 0001/2026** sólo **nombra** el instrumento («Plan Curricular por módulos», Art. 28.I.a.2)
  y remite a los tres documentos anteriores, sin fijar columnas.

No se encontró una plantilla posterior que la reemplace ni una disposición que la derogue. Por
eso se ofrece rotulada por su fuente y su año, y la decisión queda en el facilitador, que sabe
qué le pide su dirección distrital.

## 8. Qué implica para la aplicación

Pendientes que salen de esta lectura, en orden de valor:

1. **Numerar los módulos (I a XX)** y rotularlos como tales: es como los nombra la malla y como
   los busca el facilitador.
2. **El quinto módulo de cada semestre es especial.** El emergente lo escribe el facilitador
   —no se puede precargar—, y los de Emprendimiento Productivo y Modalidades de Graduación
   tienen contenido propio. Hoy la app los trata como uno más.
3. **Semestre y Gestión**, y el módulo, faltan como campos del formulario.
4. **Los objetivos y criterios deberían graduarse** por nivel siguiendo §5.17.3: ejecutar en
   Básico, implementar en Auxiliar, gestionar en Medio.
5. Revisar si Gastronomía, Mecánica Automotriz y Contaduría General están entre las **14
   carreras con transitabilidad**: cambia lo que se le promete al participante.
