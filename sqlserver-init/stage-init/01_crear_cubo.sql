USE master;
GO

IF DB_ID('HotelBI_SQLServer') IS NULL
BEGIN
    CREATE DATABASE HotelBI_SQLServer;
END
GO

USE HotelBI_SQLServer;
GO

--------------------------------------------------
-- DIMENSION HOTEL
--------------------------------------------------

CREATE TABLE dim_hotel(

    sk_hotel INT IDENTITY(1,1) PRIMARY KEY,

    id_hotel INT UNIQUE,

    nombre_hotel VARCHAR(100),

    ciudad VARCHAR(100)

);
GO

--------------------------------------------------
-- DIMENSION TIEMPO
--------------------------------------------------

CREATE TABLE dim_tiempo(

    sk_tiempo INT IDENTITY(1,1) PRIMARY KEY,

    fecha DATE,

    mes INT,

    anio INT

);
GO

--------------------------------------------------
-- TABLA DE HECHOS
--------------------------------------------------

CREATE TABLE fact_reserva(

    id_fact INT IDENTITY(1,1) PRIMARY KEY,

    sk_hotel INT,

    sk_tiempo INT,

    total_reservas INT,

    ingresos DECIMAL(12,2),

    CONSTRAINT FK_FACT_HOTEL
        FOREIGN KEY(sk_hotel)
        REFERENCES dim_hotel(sk_hotel),

    CONSTRAINT FK_FACT_TIEMPO
        FOREIGN KEY(sk_tiempo)
        REFERENCES dim_tiempo(sk_tiempo)

);
GO