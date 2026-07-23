DROP SCHEMA IF EXISTS stg CASCADE;

CREATE SCHEMA stg;

SET search_path TO stg, public;

-- ===========================
-- STAGE RESERVAS
-- ===========================
CREATE TABLE stg.stage_reservas (
    id_reserva INT,
    id_huesped INT,
    id_hotel INT,
    fecha_reserva DATE,
    fecha_checkin DATE,
    fecha_checkout DATE,
    estado VARCHAR(30),
    adultos INT,
    menores INT,
    canal VARCHAR(50),
    total_reserva DECIMAL(12,2),
    estado_1 VARCHAR(30)
);

-- ===========================
-- STAGE EVENTOS
-- ===========================
CREATE TABLE stg.stage_eventos (
    id_evento INT,
    id_hotel INT,
    nombre VARCHAR(120),
    tipo_evento VARCHAR(60),
    fecha_inicio DATE,
    fecha_fin DATE,
    capacidad INT,
    ingreso_estimado DECIMAL(12,2)
);

-- ===========================
-- STAGE ENCUESTAS
-- ===========================
CREATE TABLE stg.stage_encuestas (
    id_encuesta INT,
    id_huesped INT,
    id_hotel INT,
    fecha DATE,
    puntuacion INT,
    comentario VARCHAR(250)
);