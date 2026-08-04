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
    nombre_tipo VARCHAR(80),
    capacidad INT,
    precio_base NUMERIC(12,2)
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
    id_reserva INT PRIMARY KEY,
    id_huesped INT,
    id_habitacion INT,
    fecha_entrada DATE,
    fecha_salida DATE,
    estado VARCHAR(30),
    total NUMERIC(12,2)
);

-- ============================================
-- STAGE FACTURACION
-- ============================================

CREATE TABLE stg.stage_facturacion (
    id_factura INT PRIMARY KEY,
    id_reserva INT,
    fecha_emision DATE,
    monto NUMERIC(12,2),
    estado VARCHAR(50)
);

-- ============================================
-- STAGE EVENTOS
-- ============================================

CREATE TABLE stg.stage_eventos (
    id_evento INT PRIMARY KEY,
    id_hotel INT,
    hotel VARCHAR(120),
    nombre_evento VARCHAR(120),
    tipo_evento VARCHAR(60),
    fecha_inicio DATE,
    fecha_fin DATE,
    capacidad INT,
    ingreso_estimado NUMERIC(12,2)
);

-- ============================================
-- STAGE ENCUESTAS
-- ============================================

CREATE TABLE stg.stage_encuestas (
    id_encuesta INT PRIMARY KEY,
    id_hotel INT,
    hotel VARCHAR(120),
    id_huesped INT,
    puntuacion INT,
    comentario VARCHAR(250),
    fecha DATE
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
    nombre_temporada VARCHAR(60),
    fecha_inicio DATE,
    fecha_fin DATE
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
    anio INT,
    mes INT,
    meta NUMERIC(12,2)
);

-- ============================================
-- STAGE CAMPAÑA
-- ============================================

CREATE TABLE stg.stage_campania (
    id_campania INT PRIMARY KEY,
    id_hotel INT,
    nombre VARCHAR(120),
    tipo VARCHAR(80),
    presupuesto NUMERIC(12,2),
    fecha_inicio DATE,
    fecha_fin DATE
);