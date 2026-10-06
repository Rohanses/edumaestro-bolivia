# Módulos humanísticos de EPJA

Sacan de `_material-fuente/fuentes-oficiales-sep/05-alternativa-epja/planes-programas-epja-2023.pdf`
los módulos de secundaria (pp. 28-40) y los MIF de primaria (pp. 16-19), y escriben
`src/lib/ceaHumanisticaDatos.js`. Ver `docs/CEA-PLAN-SEMESTRAL.md` §7.

```sh
python scripts/cea-humanistica/parse_sec.py 29 41 <dir>/sec.json
python scripts/cea-humanistica/parse_prim.py <dir>/prim.json
python scripts/cea-humanistica/generar_datos.py <dir> src/lib/ceaHumanisticaDatos.js
npx prettier --write src/lib/ceaHumanisticaDatos.js
```

Las columnas se separan por los bordes verticales de la tabla, y en primaria las filas de área
por los bordes horizontales. Las erratas del PDF que se corrigen están en `generar_datos.py`.
