import sys
from datetime import datetime
from typing import List, Tuple

import mysql.connector
import psycopg2
from psycopg2.extras import execute_values

MYSQL_CONFIG = {
    'host': 'localhost',
    'port': 3309,
    'user': 'root',
    'password': 'root123',
    'database': 'hotel_gestion',
    'charset': 'utf8mb4',
    'autocommit': True,
}

PG_SOURCE_CONFIG = {
    'host': 'localhost',
    'port': 5434,
    'user': 'hoteluser',
    'password': 'hotel123',
    'database': 'hotel_operaciones',
}

PG_STAGE_CONFIG = {
    'host': 'localhost',
    'port': 5452,
    'user': 'hoteluser',
    'password': 'hotel123',
    'database': 'datawarehouse',
}

MONTH_NAMES = {
    1: 'Enero', 2: 'Febrero', 3: 'Marzo', 4: 'Abril', 5: 'Mayo', 6: 'Junio',
    7: 'Julio', 8: 'Agosto', 9: 'Septiembre', 10: 'Octubre', 11: 'Noviembre', 12: 'Diciembre',
}


def read_mysql_hotel() -> List[Tuple]:
    conn = mysql.connector.connect(**MYSQL_CONFIG)
    cur = conn.cursor()
    cur.execute('SELECT id_hotel, nombre, ciudad, categoria, activo FROM hotel')
    rows = cur.fetchall()
    conn.close()
    return rows


def read_mysql_encuestas() -> List[Tuple]:
    conn = mysql.connector.connect(**MYSQL_CONFIG)
    cur = conn.cursor()
    cur.execute('SELECT id_encuesta, id_hotel, id_huesped, fecha, puntuacion, comentario FROM encuesta')
    rows = cur.fetchall()
    conn.close()
    return rows


def read_pg_reservas() -> List[Tuple]:
    conn = psycopg2.connect(**PG_SOURCE_CONFIG)
    cur = conn.cursor()
    cur.execute('SELECT id_reserva, id_huesped, id_hotel, fecha_reserva, fecha_checkin, fecha_checkout, estado, adultos, menores, canal, total_reserva FROM operaciones.reserva')
    rows = cur.fetchall()
    conn.close()
    return rows


def read_pg_eventos() -> List[Tuple]:
    conn = psycopg2.connect(**PG_SOURCE_CONFIG)
    cur = conn.cursor()
    cur.execute('SELECT id_evento, id_hotel, nombre, tipo_evento, fecha_inicio, fecha_fin, capacidad, ingreso_estimado FROM operaciones.evento')
    rows = cur.fetchall()
    conn.close()
    return rows


