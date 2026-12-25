# Revisión de calidad de las 1.069 secuencias (2026-12-25)

`python3 scripts/secuencias-oficiales/revisar.py` compara cada secuencia de
`datos/*.tsv` con su enunciado oficial (`temas.json`, que sale de los Planes y
Programas). Se mide por tema:

- **Cobertura**: qué parte de las palabras propias del enunciado oficial
  (5 letras o más, sin palabras vacías, por raíz) aparece en los cuatro momentos.
- **SABER/HACER nombran el tema**: si el criterio de SABER o el de HACER usa alguna
  palabra del enunciado o del título breve.
- **Textos repetidos**: el mismo texto en más de un tema.

## Lo que se encontró

| Medida | Antes | Después |
|---|---|---|
| Cobertura media del enunciado oficial en los momentos | 0,83 | 0,83 |
| Temas con SABER o HACER que no nombran el tema | 56 | 39 |
| Temas con SABER, HACER o un momento repetido de otro tema | 307 | 77 |

- **Los momentos están bien alineados con el programa.** Cobertura media de 0,83.
  Los 50 temas con cobertura baja se revisaron a mano: son siglas o paráfrasis
  correctas («MRU» por «Movimiento Rectilíneo Uniforme», «MCM» por «Mínimo Común
  Múltiplo», «Amor sin violencia» por «Despatriarcalizando el amor»), no temas
  equivocados. Una muestra al azar de 14 secuencias completas también estaba
  bien: el contenido de Teoría coincide con el enunciado oficial.
- **El problema real estaba en HACER y en la Producción.** 329 criterios de HACER,
  4 de SABER y 91 Producciones eran genéricos y salían iguales en muchos temas:
  «Elabora líneas del tiempo.» (28 temas), «Resuelve ejercicios.» (14),
  «Elabora informes.», «Elaboramos un cuadro comparativo» (11). En un PDC
  impreso el maestro no sabe qué evalúa «Resuelve problemas.». Ahora los 403
  nombran el tema: «Resuelve problemas de estequiometría de soluciones.»,
  «Elabora líneas del tiempo sobre la decena trágica.». Se generaron con una regla
  (verbo + «sobre/de» + tema) y se revisaron uno por uno; 190 se reescribieron a
  mano porque la regla no sonaba natural.

## Lo que queda, a propósito

- **SER se repite** («Desarrolla la mirada crítica.» en 37 temas, «Valora el
  razonamiento lógico.» en 34). Un criterio actitudinal puede ser general, y en
  el PDC entran sólo 2, así que no se tocó.
- **Educación Física, «Disciplina deportiva del contexto»**: el enunciado oficial
  es el mismo en 1.° a 6.° de Secundaria («De acuerdo a la disciplina y
  contexto»), así que la secuencia también. La disciplina la elige el maestro.
