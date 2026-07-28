import random
import os
from datetime import date, timedelta
from typing import Tuple

import mysql.connector
import psycopg2
from psycopg2.extras import execute_values

MYSQL_CONFIG = {
    'host': os.getenv('MYSQL_HOST', 'localhost'),
    'port': int(os.getenv('MYSQL_PORT', 3309)),
    'user': 'root',
    'password': 'root123',
    'database': 'hotel_gestion',
    'charset': 'utf8mb4',
    'autocommit': False,
}

PG_CONFIG = {
    'host': os.getenv('PG_HOST', 'localhost'),
    'port': int(os.getenv('PG_PORT', 5434)),
    'user': 'hoteluser',
    'password': 'hotel123',
    'database': 'hotel_operaciones',
}

random.seed(42)


def add_months(year: int, month: int, offset: int):
    total = (year * 12 + month - 1) + offset
    return total // 12, total % 12 + 1


def fecha_random(inicio=2025, fin=2027):
    anio = random.randint(inicio, fin)
    mes = random.randint(1, 12)
    dia = random.randint(1, 28)
    return date(anio, mes, dia)


def next_mysql_id(cursor, table, pk):
    cursor.execute(f"SELECT COALESCE(MAX({pk}),0) FROM {table}")
    return cursor.fetchone()[0] + 1


def next_pg_id(cursor, table, pk):
    cursor.execute(f"SELECT COALESCE(MAX({pk}),0) FROM {table}")
    return cursor.fetchone()[0] + 1


def generar_mysql():

    conn = mysql.connector.connect(**MYSQL_CONFIG)
    cursor = conn.cursor()

    hotel_ids = [1,2,3]

    ciudades = [
        "Bogotá",
        "Cartagena",
        "Medellín",
        "Cali",
        "Barranquilla"
    ]

    # ---------------- META MENSUAL ----------------

    start = next_mysql_id(cursor,"meta_mensual","id_meta")

    metas=[]

    base_year=2025
    base_month=1

    for hotel in hotel_ids:

        for i in range(36):

            y,m = add_months(base_year,base_month,i)

            metas.append((
                start,
                hotel,
                date(y,m,1),
                round(random.uniform(65,95),2),
                round(random.uniform(900000,3000000),2)
            ))

            start+=1

    cursor.executemany("""
    INSERT INTO meta_mensual
    (id_meta,id_hotel,periodo,meta_ocupacion,meta_ingresos)
    VALUES(%s,%s,%s,%s,%s)
    """,metas)


    # ---------------- PRESUPUESTO ----------------

    start = next_mysql_id(cursor,"presupuesto","id_presupuesto")

    presup=[]

    for hotel in hotel_ids:

        for i in range(36):

            y,m = add_months(base_year,base_month,i)

            presup.append((
                start,
                hotel,
                date(y,m,1),
                round(random.uniform(1200000,4500000),2),
                random.choice([
                    "APROBADO",
                    "PENDIENTE",
                    "REVISAR"
                ])
            ))

            start+=1

    cursor.executemany("""
    INSERT INTO presupuesto
    (id_presupuesto,id_hotel,periodo,monto,estado)
    VALUES(%s,%s,%s,%s,%s)
    """,presup)


    # ---------------- ENCUESTAS ----------------

    start = next_mysql_id(cursor,"encuesta","id_encuesta")

    encuestas=[]

    comentarios=[
        "Excelente experiencia",
        "Muy buena atención",
        "Servicio rápido",
        "Hotel limpio",
        "Excelente desayuno",
        "Muy recomendable",
        "Habitación cómoda",
        "Volvería nuevamente"
    ]

    for _ in range(1000):

        encuestas.append((
            start,
            random.choice(hotel_ids),
            random.randint(101,1100),
            fecha_random(),
            random.randint(3,5),
            random.choice(comentarios)
        ))

        start+=1

    cursor.executemany("""
    INSERT INTO encuesta
    (id_encuesta,id_hotel,id_huesped,fecha,puntuacion,comentario)
    VALUES(%s,%s,%s,%s,%s,%s)
    """,encuestas)


    # ---------------- EVENTOS ----------------

    start = next_mysql_id(cursor,"evento","id_evento")

    eventos=[]

    tipos=[
        "Congreso",
        "Festival",
        "Networking",
        "Taller",
        "Boda"
    ]

    for i in range(150):

        inicio=fecha_random()

        fin=inicio+timedelta(days=random.randint(1,3))

        eventos.append((
            start,
            random.choice(hotel_ids),
            f"Evento {i+1}",
            random.choice(tipos),
            inicio,
            fin,
            random.randint(80,350),
            round(random.uniform(300000,3000000),2)
        ))

        start+=1

    cursor.executemany("""
    INSERT INTO evento
    (id_evento,id_hotel,nombre,tipo_evento,fecha_inicio,fecha_fin,capacidad,ingreso_estimado)
    VALUES(%s,%s,%s,%s,%s,%s,%s,%s)
    """,eventos)

    conn.commit()
    conn.close()

    print("Datos MySQL generados correctamente")

