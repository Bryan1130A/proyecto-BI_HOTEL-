import random
import os
from datetime import date, timedelta
from typing import List, Tuple

import mysql.connector
import psycopg2
from psycopg2.extras import execute_values

import os

MYSQL_CONFIG = {
    'host': os.getenv('MYSQL_HOST', 'localhost'),
    'port': int(os.getenv('MYSQL_PORT', 3309)),
    'user': 'root',
    'password': 'root123',
    'database': 'hotel_gestion',
    'charset': 'utf8mb4',
    'autocommit': True,
}

PG_CONFIG = {
    'host': os.getenv('PG_HOST', 'localhost'),
    'port': int(os.getenv('PG_PORT', 5434)),
    'user': 'hoteluser',
    'password': 'hotel123',
    'database': 'hotel_operaciones',
}

random.seed(42)


def add_months(year: int, month: int, offset: int) -> Tuple[int, int]:
    total_months = (year * 12 + (month - 1)) + offset
    new_year = total_months // 12
    new_month = (total_months % 12) + 1
    return new_year, new_month


def next_mysql_id(cursor, table: str, pk: str) -> int:
    cursor.execute(f'SELECT COALESCE(MAX({pk}), 0) FROM {table}')
    return int(cursor.fetchone()[0]) + 1


def next_pg_id(cursor, table: str, pk: str) -> int:
    cursor.execute(f'SELECT COALESCE(MAX({pk}), 0) FROM {table}')
    return int(cursor.fetchone()[0]) + 1


def generar_mysql() -> None:
    conn = mysql.connector.connect(**MYSQL_CONFIG)
    cursor = conn.cursor()

    hotel_ids = [1, 2, 3]
    ciudades = ['Bogotá', 'Cartagena', 'Medellín', 'Cali', 'Barranquilla']

    # Más metas mensuales por hotel y periodo
    start_id = next_mysql_id(cursor, 'meta_mensual', 'id_meta')
    meta_rows = []
    base_year, base_month = 2024, 1
    for hotel_id in hotel_ids:
        for i in range(60):
            year, month = add_months(base_year, base_month, i)
            period = date(year, month, 1)
            meta_rows.append((start_id, hotel_id, period, round(65 + (hotel_id * 2) + (i % 8) + random.uniform(0, 4), 2), round(900000 + (i * 45000) + (hotel_id * 120000) + random.uniform(0, 100000), 2)))
            start_id += 1
    cursor.executemany(
        'INSERT INTO meta_mensual (id_meta, id_hotel, periodo, meta_ocupacion, meta_ingresos) VALUES (%s, %s, %s, %s, %s)',
        meta_rows,
    )

    # Presupuestos mensuales más amplios
    start_id = next_mysql_id(cursor, 'presupuesto', 'id_presupuesto')
    presupuesto_rows = []
    for hotel_id in hotel_ids:
        for i in range(60):
            year, month = add_months(base_year, base_month, i)
            period = date(year, month, 1)
            presupuesto_rows.append((start_id, hotel_id, period, round(950000 + (hotel_id * 85000) + (i * 60000) + random.uniform(0, 200000), 2), random.choice(['APROBADO', 'PENDIENTE', 'REVISAR'])))
            start_id += 1
    cursor.executemany(
        'INSERT INTO presupuesto (id_presupuesto, id_hotel, periodo, monto, estado) VALUES (%s, %s, %s, %s, %s)',
        presupuesto_rows,
    )

    # Encuestas muy extensas para análisis de satisfacción
    start_id = next_mysql_id(cursor, 'encuesta', 'id_encuesta')
    encuesta_rows = []
    for i in range(1000):
        hotel_id = random.choice(hotel_ids)
        id_huesped = 100 + i + 1
        fecha = date(2024, 1, 1) + timedelta(days=i % 365)
        puntuacion = random.randint(3, 5)
        comentario = random.choice([
            'Excelente experiencia',
            'Servicio muy atento',
            'Habitación limpia y cómoda',
            'Buena ubicación',
            'Excelente desayuno',
            'Atención rápida',
            'Muy buena relación precio-calidad',
            'Recomendado para viajes de negocios',
        ])
        encuesta_rows.append((start_id, hotel_id, id_huesped, fecha, puntuacion, comentario))
        start_id += 1
    cursor.executemany(
        'INSERT INTO encuesta (id_encuesta, id_hotel, id_huesped, fecha, puntuacion, comentario) VALUES (%s, %s, %s, %s, %s, %s)',
        encuesta_rows,
    )

    # Eventos extra para mayor cobertura de negocio
    start_id = next_mysql_id(cursor, 'evento', 'id_evento')
    evento_rows = []
    for i in range(120):
        hotel_id = random.choice(hotel_ids)
        nombre = f'Evento {i + 1} - {random.choice(ciudades)}'
        tipo = random.choice(['Congreso', 'Festival', 'Networking', 'Taller', 'Boda'])
        inicio = date(2025, 1, 1) + timedelta(days=i * 8)
        fin = inicio + timedelta(days=2)
        capacidad = random.randint(80, 300)
        ingreso = round(300000 + (i * 45000) + random.uniform(0, 150000), 2)
        evento_rows.append((start_id, hotel_id, nombre, tipo, inicio, fin, capacidad, ingreso))
        start_id += 1
    cursor.executemany(
        'INSERT INTO evento (id_evento, id_hotel, nombre, tipo_evento, fecha_inicio, fecha_fin, capacidad, ingreso_estimado) VALUES (%s, %s, %s, %s, %s, %s, %s, %s)',
        evento_rows,
    )

    conn.close()
    print('Datos MySQL generados: meta_mensual, presupuesto, encuesta y evento')


