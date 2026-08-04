-- =====================================================
-- ELIMINAR Y CREAR ESQUEMA DW
-- =====================================================

DROP SCHEMA IF EXISTS dw CASCADE;

CREATE SCHEMA dw;

SET search_path TO dw, public;

-- =====================================================
-- DIMENSION HOTEL
-- =====================================================

CREATE TABLE dw.dim_hotel (

    sk_hotel SERIAL PRIMARY KEY,

    id_hotel INT UNIQUE,

    nombre_hotel VARCHAR(120),

    ciudad VARCHAR(100),

    categoria VARCHAR(50),

    direccion VARCHAR(200),

    telefono VARCHAR(30)

);

-- =====================================================
-- DIMENSION HUESPED (CLIENTE)
-- =====================================================

CREATE TABLE dw.dim_cliente (

    sk_cliente SERIAL PRIMARY KEY,

    id_huesped INT UNIQUE,

    documento VARCHAR(20),

    nombres VARCHAR(120),

    apellidos VARCHAR(120),

    email VARCHAR(150),

    ciudad VARCHAR(100),

    fecha_nacimiento DATE,

    activo BOOLEAN

);

-- =====================================================
-- DIMENSION HABITACION
-- =====================================================

CREATE TABLE dw.dim_habitacion (

    sk_habitacion SERIAL PRIMARY KEY,

    id_habitacion INT UNIQUE,

    numero VARCHAR(20),

    piso INT,

    estado VARCHAR(30),

    id_tipo_habitacion INT

);

-- =====================================================
-- DIMENSION TIPO HABITACION
-- =====================================================

CREATE TABLE dw.dim_tipo_habitacion (

    sk_tipo_habitacion SERIAL PRIMARY KEY,

    id_tipo_habitacion INT UNIQUE,

    nombre_tipo VARCHAR(80),

    capacidad INT,

    precio_base NUMERIC(12,2)

);

-- =====================================================
-- DIMENSION TIEMPO
-- =====================================================

CREATE TABLE dw.dim_tiempo (

    sk_tiempo SERIAL PRIMARY KEY,

    fecha DATE UNIQUE,

    dia INT,

    mes INT,

    nombre_mes VARCHAR(20),

    trimestre INT,

    anio INT

);

-- =====================================================
-- FACT RESERVA
-- =====================================================

CREATE TABLE dw.fact_reserva (

    id_fact_reserva SERIAL PRIMARY KEY,

    sk_cliente INT,

    sk_hotel INT,

    sk_habitacion INT,

    sk_tiempo INT,

    id_reserva INT,

    total NUMERIC(12,2),

    estado VARCHAR(30),

    FOREIGN KEY (sk_cliente) REFERENCES dw.dim_cliente(sk_cliente),

    FOREIGN KEY (sk_hotel) REFERENCES dw.dim_hotel(sk_hotel),

    FOREIGN KEY (sk_habitacion) REFERENCES dw.dim_habitacion(sk_habitacion),

    FOREIGN KEY (sk_tiempo) REFERENCES dw.dim_tiempo(sk_tiempo)

);

-- =====================================================
-- FACT FACTURACION
-- =====================================================

CREATE TABLE dw.fact_facturacion (

    id_fact SERIAL PRIMARY KEY,

    sk_cliente INT,

    sk_hotel INT,

    sk_tiempo INT,

    id_factura INT,

    id_reserva INT,

    monto NUMERIC(12,2),

    estado VARCHAR(50),

    FOREIGN KEY (sk_cliente) REFERENCES dw.dim_cliente(sk_cliente),

    FOREIGN KEY (sk_hotel) REFERENCES dw.dim_hotel(sk_hotel),

    FOREIGN KEY (sk_tiempo) REFERENCES dw.dim_tiempo(sk_tiempo)

);

-- =====================================================
-- FACT EVENTOS
-- =====================================================

CREATE TABLE dw.fact_eventos (

    id_fact_evento SERIAL PRIMARY KEY,

    sk_hotel INT,

    sk_tiempo INT,

    id_evento INT,

    capacidad INT,

    ingreso_estimado NUMERIC(12,2),

    FOREIGN KEY (sk_hotel) REFERENCES dw.dim_hotel(sk_hotel),

    FOREIGN KEY (sk_tiempo) REFERENCES dw.dim_tiempo(sk_tiempo)

);

-- =====================================================
-- FACT ENCUESTAS
-- =====================================================

CREATE TABLE dw.fact_encuestas (

    id_fact_encuesta SERIAL PRIMARY KEY,

    sk_cliente INT,

    sk_hotel INT,

    sk_tiempo INT,

    id_encuesta INT,

    puntuacion INT,

    FOREIGN KEY (sk_cliente) REFERENCES dw.dim_cliente(sk_cliente),

    FOREIGN KEY (sk_hotel) REFERENCES dw.dim_hotel(sk_hotel),

    FOREIGN KEY (sk_tiempo) REFERENCES dw.dim_tiempo(sk_tiempo)

);

-- =====================================================
-- FACT PRESUPUESTO
-- =====================================================

CREATE TABLE dw.fact_presupuesto (

    id_fact_presupuesto SERIAL PRIMARY KEY,

    sk_hotel INT,

    sk_tiempo INT,

    presupuesto NUMERIC(12,2),

    meta NUMERIC(12,2),

    FOREIGN KEY (sk_hotel) REFERENCES dw.dim_hotel(sk_hotel),

    FOREIGN KEY (sk_tiempo) REFERENCES dw.dim_tiempo(sk_tiempo)

);

-- =====================================================
-- AUDITORIA ETL
-- =====================================================

CREATE TABLE dw.auditoria_facturacion (

    id_auditoria SERIAL PRIMARY KEY,

    id_factura INT,

    id_reserva INT,

    id_huesped INT,

    id_hotel INT,

    monto NUMERIC(12,2),

    estado VARCHAR(50),

    motivo_error VARCHAR(250),

    fecha_error TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);