def generar_postgres():

    conn = psycopg2.connect(**PG_CONFIG)
    cursor = conn.cursor()

    hotel_ids = [1, 2, 3]
    tipo_habitacion_ids = [1, 2, 3]

    nombres = [
        "Juan","Carlos","Laura","Sofía","Mateo",
        "Daniela","Andrea","Miguel","Valeria","Pedro"
    ]

    apellidos = [
        "García","Martínez","López","Rojas",
        "Pérez","Torres","Ramírez","Sánchez",
        "Díaz","Castro"
    ]

    ciudades = [
        "Bogotá",
        "Cartagena",
        "Medellín",
        "Cali",
        "Barranquilla"
    ]

    canales = [
        "Directo",
        "Booking",
        "Expedia",
        "Agencia",
        "OTA"
    ]

    # ================= HABITACIONES =================

    start = next_pg_id(cursor,
        "operaciones.habitacion",
        "id_habitacion"
    )

    habitaciones = []

    for i in range(200):

        habitaciones.append((
            start,
            random.choice(hotel_ids),
            str(100+i),
            random.randint(1,10),
            random.choice(tipo_habitacion_ids),
            random.choice([
                "DISPONIBLE",
                "OCUPADA",
                "MANTENIMIENTO"
            ])
        ))

        start += 1

    execute_values(
        cursor,
        """
        INSERT INTO operaciones.habitacion
        (id_habitacion,id_hotel,numero,piso,id_tipo_habitacion,estado)
        VALUES %s
        """,
        habitaciones
    )

    # ================= HUESPEDES =================

    start = next_pg_id(
        cursor,
        "operaciones.huesped",
        "id_huesped"
    )

    huespedes = []

    primer_huesped = start

    for i in range(1000):

        nombre = random.choice(nombres)
        apellido = random.choice(apellidos)

        nacimiento = date(
            random.randint(1965,2005),
            random.randint(1,12),
            random.randint(1,28)
        )

        huespedes.append((
            start,
            str(1000000000+i),
            nombre,
            apellido,
            f"{nombre.lower()}.{apellido.lower()}{i}@mail.com",
            random.choice(ciudades),
            nacimiento,
            True
        ))

        start += 1

    ultimo_huesped = start-1

    execute_values(
        cursor,
        """
        INSERT INTO operaciones.huesped
        (id_huesped,documento,nombres,apellidos,email,ciudad,fecha_nacimiento,activo)
        VALUES %s
        """,
        huespedes
    )

    # ================= RESERVAS =================

    start = next_pg_id(
        cursor,
        "operaciones.reserva",
        "id_reserva"
    )

    reservas = []

    primera_reserva = start

    for _ in range(1000):

        reserva = fecha_random()

        checkin = reserva + timedelta(
            days=random.randint(1,5)
        )

        checkout = checkin + timedelta(
            days=random.randint(1,7)
        )

        reservas.append((
            start,
            random.randint(primer_huesped,ultimo_huesped),
            random.choice(hotel_ids),
            reserva,
            checkin,
            checkout,
            random.choice([
                "CONFIRMADA",
                "COMPLETADA",
                "CANCELADA"
            ]),
            random.randint(1,4),
            random.randint(0,2),
            random.choice(canales),
            round(random.uniform(
                200000,
                2500000
            ),2)
        ))

        start += 1

    ultima_reserva = start-1

    execute_values(
        cursor,
        """
        INSERT INTO operaciones.reserva
        (id_reserva,id_huesped,id_hotel,fecha_reserva,
        fecha_checkin,fecha_checkout,estado,
        adultos,menores,canal,total_reserva)
        VALUES %s
        """,
        reservas
    )

    # ================= FACTURAS =================

    start = next_pg_id(
        cursor,
        "operaciones.factura",
        "id_factura"
    )

    facturas = []

    for _ in range(1000):

        fecha = fecha_random()

        facturas.append((
            start,
            random.randint(
                primera_reserva,
                ultima_reserva
            ),
            fecha,
            round(random.uniform(
                200000,
                2500000
            ),2),
            random.choice([
                "PAGADA",
                "PENDIENTE"
            ])
        ))

        start += 1

    execute_values(
        cursor,
        """
        INSERT INTO operaciones.factura
        (id_factura,id_reserva,fecha_emision,monto,estado)
        VALUES %s
        """,
        facturas
    )

    # ================= EVENTOS =================

    start = next_pg_id(
        cursor,
        "operaciones.evento",
        "id_evento"
    )

    eventos = []

    tipos = [
        "Congreso",
        "Festival",
        "Networking",
        "Taller",
        "Boda"
    ]

    for i in range(250):

        inicio = fecha_random()

        fin = inicio + timedelta(
            days=random.randint(1,3)
        )

        eventos.append((
            start,
            random.choice(hotel_ids),
            f"Evento Operacional {i+1}",
            random.choice(tipos),
            inicio,
            fin,
            random.randint(80,300),
            round(random.uniform(
                500000,
                5000000
            ),2)
        ))

        start += 1

    execute_values(
        cursor,
        """
        INSERT INTO operaciones.evento
        (id_evento,id_hotel,nombre,tipo_evento,
        fecha_inicio,fecha_fin,
        capacidad,ingreso_estimado)
        VALUES %s
        """,
        eventos
    )

    conn.commit()
    conn.close()

    print("Datos PostgreSQL generados correctamente")


if __name__ == "__main__":

    print("=" * 60)
    print("GENERADOR DE DATOS HOTEL BI")
    print("=" * 60)

    try:
        print("\nGenerando datos MySQL...")
        generar_mysql()

        print("✓ MySQL completado")

    except Exception as e:
        print(f"Error en MySQL: {e}")

    try:
        print("\nGenerando datos PostgreSQL...")
        generar_postgres()

        print("✓ PostgreSQL completado")

    except Exception as e:
        print(f"Error en PostgreSQL: {e}")

    print("\nProceso finalizado.")