def generar_postgres() -> None:
    conn = psycopg2.connect(**PG_CONFIG)
    cursor = conn.cursor()

    hotel_ids = [1, 2, 3]
    tipo_habitacion_ids = [1, 2, 3]
    nombres = ['Juan', 'Carlos', 'Laura', 'Sofía', 'Mateo', 'Daniela', 'Andrea', 'Miguel', 'Valeria', 'Pedro']
    apellidos = ['García', 'Martínez', 'López', 'Rojas', 'Pérez', 'Torres', 'Ramírez', 'Sánchez', 'Díaz', 'Castro']
    canales = ['Directo', 'Booking', 'Expedia', 'Agencia', 'OTA']

    start_id = next_pg_id(cursor, 'operaciones.habitacion', 'id_habitacion')
    habitacion_rows = []
    for i in range(200):
        hotel_id = hotel_ids[i % len(hotel_ids)]
        numero = f'{100 + i + 1:03d}'
        piso = (i % 8) + 1
        tipo_id = tipo_habitacion_ids[i % len(tipo_habitacion_ids)]
        estado = random.choice(['DISPONIBLE', 'OCUPADA', 'MANTENIMIENTO'])
        habitacion_rows.append((start_id, hotel_id, numero, piso, tipo_id, estado))
        start_id += 1
    execute_values(
        cursor,
        'INSERT INTO operaciones.habitacion (id_habitacion, id_hotel, numero, piso, id_tipo_habitacion, estado) VALUES %s',
        habitacion_rows,
    )

    start_id = next_pg_id(cursor, 'operaciones.huesped', 'id_huesped')
    huesped_rows = []
    for i in range(1000):
        documento = f'{1000000000 + i:010d}'
        nombre = random.choice(nombres)
        apellido = random.choice(apellidos)
        ciudad = random.choice(['Bogotá', 'Cartagena', 'Medellín', 'Cali', 'Barranquilla'])
        nacimiento = date(1980, 1, 1) + timedelta(days=i % 3650)
        huesped_rows.append((start_id, documento, nombre, apellido, f'{nombre.lower()}.{apellido.lower()}@mail.com', ciudad, nacimiento, True))
        start_id += 1
    execute_values(
        cursor,
        'INSERT INTO operaciones.huesped (id_huesped, documento, nombres, apellidos, email, ciudad, fecha_nacimiento, activo) VALUES %s',
        huesped_rows,
    )

    start_id = next_pg_id(cursor, 'operaciones.reserva', 'id_reserva')
    reserva_rows = []
    for i in range(1000):
        huesped_id = 101 + (i % 250)
        hotel_id = hotel_ids[i % len(hotel_ids)]
        fecha_reserva = date(2025, 1, 1) + timedelta(days=i % 180)
        checkin = fecha_reserva + timedelta(days=2)
        checkout = checkin + timedelta(days=3)
        estado = random.choice(['CONFIRMADA', 'COMPLETADA', 'CANCELADA'])
        adultos = random.randint(1, 3)
        menores = random.randint(0, 2)
        canal = random.choice(canales)
        total = round(250000 + (i * 8000) + random.uniform(0, 200000), 2)
        reserva_rows.append((start_id, huesped_id, hotel_id, fecha_reserva, checkin, checkout, estado, adultos, menores, canal, total))
        start_id += 1
    execute_values(
        cursor,
        'INSERT INTO operaciones.reserva (id_reserva, id_huesped, id_hotel, fecha_reserva, fecha_checkin, fecha_checkout, estado, adultos, menores, canal, total_reserva) VALUES %s',
        reserva_rows,
    )

    start_id = next_pg_id(cursor, 'operaciones.factura', 'id_factura')
    factura_rows = []
    for i in range(1000):
        reserva_id = 1 + (i % 300)
        fecha = date(2025, 1, 1) + timedelta(days=i % 300)
        monto = round(200000 + (i * 6000) + random.uniform(0, 120000), 2)
        estado = random.choice(['PAGADA', 'PENDIENTE'])
        factura_rows.append((start_id, reserva_id, fecha, monto, estado))
        start_id += 1
    execute_values(
        cursor,
        'INSERT INTO operaciones.factura (id_factura, id_reserva, fecha_emision, monto, estado) VALUES %s',
        factura_rows,
    )

    start_id = next_pg_id(cursor, 'operaciones.evento', 'id_evento')
    evento_rows = []
    for i in range(250):
        hotel_id = hotel_ids[i % len(hotel_ids)]
        nombre = f'Evento Operacional {i + 1}'
        tipo = random.choice(['Congreso', 'Festival', 'Networking', 'Taller', 'Boda'])
        inicio = date(2025, 1, 1) + timedelta(days=i * 7)
        fin = inicio + timedelta(days=2)
        capacidad = random.randint(80, 250)
        ingreso = round(600000 + (i * 40000) + random.uniform(0, 200000), 2)
        evento_rows.append((start_id, hotel_id, nombre, tipo, inicio, fin, capacidad, ingreso))
        start_id += 1
    execute_values(
        cursor,
        'INSERT INTO operaciones.evento (id_evento, id_hotel, nombre, tipo_evento, fecha_inicio, fecha_fin, capacidad, ingreso_estimado) VALUES %s',
        evento_rows,
    )

    conn.commit()
    conn.close()
    print('Datos PostgreSQL generados: habitacion, huesped, reserva, factura y evento')


if __name__ == '__main__':
    generar_mysql()
    generar_postgres()
    print('Generación de datos completada.')
