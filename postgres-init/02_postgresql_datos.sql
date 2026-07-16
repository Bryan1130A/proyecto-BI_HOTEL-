\connect hotel_operaciones
SET search_path TO operaciones, public;

INSERT INTO operaciones.hotel (id_hotel,nombre,ciudad,categoria,activo) VALUES
(1,'Grand Stay Centro','Bogotá','5 Estrellas',TRUE),
(2,'Grand Stay Mar','Cartagena','5 Estrellas',TRUE),
(3,'Grand Stay Norte','Medellín','4 Estrellas',TRUE);

INSERT INTO operaciones.tipo_habitacion (id_tipo_habitacion,nombre,capacidad,tarifa_base,activo) VALUES
(1,'Estándar',2,120000.00,TRUE),
(2,'Junior Suite',3,180000.00,TRUE),
(3,'Suite Presidencial',4,320000.00,TRUE);

INSERT INTO operaciones.habitacion (id_habitacion,id_hotel,numero,piso,id_tipo_habitacion,estado) VALUES
(101,1,'101',1,1,'DISPONIBLE'),
(201,1,'201',2,2,'OCUPADA'),
(301,2,'301',3,3,'DISPONIBLE');

INSERT INTO operaciones.huesped (id_huesped,documento,nombres,apellidos,email,ciudad,fecha_nacimiento,activo) VALUES
(101,'1010101010','Ana','Pérez','ana.perez@mail.com','Bogotá','1990-05-12',TRUE),
(102,'2020202020','Luis','Torres','luis.torres@mail.com','Cartagena','1985-09-20',TRUE),
(103,'3030303030','Marta','Gómez','marta.gomez@mail.com','Medellín','1994-02-03',TRUE);

INSERT INTO operaciones.reserva (id_reserva,id_huesped,id_hotel,fecha_reserva,fecha_checkin,fecha_checkout,estado,adultos,menores,canal,total_reserva) VALUES
(1,101,1,'2025-01-10','2025-01-15','2025-01-18','CONFIRMADA',2,0,'Directo',360000.00),
(2,102,2,'2025-02-12','2025-02-14','2025-02-17','CONFIRMADA',2,1,'Booking',540000.00),
(3,103,3,'2026-01-08','2026-01-12','2026-01-15','CONFIRMADA',2,0,'Directo',360000.00);

INSERT INTO operaciones.factura (id_factura,id_reserva,fecha_emision,monto,estado) VALUES
(1,1,'2025-01-18',360000.00,'PAGADA'),
(2,2,'2025-02-17',540000.00,'PAGADA'),
(3,3,'2026-01-15',360000.00,'PAGADA');

INSERT INTO operaciones.evento (id_evento,id_hotel,nombre,tipo_evento,fecha_inicio,fecha_fin,capacidad,ingreso_estimado) VALUES
(1,1,'Congreso de Turismo','Congreso','2025-04-12','2025-04-14',250,1800000.00),
(2,2,'Festival de Verano','Festival','2025-07-03','2025-07-05',180,1200000.00),
(3,3,'Rueda de Negocios','Networking','2026-02-20','2026-02-21',140,950000.00);
