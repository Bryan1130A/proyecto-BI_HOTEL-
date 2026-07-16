CREATE SCHEMA IF NOT EXISTS operaciones;
SET search_path TO operaciones, public;

CREATE TABLE IF NOT EXISTS operaciones.hotel (
    id_hotel INT PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    ciudad VARCHAR(80),
    categoria VARCHAR(20),
    activo BOOLEAN DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS operaciones.tipo_habitacion (
    id_tipo_habitacion INT PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL,
    capacidad INT NOT NULL,
    tarifa_base DECIMAL(10,2) NOT NULL,
    activo BOOLEAN DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS operaciones.habitacion (
    id_habitacion INT PRIMARY KEY,
    id_hotel INT NOT NULL,
    numero VARCHAR(10) NOT NULL,
    piso INT NOT NULL,
    id_tipo_habitacion INT NOT NULL,
    estado VARCHAR(20) DEFAULT 'DISPONIBLE'
);

CREATE TABLE IF NOT EXISTS operaciones.huesped (
    id_huesped INT PRIMARY KEY,
    documento VARCHAR(20) NOT NULL,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100),
    email VARCHAR(120),
    ciudad VARCHAR(80),
    fecha_nacimiento DATE,
    activo BOOLEAN DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS operaciones.reserva (
    id_reserva INT PRIMARY KEY,
    id_huesped INT NOT NULL,
    id_hotel INT NOT NULL,
    fecha_reserva DATE NOT NULL,
    fecha_checkin DATE NOT NULL,
    fecha_checkout DATE NOT NULL,
    estado VARCHAR(20) NOT NULL DEFAULT 'CONFIRMADA',
    adultos INT NOT NULL,
    menores INT NOT NULL DEFAULT 0,
    canal VARCHAR(40),
    total_reserva DECIMAL(12,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS operaciones.factura (
    id_factura INT PRIMARY KEY,
    id_reserva INT NOT NULL,
    fecha_emision DATE NOT NULL,
    monto DECIMAL(12,2) NOT NULL,
    estado VARCHAR(20) DEFAULT 'PAGADA'
);

CREATE TABLE IF NOT EXISTS operaciones.evento (
    id_evento INT PRIMARY KEY,
    id_hotel INT NOT NULL,
    nombre VARCHAR(120) NOT NULL,
    tipo_evento VARCHAR(60),
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    capacidad INT NOT NULL,
    ingreso_estimado DECIMAL(12,2) NOT NULL
);
