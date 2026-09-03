#!/usr/bin/env python3
"""Informe de revisión: qué temas quedarían al ABRIR los módulos de BTH.

En BTH la unidad del catálogo es el MÓDULO y un trimestre tiene uno o dos, así
que la ventana de temas del PDC se ve casi vacía. Pero dentro de cada módulo el
desglose oficial trae sus temas numerados (1., 2., 3.) con sus subtemas debajo
(1.1, 1.2…). Este informe muestra, carrera por carrera y trimestre a trimestre,
qué vería el maestro si esos temas se ofrecieran como elegibles — que es lo que
hace `src/lib/contenidosModulares.js`.

No toca la base ni genera migraciones: sólo lee los CSV de `extraer_bth.py` y
escribe un Markdown para revisar antes de cambiar nada.

    python scripts/contenidos-oficiales/informe_bth_temas.py
"""
import csv
import io
import re
import sys
from pathlib import Path

# La consola de Windows va en cp1252 y el informe lleva flechas y tildes.
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')

AQUI = Path(__file__).resolve().parent
SALIDA = AQUI / 'salida-bth'
DESTINO = SALIDA / 'informe-temas-bth.md'

TEMA = re.compile(r'^[•\s-]*(\d+)\.\s+(.+)$')
SUBTEMA = re.compile(r'^[•\s-]*(\d+)\.(\d+)\.?\s+(.+)$')

SIGLAS = {'ISO', 'TIC', 'TICS', 'RCP', 'VOS', 'EPP', 'BPM', 'HACCP', 'GPS', 'PC', 'TV'}
ROMANOS = {'I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X'}


def titular(texto):
    """Misma regla que `titular()` en contenidosModulares.js."""
    limpio = ' '.join(str(texto or '').split())
    if not limpio or limpio != limpio.upper():
        return limpio
    palabras = []
    for p in limpio.split(' '):
        desnudo = ''.join(c for c in p if c.isalnum())
        if desnudo.upper() in SIGLAS or desnudo.upper() in ROMANOS or any(c.isdigit() for c in desnudo):
            palabras.append(p)
        else:
            palabras.append(p.lower())
    palabras[0] = palabras[0][:1].upper() + palabras[0][1:]
    return ' '.join(palabras)


def temas_de(desglose):
    """Los temas de primer nivel de un módulo, con sus subtemas."""
    temas = []
    for linea in str(desglose or '').split('\n'):
        linea = linea.strip()
        if not linea:
            continue
        sub = SUBTEMA.match(linea)
        if sub:
            padre = next((t for t in temas if t['n'] == sub.group(1)), None)
            if padre:
                padre['subtemas'].append(sub.group(3).strip())
            continue
        tema = TEMA.match(linea)
        if tema:
            # El subtema puede venir pegado al título si el desglose no trajo el
            # salto de línea; el título acaba donde empieza el primer «N.N».
            partes = re.split(r'\s(?=\d+\.\d+\.?\s)', tema.group(2))
            temas.append({
                'n': tema.group(1),
                'titulo': partes[0].strip(),
                'subtemas': [re.sub(r'^\d+\.\d+\.?\s*', '', x).strip() for x in partes[1:] if x.strip()],
            })
    return temas


def filas():
    """Todas las filas de los CSV extraídos, sin repetir módulos."""
    vistos = set()
    for csvf in sorted(SALIDA.glob('*.csv')):
        with open(csvf, encoding='utf-8-sig', newline='') as f:
            for fila in csv.DictReader(f, delimiter=';'):
                clave = (fila.get('area'), fila.get('grado'), fila.get('trimestre'), fila.get('titulo'))
                if clave in vistos:
                    continue
                vistos.add(clave)
                yield fila


def main():
    porCarrera = {}
    for fila in filas():
        carrera = fila.get('area') or '—'
        porCarrera.setdefault(carrera, []).append(fila)

    lineas = [
        '# BTH · qué temas aparecerían al abrir los módulos',
        '',
        'Cada módulo del catálogo trae dentro sus temas numerados. Hoy el maestro sólo puede',
        'elegir el módulo entero, y por eso la ventana se ve vacía. Abajo, lo que vería si los',
        'temas fuesen elegibles: **el módulo en negrita y debajo sus temas**, tal como salen del',
        'PDF oficial (`planes-programas-bth-2023.pdf`).',
        '',
        'Revisa sobre todo: que ningún tema esté partido a la mitad, que no se cuele un subtema',
        'como tema, y que los títulos se lean bien.',
        '',
    ]

    resumen = []
    for carrera in sorted(porCarrera):
        mods = porCarrera[carrera]
        total_temas = 0
        lineas.append(f'## {carrera}')
        lineas.append('')
        for anio in sorted({m.get('grado', '') for m in mods}):
            lineas.append(f'### {anio}')
            for tri in sorted({m.get('trimestre', '') for m in mods if m.get('grado') == anio}):
                enCelda = [m for m in mods if m.get('grado') == anio and m.get('trimestre') == tri]
                temasCelda = 0
                lineas.append('')
                lineas.append(f'**Trimestre {tri}**')
                lineas.append('')
                for m in enCelda:
                    temas = temas_de(m.get('descripcion') or '')
                    temasCelda += len(temas)
                    lineas.append(f'- **{m.get("titulo")}**  _(módulo)_')
                    for t in temas:
                        subs = f' · {len(t["subtemas"])} subtemas' if t['subtemas'] else ' · sin subtemas'
                        lineas.append(f'    - {titular(t["titulo"])}{subs}')
                total_temas += temasCelda
                lineas.append('')
                lineas.append(f'  → hoy: {len(enCelda)} elegible(s) · con la mejora: **{temasCelda}**')
            lineas.append('')
        resumen.append((carrera, len(mods), total_temas))
        lineas.append('')

    cabecera = ['| Carrera | Módulos (hoy) | Temas dentro | Multiplica por |', '|---|---:|---:|---:|']
    for carrera, mods, temas in sorted(resumen, key=lambda x: -x[2]):
        factor = f'{temas / mods:.1f}×' if mods else '—'
        cabecera.append(f'| {carrera} | {mods} | {temas} | {factor} |')
    lineas[9:9] = cabecera + ['']

    DESTINO.write_text('\n'.join(lineas), encoding='utf-8')
    print(f'{DESTINO}: {sum(t for _, _, t in resumen)} temas de {sum(m for _, m, _ in resumen)} módulos')
    for carrera, mods, temas in sorted(resumen, key=lambda x: -x[2]):
        print(f'  {carrera:28s} {mods:3d} módulos → {temas:3d} temas')


if __name__ == '__main__':
    main()
