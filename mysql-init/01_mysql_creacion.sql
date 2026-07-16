CREATE DATABASE IF NOT EXISTS hotel_gestion CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE hotel_gestion;

CREATE TABLE IF NOT EXISTS hotel (
    id_hotel INT PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    ciudad VARCHAR(80),
    categoria VARCHAR(20),
    activo BOOLEAN DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS temporada (
    id_temporada INT PRIMARY KEY,
    nombre VARCHAR(60) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    factor_ocupacion DECIMAL(5,2) DEFAULT 1.00
);

CREATE TABLE IF NOT EXISTS meta_mensual (
    id_meta INT PRIMARY KEY,
    id_hotel INT NOT NULL,
    periodo DATE NOT NULL,
    meta_ocupacion DECIMAL(7,2) NOT NULL,
    meta_ingresos DECIMAL(12,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS presupuesto (
    id_presupuesto INT PRIMARY KEY,
    id_hotel INT NOT NULL,
    periodo DATE NOT NULL,
    monto DECIMAL(12,2) NOT NULL,
    estado VARCHAR(20) DEFAULT 'PENDIENTE'
);

CREATE TABLE IF NOT EXISTS campania (
    id_campania INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo VARCHAR(40),
    id_hotel INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    presupuesto DECIMAL(12,2) NOT NULL,
    activo BOOLEAN DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS encuesta (
    id_encuesta INT PRIMARY KEY,
    id_hotel INT NOT NULL,
    id_huesped INT NOT NULL,
    fecha DATE NOT NULL,
    puntuacion INT NOT NULL,
    comentario VARCHAR(250)
);

CREATE TABLE IF NOT EXISTS evento (
    id_evento INT PRIMARY KEY,
    id_hotel INT NOT NULL,
    nombre VARCHAR(120) NOT NULL,
    tipo_evento VARCHAR(60),
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    capacidad INT NOT NULL,
    ingreso_estimado DECIMAL(12,2) NOT NULL
);
