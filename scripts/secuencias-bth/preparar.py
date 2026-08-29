#!/usr/bin/env python3
"""Arma el paquete de trabajo para redactar las secuencias de BTH.

POR QUÉ EXISTE: BTH tiene 69 módulos y NINGUNA secuencia didáctica, así que
«Armar mi plan» no puede proponer nada y el maestro recibe la tabla vacía. Son
69 piezas de redacción: trabajo volumétrico que conviene delegar.

Este script deja en disco lo que la otra IA necesita, SIN que los datos pasen
por el contexto de nadie: `modulos.json` (lo que hay que desarrollar) y
`ejemplos.json` (secuencias reales de Secundaria, para calibrar tono y largo).
Sólo imprime conteos.

    python scripts/secuencias-bth/preparar.py

Necesita SUPABASE_ACCESS_TOKEN, igual que scripts/contenidos-oficiales/cargar.py.
"""
import json
import re
import sys
import unicodedata
from pathlib import Path

AQUI = Path(__file__).resolve().parent
sys.path.insert(0, str(AQUI.parent / 'contenidos-oficiales'))
from cargar import consultar  # noqa: E402  (necesita el sys.path de arriba)


def filas(sql):
    ok, texto = consultar(sql)
    if not ok:
        print(f'ERROR: {texto}')
        sys.exit(1)
    return json.loads(texto)


def main():
    # ── Los módulos a desarrollar, con el contexto que da sentido a cada uno ──
    modulos = filas("""
        SELECT c.id, c.area AS carrera, c.grado AS anio, c.trimestre,
               c.titulo AS modulo, c.semana_sugerida, c.periodos_sugeridos,
               (SELECT h.texto FROM public.cat_objetivos_holisticos h
                 WHERE h.nivel='BTH' AND h.area=c.area AND h.grado=c.grado
                   AND h.trimestre=c.trimestre LIMIT 1) AS objetivo_holistico,
               (SELECT p.texto FROM public.cat_perfiles_salida p
                 WHERE p.nivel='BTH' AND p.area=c.area LIMIT 1) AS perfil_egreso
        FROM public.cat_contenidos c
        WHERE c.nivel='BTH'
        ORDER BY c.area, c.grado, c.trimestre, c.semana_sugerida
    """)

    # ── Tres secuencias REALES de Secundaria: el listón de calidad ──
    ejemplos = filas("""
        SELECT s.titulo, s.descripcion_corta, s.enfoque, s.duracion_periodos,
               s.materiales_nivel, s.requiere_salir_aula,
               (SELECT json_agg(json_build_object('momento', m.momento, 'texto', m.texto,
                                                  'duracion_aprox', m.duracion_aprox)
                                ORDER BY m.momento)
                  FROM public.cat_momentos_formativos m
                 WHERE m.id IN (s.practica_id, s.teoria_id, s.valoracion_id, s.produccion_id)
               ) AS momentos,
               c.titulo AS contenido, c.area, c.grado
        FROM public.cat_secuencias_didacticas s
        JOIN public.cat_contenidos c ON c.id = s.contenido_id
        WHERE c.nivel='Secundaria' AND s.practica_id IS NOT NULL
        LIMIT 3
    """)

    (AQUI / 'modulos.json').write_text(
        json.dumps(modulos, ensure_ascii=False, indent=2), encoding='utf-8')
    (AQUI / 'ejemplos.json').write_text(
        json.dumps(ejemplos, ensure_ascii=False, indent=2), encoding='utf-8')

    # ── Lotes por carrera y AÑO ────────────────────────────────────────────
    # Se entrega un lote por vez a quien redacta. Por carrera entera no: 36
    # módulos de Contaduría en una sola tanda salen genéricos al final. Y
    # partidos así no hay forma de que se crucen dos carreras.
    lotes = AQUI / 'lotes'
    lotes.mkdir(exist_ok=True)
    for viejo_json in lotes.glob('*.json'):
        viejo_json.unlink()

    def corto(t):
        t = unicodedata.normalize('NFKD', t).encode('ascii', 'ignore').decode()
        return re.sub(r'[^a-z0-9]+', '-', t.lower()).strip('-')

    grupos = {}
    for m in modulos:
        grupos.setdefault((m['carrera'], m['anio']), []).append(m)

    # Los chicos primero: el primer lote sirve para calibrar antes de los grandes.
    for (carrera, anio), items in sorted(grupos.items(), key=lambda kv: (len(kv[1]), kv[0])):
        nombre = f'{corto(carrera)}--{corto(anio)}.json'
        (lotes / nombre).write_text(json.dumps(items, ensure_ascii=False, indent=2),
                                    encoding='utf-8')

    carreras = sorted({m['carrera'] for m in modulos})
    sin_holistico = sum(1 for m in modulos if not m.get('objetivo_holistico'))
    print(f'modulos.json  → {len(modulos)} módulos · {len(carreras)} carreras')
    for c in carreras:
        print(f'   · {c}: {sum(1 for m in modulos if m["carrera"] == c)}')
    if sin_holistico:
        print(f'   ⚠ {sin_holistico} sin objetivo holístico de contexto')
    print(f'ejemplos.json → {len(ejemplos)} secuencias de muestra')
    print(f'lotes/        → {len(grupos)} archivos, de {min(len(v) for v in grupos.values())} '
          f'a {max(len(v) for v in grupos.values())} módulos cada uno')


if __name__ == '__main__':
    main()
