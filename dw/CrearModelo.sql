CREATE SCHEMA IF NOT EXISTS dw;

SET search_path TO dw, public;

-- ==========================
-- DIMENSIÓN HOTEL
-- ==========================
CREATE TABLE IF NOT EXISTS dw.dim_hotel (
    id_hotel INT PRIMARY KEY,
    nombre VARCHAR(120),
    ciudad VARCHAR(80),
    categoria VARCHAR(20)
);

-- ==========================
-- DIMENSIÓN TIEMPO
-- ==========================
CREATE TABLE IF NOT EXISTS dw.dim_tiempo (
    id_tiempo SERIAL PRIMARY KEY,
    fecha DATE UNIQUE,
    anio INT,
    mes INT,
    nombre_mes VARCHAR(20)
);

-- ==========================
-- TABLA DE HECHOS RESERVAS
-- ==========================
CREATE TABLE IF NOT EXISTS dw.fact_reserva (
    id_reserva INT PRIMARY KEY,
    id_hotel INT,
    id_tiempo INT,
    total_reserva DECIMAL(12,2),
    estado VARCHAR(20),
    adultos INT,
    menores INT,
    canal VARCHAR(50),

    CONSTRAINT fk_fact_reserva_hotel
        FOREIGN KEY (id_hotel)
        REFERENCES dw.dim_hotel(id_hotel),

    CONSTRAINT fk_fact_reserva_tiempo
        FOREIGN KEY (id_tiempo)
        REFERENCES dw.dim_tiempo(id_tiempo)
);

-- ==========================
-- TABLA DE HECHOS EVENTOS
-- ==========================
CREATE TABLE IF NOT EXISTS dw.fact_evento (
    id_evento INT PRIMARY KEY,
    id_hotel INT,
    id_tiempo INT,
    nombre_evento VARCHAR(120),
    tipo_evento VARCHAR(60),
    capacidad INT,
    ingreso_estimado DECIMAL(12,2),

    CONSTRAINT fk_fact_evento_hotel
        FOREIGN KEY (id_hotel)
        REFERENCES dw.dim_hotel(id_hotel),

    CONSTRAINT fk_fact_evento_tiempo
        FOREIGN KEY (id_tiempo)
        REFERENCES dw.dim_tiempo(id_tiempo)
);