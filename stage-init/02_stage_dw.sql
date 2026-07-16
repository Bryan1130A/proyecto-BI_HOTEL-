CREATE SCHEMA IF NOT EXISTS stg;
SET search_path TO stg, public;

CREATE TABLE IF NOT EXISTS stg.dw_dim_hotel (
    id_hotel INT PRIMARY KEY,
    nombre VARCHAR(120),
    ciudad VARCHAR(80),
    categoria VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS stg.dw_dim_tiempo (
    id_tiempo INT PRIMARY KEY,
    fecha DATE,
    anio INT,
    mes INT,
    nombre_mes VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS stg.dw_fact_reserva (
    id_reserva INT PRIMARY KEY,
    id_hotel INT,
    total_reserva DECIMAL(12,2),
    anio INT,
    estado VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS stg.dw_fact_evento (
    id_evento INT PRIMARY KEY,
    id_hotel INT,
    nombre_evento VARCHAR(120),
    tipo_evento VARCHAR(60),
    ingreso_estimado DECIMAL(12,2),
    anio INT
);

INSERT INTO stg.dw_dim_hotel (id_hotel,nombre,ciudad,categoria) VALUES
(1,'Grand Stay Centro','Bogotá','5 Estrellas'),
(2,'Grand Stay Mar','Cartagena','5 Estrellas'),
(3,'Grand Stay Norte','Medellín','4 Estrellas');

INSERT INTO stg.dw_dim_tiempo (id_tiempo,fecha,anio,mes,nombre_mes) VALUES
(20250101,'2025-01-01',2025,1,'Enero'),
(20260101,'2026-01-01',2026,1,'Enero');

INSERT INTO stg.dw_fact_reserva (id_reserva,id_hotel,total_reserva,anio,estado) VALUES
(1,1,360000.00,2025,'CONFIRMADA'),
(2,2,540000.00,2025,'CONFIRMADA'),
(3,3,360000.00,2026,'CONFIRMADA');

INSERT INTO stg.dw_fact_evento (id_evento,id_hotel,nombre_evento,tipo_evento,ingreso_estimado,anio) VALUES
(1,1,'Congreso de Turismo','Congreso',1800000.00,2025),
(2,2,'Festival de Verano','Festival',1200000.00,2025),
(3,3,'Rueda de Negocios','Networking',950000.00,2026);
