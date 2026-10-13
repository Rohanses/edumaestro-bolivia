#!/usr/bin/env python3
"""Índice de los Cuadernos de Actividades 2025 de Primaria → src/lib/cuadernosActividades2025Datos.js

Los cuadernos del Ministerio (Comunicación y Lenguajes, Ciencias Naturales y
Matemática, 1° a 6°) pesan 35-280 MB y no se versionan: viven en
`_material-fuente/fuentes-oficiales-sep/pdf_to_markdown_files/`. De cada uno sale
SÓLO el índice: área, trimestre, título del tema tal como lo imprime el cuaderno y
las páginas impresas donde están sus actividades. No se copia ninguna actividad.

Uso (necesita `pdftotext`, de poppler-utils):
    python3 scripts/cuadernos-actividades/generar.py

Trampas que ya costaron tiempo:
  · El índice de 5° no lleva puntos guía («Título      35»); los demás sí, y en
    ellos el número de página a veces sale cortado («Ángulos........»). Por eso la
    página no se toma del índice: se busca el título en el cuerpo, en una página
    cuya cabecera diga el área y el trimestre («Matemática 4° - Primer Trimestre»).
  · Un título largo ocupa dos renglones y sólo el segundo trae el número.
  · El trimestre no siempre está al lado de su bloque; se cuenta por orden: cada
    vez que el índice vuelve a «Comunicación y Lenguajes» empieza un trimestre.
  · La página impresa no es la del PDF: la portada corre la cuenta (1 en casi
    todos, 3 en 3°). El desfase se deduce de los temas cuyo número sí se lee.
"""
import collections
import json
import re
import subprocess
import tempfile
import unicodedata
from pathlib import Path

RAIZ = Path(__file__).resolve().parents[2]
CARPETA = RAIZ / '_material-fuente' / 'fuentes-oficiales-sep' / 'pdf_to_markdown_files'
SALIDA = RAIZ / 'src' / 'lib' / 'cuadernosActividades2025Datos.js'
GRADOS = [('1°', '1ro'), ('2°', '2do'), ('3°', '3ro'), ('4°', '4to'), ('5°', '5to'), ('6°', '6to')]
AREAS = ['Comunicación y Lenguajes', 'Ciencias Naturales', 'Matemática']
TRIM = {1: 'Primer', 2: 'Segundo', 3: 'Tercer'}


def norm(s):
    s=unicodedata.normalize('NFD',s.lower()); s=''.join(c for c in s if unicodedata.category(c)!='Mn')
    return re.sub(r'[^a-z0-9]+',' ',s).strip()
