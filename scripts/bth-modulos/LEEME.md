# Actividades propias por módulo de BTH

Antes, cada semana de un PDC de BTH tomaba uno de los 12 momentos genéricos de su
carrera, rotando: Gestión Ambiental recibía textos de parcela y establo aun en
Derecho Laboral. Aquí cada módulo trae sus cuatro momentos (Práctica, Teoría,
Producción, Valoración) y un criterio por dimensión (SER, SABER, HACER).

- `datos/NN-*.tsv`: `área|grado|trimestre|módulo|P|T|Pr|V|SER|SABER|HACER`.
  El módulo se busca por área, grado, trimestre y título **exactos** del catálogo.
- `datos/00-comunes*.tsv`: `módulo|P|T|Pr|V|SER|SABER|HACER`. Valen para todo
  módulo de BTH con ese título (comunes a varias carreras e Instrumento Musical
  Cuerda/Percusión/Viento). `{carrera}` se cambia por el área.
- `{tema}` en P, T y Pr lo reemplaza el PDC por el tema de la semana (`ponerTema`).
- `python3 generar.py` valida y escribe
  `supabase/migrations/2026-12-26-actividades-modulos-bth.sql`. Los bloques de
  cada carrera van antes que los comunes, así el texto propio gana.

Cobertura (2026-12-26, contra la base): 1141 de 1150 módulos sin momentos propios.
Se dejan fuera a propósito los 7 de Lengua Originaria (regla del proyecto: no se
llena) y una fila basura de Danza Folklórica 6.° («DOCUMENTOS CURRICULARES DEL
SISTEMA EDUCATIVO PLURINACIONAL 2023», pie de página del PDF).
