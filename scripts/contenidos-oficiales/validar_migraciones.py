#!/usr/bin/env python3
"""Valida que las migraciones oficiales se puedan partir sin perder filas."""
import importlib.util
from pathlib import Path

SCRIPTS = Path(__file__).resolve().parent
RAIZ = SCRIPTS.parents[1]
spec = importlib.util.spec_from_file_location('cargar', SCRIPTS / 'cargar.py')
cargar = importlib.util.module_from_spec(spec)
spec.loader.exec_module(cargar)

archivos = sorted((RAIZ / 'supabase' / 'migrations').glob(
    '2026-08-18-contenidos-oficiales-*.sql'))
total = 0
for archivo in archivos:
    original = archivo.read_text(encoding='utf-8')
    filas = sum(1 for linea in original.splitlines() if linea.startswith("  ('"))
    lotes = cargar.partir(archivo)
    filas_lotes = sum(
        sum(1 for linea in lote.splitlines() if linea.startswith("  ('"))
        for lote in lotes
    )
    if filas != filas_lotes:
        raise SystemExit(f'{archivo.name}: {filas} filas originales != {filas_lotes} partidas')
    if any(len(lote.encode('utf-8')) > 100_000 for lote in lotes):
        raise SystemExit(f'{archivo.name}: un lote supera 100 KB')
    total += filas
    print(f'{archivo.name}: {filas} filas, {len(lotes)} lotes')

print(f'Total: {total} filas en {len(archivos)} migraciones')
