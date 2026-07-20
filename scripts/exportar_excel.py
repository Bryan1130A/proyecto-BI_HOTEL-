import os
import sys
from pathlib import Path

import pandas as pd
import mysql.connector
import psycopg2

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / 'datos_excel'
DATA_DIR.mkdir(parents=True, exist_ok=True)

import os

MYSQL_CONFIG = {
    'host': os.getenv('MYSQL_HOST', 'localhost'),
    'port': int(os.getenv('MYSQL_PORT', 3309)),
    'user': 'root',
    'password': 'root123',
    'database': 'hotel_gestion',
}

PG_CONFIG = {
    'host': os.getenv('PG_HOST', 'localhost'),
    'port': int(os.getenv('PG_PORT', 5434)),
    'user': 'hoteluser',
    'password': 'hotel123',
    'database': 'hotel_operaciones',
}

MYSQL_TABLES = ['hotel', 'temporada', 'meta_mensual', 'presupuesto', 'campania', 'encuesta', 'evento']
PG_TABLES = ['operaciones.hotel', 'operaciones.tipo_habitacion', 'operaciones.habitacion', 'operaciones.huesped', 'operaciones.reserva', 'operaciones.factura', 'operaciones.evento']


def read_mysql(table_name: str) -> pd.DataFrame:
    conn = mysql.connector.connect(**MYSQL_CONFIG)
    try:
        return pd.read_sql_query(f'SELECT * FROM {table_name}', conn)
    finally:
        conn.close()


def read_postgres(table_name: str) -> pd.DataFrame:
    conn = psycopg2.connect(**PG_CONFIG)
    try:
        return pd.read_sql_query(f'SELECT * FROM {table_name}', conn)
    finally:
        conn.close()


def export_gestion_excel():
    with pd.ExcelWriter(DATA_DIR / 'Gestion.xlsx', engine='openpyxl') as writer:
        for table_name in MYSQL_TABLES:
            df = read_mysql(table_name)
            df.to_excel(writer, sheet_name=table_name[:31], index=False)
        summary = pd.DataFrame({'tabla': MYSQL_TABLES, 'filas': [len(read_mysql(t)) for t in MYSQL_TABLES]})
        summary.to_excel(writer, sheet_name='Resumen', index=False)


def export_operaciones_excel():
    with pd.ExcelWriter(DATA_DIR / 'Operaciones.xlsx', engine='openpyxl') as writer:
        for table_name in PG_TABLES:
            df = read_postgres(table_name)
            df.to_excel(writer, sheet_name=table_name.replace('.', '_')[:31], index=False)
        summary = pd.DataFrame({'tabla': PG_TABLES, 'filas': [len(read_postgres(t)) for t in PG_TABLES]})
        summary.to_excel(writer, sheet_name='Resumen', index=False)


if __name__ == '__main__':
    export_gestion_excel()
    export_operaciones_excel()
    print('Archivos Excel generados en:', DATA_DIR)
