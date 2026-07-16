USE hotel_gestion;

INSERT INTO meta_mensual (id_meta,id_hotel,periodo,meta_ocupacion,meta_ingresos) VALUES
(1,1,'2025-01-01',73.00,1200000.00),
(2,1,'2026-01-01',76.00,1280000.00),
(3,2,'2025-01-01',68.00,980000.00),
(4,2,'2026-01-01',73.00,1050000.00),
(5,3,'2025-02-01',70.00,900000.00),
(6,3,'2026-02-01',74.00,980000.00);

INSERT INTO presupuesto (id_presupuesto,id_hotel,periodo,monto,estado) VALUES
(1,1,'2025-01-01',1150000.00,'APROBADO'),
(2,1,'2026-01-01',1210000.00,'APROBADO'),
(3,2,'2025-01-01',950000.00,'PENDIENTE'),
(4,2,'2026-01-01',1000000.00,'APROBADO');
