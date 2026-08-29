# Secuencias didácticas de BTH — trabajo repartido

BTH tiene **69 módulos y ninguna secuencia didáctica**. Sin secuencias, «Armar mi plan» no
tiene nada que proponerle al maestro: le entrega la tabla vacía y que la escriba él. Esto es
lo que falta para que BTH esté al nivel de Primaria y Secundaria (1417 y 2700 secuencias).

Son 69 piezas de redacción. El reparto es: **otra IA redacta el contenido, este paquete se
encarga del resto.**

## Por qué no se le pide SQL a quien redacta

Una secuencia no es una fila suelta: enlaza por UUID cuatro momentos que viven en otra tabla,
más sus criterios y sus recursos. Si quien redacta genera el SQL, un enlace mal puesto ensucia
el catálogo **de producción**. Por eso entrega **JSON plano** —sólo pedagogía— y
`cargar_secuencias.py` construye los enlaces, escapa el texto y evita duplicados.

## Los cuatro pasos

```sh
# 1. Preparar el material (necesita SUPABASE_ACCESS_TOKEN)
python scripts/secuencias-bth/preparar.py
```

Genera `modulos.json` (los 69 módulos con su carrera, año, trimestre, objetivo holístico y
perfil de egreso) y `ejemplos.json` (tres secuencias reales de Secundaria, como listón de
calidad). Los datos van de la base al disco **sin pasar por el contexto de ningún modelo**.

**2. Encargar la redacción.** Entrega a la otra IA estos tres archivos:

- `PROMPT.md` — el encargo completo: qué es una secuencia, las reglas, el formato exacto y los
  valores permitidos.
- `modulos.json` — qué hay que desarrollar.
- `ejemplos.json` — contra qué se compara la calidad.

Que trabaje **por lotes** (por carrera y año) y devuelva un archivo JSON por lote. Guárdalos en
`respuestas/`.

```sh
# 3. Validar SIN tocar nada
python scripts/secuencias-bth/cargar_secuencias.py scripts/secuencias-bth/respuestas/*.json

# 4. Cargar, cuando la validación salga limpia
python scripts/secuencias-bth/cargar_secuencias.py scripts/secuencias-bth/respuestas/*.json --aplicar
```

## Qué revisa el validador

Rechaza el lote entero si algo falla, y dice exactamente qué:

- `modulo_id` que no existe, repetido, o cuyo **título no coincide** — así se cazan los cruces
  de filas, que es el error más caro y el más difícil de ver a ojo.
- Valores fuera de las listas cerradas (`enfoque`, `materiales_nivel`, `costo_aprox`, tipo de
  recurso).
- Momentos que falten, vengan cortos o traigan **emojis o markdown** (señal de que el texto se
  copió del chat sin revisar).
- `DECIDIR` entre los criterios: en el PDC esa dimensión no lleva criterio.
- Criterios por debajo de SER 2 · SABER 3 · HACER 3, o demasiado cortos para ser observables.

Es idempotente: los módulos que ya tienen secuencia se saltan, así que volver a correrlo no
duplica nada.

## Después de cargar

Comprueba en la aplicación con un PDC de BTH real que «Armar mi plan» ya propone los cuatro
momentos, los recursos y los criterios. Y revisa a mano **dos o tres secuencias por carrera**:
el validador comprueba la forma, no si la pedagogía es buena.

## Para CEA

El mismo paquete sirve cambiando `NIVEL` en los dos scripts. CEA tiene 57 módulos y sólo 4 con
contenido desarrollado, pero **aún no lo usa ningún maestro**, así que BTH va primero: ahí ya
hay PDC creados.