def load_stage(conn_stage) -> None:
    cur = conn_stage.cursor()

    cur.execute('TRUNCATE TABLE stg.stage_reservas RESTART IDENTITY')
    cur.execute('TRUNCATE TABLE stg.stage_eventos RESTART IDENTITY')
    cur.execute('TRUNCATE TABLE stg.stage_encuestas RESTART IDENTITY')
    cur.execute('TRUNCATE TABLE stg.dw_dim_hotel RESTART IDENTITY')
    cur.execute('TRUNCATE TABLE stg.dw_dim_tiempo RESTART IDENTITY')
    cur.execute('TRUNCATE TABLE stg.dw_fact_reserva RESTART IDENTITY')
    cur.execute('TRUNCATE TABLE stg.dw_fact_evento RESTART IDENTITY')

    hoteles = read_mysql_hotel()
    hoteles_rows = [(hid, nombre, ciudad, categoria) for hid, nombre, ciudad, categoria, activo in hoteles]
    execute_values(cur, 'INSERT INTO stg.dw_dim_hotel (id_hotel, nombre, ciudad, categoria) VALUES %s', hoteles_rows)

    reservas = read_pg_reservas()
    stage_reservas = []
    dw_fact_reservas = []
    for row in reservas:
        id_reserva, id_huesped, id_hotel, fecha_reserva, fecha_checkin, fecha_checkout, estado, adultos, menores, canal, total_reserva = row
        anio = fecha_checkin.year if fecha_checkin else fecha_reserva.year
        stage_reservas.append((id_reserva, id_hotel, None, id_huesped, None, fecha_checkin, fecha_checkout, total_reserva, estado, anio))
        dw_fact_reservas.append((id_reserva, id_hotel, float(total_reserva), anio, estado))
    execute_values(cur, 'INSERT INTO stg.stage_reservas (id_reserva, id_hotel, hotel, id_huesped, huesped, fecha_checkin, fecha_checkout, total_reserva, estado, anio) VALUES %s', stage_reservas)
    execute_values(cur, 'INSERT INTO stg.dw_fact_reserva (id_reserva, id_hotel, total_reserva, anio, estado) VALUES %s', dw_fact_reservas)

    eventos = read_pg_eventos()
    stage_eventos = []
    dw_fact_eventos = []
    for row in eventos:
        id_evento, id_hotel, nombre, tipo_evento, fecha_inicio, fecha_fin, capacidad, ingreso_estimado = row
        anio = fecha_inicio.year if fecha_inicio else datetime.now().year
        stage_eventos.append((id_evento, id_hotel, None, nombre, tipo_evento, fecha_inicio, fecha_fin, capacidad, ingreso_estimado))
        dw_fact_eventos.append((id_evento, id_hotel, nombre, tipo_evento, float(ingreso_estimado), anio))
    execute_values(cur, 'INSERT INTO stg.stage_eventos (id_evento, id_hotel, hotel, nombre_evento, tipo_evento, fecha_inicio, fecha_fin, capacidad, ingreso_estimado) VALUES %s', stage_eventos)
    execute_values(cur, 'INSERT INTO stg.dw_fact_evento (id_evento, id_hotel, nombre_evento, tipo_evento, ingreso_estimado, anio) VALUES %s', dw_fact_eventos)

    encuestas = read_mysql_encuestas()
    stage_encuestas = []
    for row in encuestas:
        id_encuesta, id_hotel, id_huesped, fecha, puntuacion, comentario = row
        stage_encuestas.append((id_encuesta, id_hotel, None, id_huesped, puntuacion, comentario, fecha))
    execute_values(cur, 'INSERT INTO stg.stage_encuestas (id_encuesta, id_hotel, hotel, id_huesped, puntuacion, comentario, fecha) VALUES %s', stage_encuestas)

    tiempo_rows = []
    seen = set()
    for row in reservas:
        id_reserva, id_huesped, id_hotel, fecha_reserva, fecha_checkin, fecha_checkout, estado, adultos, menores, canal, total_reserva = row
        for fecha in [fecha_reserva, fecha_checkin, fecha_checkout]:
            if fecha and (fecha.year, fecha.month, fecha.day) not in seen:
                seen.add((fecha.year, fecha.month, fecha.day))
                tiempo_rows.append((int(fecha.strftime('%Y%m%d')), fecha, fecha.year, fecha.month, MONTH_NAMES[fecha.month]))
    for row in eventos:
        id_evento, id_hotel, nombre, tipo_evento, fecha_inicio, fecha_fin, capacidad, ingreso_estimado = row
        for fecha in [fecha_inicio, fecha_fin]:
            if fecha and (fecha.year, fecha.month, fecha.day) not in seen:
                seen.add((fecha.year, fecha.month, fecha.day))
                tiempo_rows.append((int(fecha.strftime('%Y%m%d')), fecha, fecha.year, fecha.month, MONTH_NAMES[fecha.month]))
    execute_values(cur, 'INSERT INTO stg.dw_dim_tiempo (id_tiempo, fecha, anio, mes, nombre_mes) VALUES %s', tiempo_rows)

    conn_stage.commit()
    cur.close()
    conn_stage.close()


def main() -> None:
    conn_stage = psycopg2.connect(**PG_STAGE_CONFIG)
    load_stage(conn_stage)
    print('Transformación completada: datos cargados en el stage y DW de la base datawarehouse')


if __name__ == '__main__':
    main()
