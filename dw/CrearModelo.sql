CREATE SCHEMA IF NOT EXISTS dw;
SET search_path TO dw, public;

CREATE TABLE IF NOT EXISTS dw.dim_hotel (
    id_hotel INT PRIMARY KEY,
    nombre VARCHAR(120),
    ciudad VARCHAR(80),
    categoria VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS dw.dim_tiempo (
    id_tiempo INT PRIMARY KEY,
    fecha DATE,
    anio INT,
    mes INT,
    nombre_mes VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS dw.fact_reserva (
    id_reserva INT PRIMARY KEY,
    id_hotel INT,
    total_reserva DECIMAL(12,2),
    anio INT,
    estado VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS dw.fact_evento (
    id_evento INT PRIMARY KEY,
    id_hotel INT,
    nombre_evento VARCHAR(120),
    tipo_evento VARCHAR(60),
    ingreso_estimado DECIMAL(12,2),
    anio INT
);
