CREATE SCHEMA IF NOT EXISTS stg;
SET search_path TO stg, public;

CREATE TABLE IF NOT EXISTS stg.stage_reservas (
    id_reserva INT,
    id_hotel INT,
    hotel VARCHAR(120),
    id_huesped INT,
    huesped VARCHAR(160),
    fecha_checkin DATE,
    fecha_checkout DATE,
    total_reserva DECIMAL(12,2),
    estado VARCHAR(20),
    anio INT
);

CREATE TABLE IF NOT EXISTS stg.stage_eventos (
    id_evento INT,
    id_hotel INT,
    hotel VARCHAR(120),
    nombre_evento VARCHAR(120),
    tipo_evento VARCHAR(60),
    fecha_inicio DATE,
    fecha_fin DATE,
    capacidad INT,
    ingreso_estimado DECIMAL(12,2)
);

CREATE TABLE IF NOT EXISTS stg.stage_encuestas (
    id_encuesta INT,
    id_hotel INT,
    hotel VARCHAR(120),
    id_huesped INT,
    puntuacion INT,
    comentario VARCHAR(250),
    fecha DATE
);
