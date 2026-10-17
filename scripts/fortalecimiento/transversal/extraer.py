"""Pasa el «Banco de actividades transversales» (documento del usuario, 15-10-2026)
a JSON. Uso: python3 -I extraer.py <banco.md> > actividades.json"""
import json, re, sys

MATERIA = {'Comunicación y Lenguajes': 'cyl', 'Matemática': 'mat', 'Ciencias Naturales': 'cn', 'Ciencias Sociales': 'cs'}
CAP = {'ORAL': 'oral', 'LECT': 'lect', 'ESCR': 'escr', 'MATE': 'mate', 'INDA': 'inda'}
CAMPOS = {'Contenido': 'contenido', 'Integración': 'integracion', 'Momento y duración': 'momento',
          'Materiales': 'materiales', 'Cómo realizarla': 'pasos', 'Rol de la familia': 'familia',
          'Evidencia observable': 'evidencia', 'Adaptación': 'adaptacion'}

texto = open(sys.argv[1], encoding='utf-8').read()
salida, nivel, grado, materia, dominio, act = [], None, None, None, None, None
for linea in texto.splitlines():
    if m := re.match(r'^## (Inicial|Primaria) — (\d)\.º', linea):
        nivel, grado, materia = m.group(1), int(m.group(2)), ('ini' if m.group(1) == 'Inicial' else None)
    elif m := re.match(r'^### (.+)$', linea):
        if m.group(1) in MATERIA:
            materia = MATERIA[m.group(1)]
    elif m := re.match(r'^\*\*Dominio:\*\* (.+)$', linea):
        dominio = m.group(1).strip()
    elif m := re.match(r'^##### (.+) \(([A-Z0-9-]+)\)$', linea):
        cap = CAP[m.group(2).split('-')[-2]]
        act = {'id': m.group(2), 'nivel': nivel, 'grado': grado, 'materia': materia, 'capacidad': cap,
               'dominio': dominio, 'titulo': m.group(1).strip()}
        salida.append(act)
    elif act and (m := re.match(r'^- \*\*([^*]+):\*\* (.+)$', linea)) and m.group(1) in CAMPOS:
        act[CAMPOS[m.group(1)]] = m.group(2).strip()
for a in salida:
    mom, dur, apoyo = [x.strip() for x in a.pop('momento').split('·')]
    a.update(momento=mom, duracion=dur, apoyo=apoyo)
json.dump(salida, sys.stdout, ensure_ascii=False, indent=1)
