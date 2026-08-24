"""Rutas compartidas del extractor de contenidos oficiales.

Los PDF pesados viven en `_material-fuente/` y los archivos intermedios junto a
estos scripts. Resolver todo desde `__file__` permite ejecutar el pipeline desde
cualquier directorio, tanto en Windows como en Linux.
"""
from pathlib import Path

SCRIPTS = Path(__file__).resolve().parent
RAIZ = SCRIPTS.parents[1]
FUENTES = RAIZ / '_material-fuente' / 'fuentes-oficiales-sep' / '01-prioridad-b'
PDF_PRIMARIA = FUENTES / 'programas-primaria' / 'planes-programas-primaria-2023.pdf'
PDF_SECUNDARIA = FUENTES / 'programas-secundaria' / 'planes-programas-secundaria-2023.pdf'
MIGRACIONES = RAIZ / 'supabase' / 'migrations'


def intermedio(nombre):
    return SCRIPTS / nombre
