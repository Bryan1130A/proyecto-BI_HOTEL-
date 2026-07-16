\connect hotel_operaciones
SET search_path TO operaciones, public;

INSERT INTO operaciones.reserva (id_reserva,id_huesped,id_hotel,fecha_reserva,fecha_checkin,fecha_checkout,estado,adultos,menores,canal,total_reserva) VALUES
(4,101,1,'2026-03-05','2026-03-10','2026-03-13','CONFIRMADA',2,0,'Booking',360000.00),
(5,102,2,'2026-06-15','2026-06-18','2026-06-21','COMPLETADA',3,1,'Expedia',720000.00);

INSERT INTO operaciones.factura (id_factura,id_reserva,fecha_emision,monto,estado) VALUES
(4,4,'2026-03-13',360000.00,'PAGADA'),
(5,5,'2026-06-21',720000.00,'PAGADA');
