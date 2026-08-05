-- ============================================
-- CREAR ESQUEMA STAGE
-- ============================================

CREATE SCHEMA IF NOT EXISTS stg;

-- ============================================
-- STAGE HOTEL
-- ============================================

CREATE TABLE stg.stage_hotel (
    id_hotel INT PRIMARY KEY,
    nombre VARCHAR(120),
    ciudad VARCHAR(100),
    categoria VARCHAR(50),
    activo BOOLEAN
);

-- ============================================
-- STAGE TIPO HABITACION
-- ============================================

CREATE TABLE stg.stage_tipo_habitacion (
    id_tipo_habitacion INT PRIMARY KEY,
    nombre VARCHAR(80),
    capacidad INT,
    tarifa_base NUMERIC(12,2),
    activo BOOLEAN
);

-- ============================================
-- STAGE HABITACION
-- ============================================

CREATE TABLE stg.stage_habitacion (
    id_habitacion INT PRIMARY KEY,
    id_hotel INT,
    id_tipo_habitacion INT,
    numero VARCHAR(20),
    piso INT,
    estado VARCHAR(30)
);

-- ============================================
-- STAGE HUESPED
-- ============================================

CREATE TABLE stg.stage_huesped (
    id_huesped INT PRIMARY KEY,
    documento VARCHAR(20),
    nombres VARCHAR(120),
    apellidos VARCHAR(120),
    email VARCHAR(150),
    ciudad VARCHAR(100),
    fecha_nacimiento DATE,
    activo BOOLEAN
);

-- ============================================
-- STAGE RESERVA
-- ============================================

CREATE TABLE stg.stage_reserva (

    id_reserva        INT PRIMARY KEY,
    id_huesped        INT,
    id_hotel          INT,

    fecha_reserva     DATE,
    fecha_checkin     DATE,
    fecha_checkout    DATE,

    estado            VARCHAR(50),

    adultos           INT,
    menores           INT,

    canal             VARCHAR(100),

    total_reserva     NUMERIC(12,2),

    estado_pago       VARCHAR(50)

);

-- ============================================
-- STAGE FACTURACION
-- ============================================

CREATE TABLE stg.stage_factura (

    id_factura      INT PRIMARY KEY,
    id_reserva      INT,
    fecha_emision   DATE,
    monto           NUMERIC(12,2),
    estado          VARCHAR(50)

);

-- ============================================
-- STAGE EVENTOS
-- ============================================

CREATE TABLE stg.stage_eventos (

    id_evento          INT PRIMARY KEY,
    id_hotel           INT,
    nombre             VARCHAR(120),
    tipo_evento        VARCHAR(60),
    fecha_inicio       DATE,
    fecha_fin          DATE,
    capacidad          INT,
    ingreso_estimado   NUMERIC(12,2)

);

-- ============================================
-- STAGE ENCUESTAS
-- ============================================


CREATE TABLE dw.fact_encuestas (

    id_encuesta   INT PRIMARY KEY,
    id_hotel      INT NOT NULL,
    id_huesped    INT NOT NULL,
    fecha         DATE,
    puntuacion    INT,
    comentario    VARCHAR(250)

);

-- ============================================
-- STAGE EMPLEADOS
-- ============================================

CREATE TABLE stg.stage_empleados (
    id_empleado INT PRIMARY KEY,
    nombre VARCHAR(150),
    cargo VARCHAR(100),
    salario NUMERIC(12,2),
    fecha_ingreso DATE
);

-- ============================================
-- STAGE PROVEEDORES
-- ============================================

CREATE TABLE stg.stage_proveedores (
    id_proveedor INT PRIMARY KEY,
    empresa VARCHAR(150),
    ciudad VARCHAR(100),
    telefono VARCHAR(50),
    correo VARCHAR(150)
);

-- ============================================
-- STAGE SERVICIOS
-- ============================================

CREATE TABLE stg.stage_servicios (
    id_servicio INT PRIMARY KEY,
    nombre VARCHAR(100),
    precio NUMERIC(12,2),
    disponible VARCHAR(5)
);

-- ============================================
-- STAGE MANTENIMIENTO
-- ============================================

CREATE TABLE stg.stage_mantenimiento (
    id_mantenimiento INT PRIMARY KEY,
    id_habitacion INT,
    tipo_mantenimiento VARCHAR(80),
    fecha DATE,
    costo NUMERIC(12,2),
    estado VARCHAR(50)
);

-- ============================================
-- STAGE TEMPORADA
-- ============================================

CREATE TABLE stg.stage_temporada (
    id_temporada INT PRIMARY KEY,
    nombre VARCHAR(100),
    fecha_inicio DATE,
    fecha_fin DATE,
    factor_ocupacion NUMERIC(10,2)
);

-- ============================================
-- STAGE PRESUPUESTO
-- ============================================

CREATE TABLE stg.stage_presupuesto (
    id_presupuesto INT PRIMARY KEY,
    id_hotel INT,
    anio INT,
    mes INT,
    presupuesto NUMERIC(12,2)
);

-- ============================================
-- STAGE META MENSUAL
-- ============================================

CREATE TABLE stg.stage_meta_mensual (
    id_meta INT PRIMARY KEY,
    id_hotel INT,
    periodo DATE,
    meta_ocupacion NUMERIC(12,2),
    meta_ingresos NUMERIC(12,2)
);

-- ============================================
-- STAGE CAMPAÑA
-- ============================================

CREATE TABLE stg.stage_campania (

    id_campania INT PRIMARY KEY,
    nombre VARCHAR(120),
    tipo VARCHAR(80),
    id_hotel INT,
    fecha_inicio DATE,
    fecha_fin DATE,
    presupuesto NUMERIC(12,2),
    activo BOOLEAN,
    canal VARCHAR(100)

);


CREATE SCHEMA IF NOT EXISTS auditoria;

CREATE TABLE auditoria.etl_auditoria (
    id_auditoria SERIAL PRIMARY KEY,

    proceso VARCHAR(100) NOT NULL,
    transformacion VARCHAR(150),

    tabla_origen VARCHAR(100),
    tabla_destino VARCHAR(100),

    fecha_inicio TIMESTAMP,
    fecha_fin TIMESTAMP,

    registros_leidos INTEGER DEFAULT 0,
    registros_insertados INTEGER DEFAULT 0,
    registros_actualizados INTEGER DEFAULT 0,
    registros_rechazados INTEGER DEFAULT 0,

    estado VARCHAR(20),

    mensaje TEXT,

    usuario_ejecucion VARCHAR(50) DEFAULT CURRENT_USER,

    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);