def parse(contenido, grado):
    pages=contenido.split('\f')
    # TOC
    toc_i=next(i for i,p in enumerate(pages) if 'ÍNDICE' in p)
    toc='\n'.join(pages[toc_i:toc_i+3])
    toc=toc[toc.index('ÍNDICE'):toc.index('Bibliograf')]
    entries=[];area=None;trim=0;buf=''
    con_puntos='....' in toc
    for ln in toc.split('\n'):
        t=re.sub(r'^\s*([123]°)?\s*(Trimestre)?\s*','',ln).rstrip()
        t=re.sub(r'\s+',' ',t).strip()
        if not t or t in('ÍNDICE','Presentación') or t.startswith('Presentación'): continue
        if t in AREAS:
            if t=='Comunicación y Lenguajes': trim+=1
            area=t; buf=''; continue
        m=re.match(r'^(.*?)\s*\.{3,}[\s\.]*(\d*)\s*$',t)
        if not m:
            m2=re.match((r'^(.*?\S)\s{2,}(\d{1,3})$' if con_puntos else r'^(.*?\S)\s+(\d{1,3})$'),re.sub(r'^\s*([123]°)?\s*(Trimestre)?\s*','',ln).rstrip())
            if m2: m=re.match(r'^(.*)\|(\d*)$',re.sub(r'\s+',' ',m2.group(1))+'|'+m2.group(2))
        if m:
            title=(buf+' '+m.group(1)).strip().rstrip(' .'); buf=''
            entries.append(dict(area=area,trimestre=trim,titulo=title,toc=int(m.group(2)) if m.group(2) else None))
        else:
            buf=(buf+' '+t).strip()
    # find start page per entry
    npages=[norm(p) for p in pages]
    for e in entries:
        key=norm(e['titulo'])
        words=key.split()
        cand=[]
        for k in (len(words),8,6,4):
            pref=' '.join(words[:k])
            if len(pref)<8: continue
            hdr=norm(f"{e['area']} {grado} {TRIM[e['trimestre']]} Trimestre")
            cand=[i for i in range(toc_i+2,len(pages)) if pref in npages[i] and norm(e['area']) in npages[i] and norm(TRIM[e['trimestre']]+' trimestre') in npages[i]]
            if cand: break
        e['pdf']=cand[0] if cand else None
    offs=collections.Counter(e['pdf']-e['toc'] for e in entries if e['pdf'] is not None and e['toc'])
    off=offs.most_common(1)[0][0]
    for e in entries:
        if e['toc'] and (e['pdf'] is None or e['pdf']-e['toc']!=off):
            # trust the TOC when it has a full number
            e['pdf']=e['toc']+off
    # printed pages
    for e in entries: e['ini']=e['pdf']-off if e['pdf'] is not None else None
    # end = next start - 1 (sorted by ini)
    srt=sorted([e for e in entries if e['ini']],key=lambda e:e['ini'])
    bib=next(i for i in range(len(pages)-1,0,-1) if 'Bibliograf' in pages[i])-off
    for a,b in zip(srt,srt[1:]+[None]):
        a['fin']=max(a['ini'],(b['ini']-1) if b else bib-1)
    return entries,off,offs


def texto(pdf):
    with tempfile.NamedTemporaryFile(suffix='.txt') as tmp:
        subprocess.run(['pdftotext', '-layout', str(pdf), tmp.name], check=True)
        return Path(tmp.name).read_text(encoding='utf-8')


def main():
    datos = {}
    for grado, sufijo in GRADOS:
        pdf = CARPETA / f'Cuaderno de Actividades-{sufijo}_primaria-2025.pdf'
        temas, desfase, _ = parse(texto(pdf), grado)
        sin_pagina = [t['titulo'] for t in temas if t['ini'] is None]
        if sin_pagina:
            raise SystemExit(f'{grado}: temas sin página: {sin_pagina}')
        datos[grado] = [
            {'area': t['area'], 'trimestre': t['trimestre'], 'titulo': t['titulo'],
             'paginas': [t['ini'], t['fin']]}
            for t in temas
        ]
        cuenta = collections.Counter((t['area'], t['trimestre']) for t in temas)
        print(grado, len(temas), 'temas · desfase', desfase, '·',
              ' '.join(f'{a[:4]}T{tr}:{n}' for (a, tr), n in sorted(cuenta.items())))
    js = (
        '// GENERADO por scripts/cuadernos-actividades/generar.py: no editar a mano.\n'
        '// Índice de los Cuadernos de Actividades 2025 de Primaria (Ministerio de\n'
        '// Educación): por grado, el área, el trimestre, el título del tema como lo\n'
        '// imprime el cuaderno y las páginas impresas [desde, hasta].\n'
        'export const CUADERNOS_ACTIVIDADES_2025 = {\n'
        + ''.join(
            f"  '{grado}': [\n"
            + ''.join(
                f"    {{ area: {json.dumps(t['area'], ensure_ascii=False)}, trimestre: {t['trimestre']}, "
                f"titulo: {json.dumps(t['titulo'], ensure_ascii=False)}, paginas: [{t['paginas'][0]}, {t['paginas'][1]}] }},\n"
                for t in temas)
            + '  ],\n'
            for grado, temas in datos.items())
        + '}\n'
    )
    SALIDA.write_text(js, encoding='utf-8')
    print('→', SALIDA.relative_to(RAIZ))


if __name__ == '__main__':
    main()
