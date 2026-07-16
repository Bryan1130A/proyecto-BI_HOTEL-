USE hotel_gestion;

INSERT INTO hotel (id_hotel,nombre,ciudad,categoria,activo) VALUES
(1,'Grand Stay Centro','Bogotá','5 Estrellas',1),
(2,'Grand Stay Mar','Cartagena','5 Estrellas',1),
(3,'Grand Stay Norte','Medellín','4 Estrellas',1);

INSERT INTO temporada (id_temporada,nombre,fecha_inicio,fecha_fin,factor_ocupacion) VALUES
(1,'Alta Temporada','2025-12-15','2026-01-15',1.25),
(2,'Baja Temporada','2025-06-01','2025-08-31',0.85),
(3,'Festiva 2025','2025-10-01','2025-10-31',1.15);

INSERT INTO campania (id_campania,nombre,tipo,id_hotel,fecha_inicio,fecha_fin,presupuesto,activo) VALUES
(1,'Verano 2025','Digital',1,'2025-06-01','2025-08-31',5000000,1),
(2,'Navidad 2025','Tradicional',2,'2025-12-01','2025-12-31',7500000,1),
(3,'Rueda de Negocios 2026','Corporativa',3,'2026-02-20','2026-02-21',1800000,1);

INSERT INTO encuesta (id_encuesta,id_hotel,id_huesped,fecha,puntuacion,comentario) VALUES
(1,1,101,'2025-01-20',5,'Excelente servicio'),
(2,2,102,'2025-02-15',4,'Muy buen desayuno'),
(3,3,103,'2026-01-18',5,'Atención rápida');

INSERT INTO evento (id_evento,id_hotel,nombre,tipo_evento,fecha_inicio,fecha_fin,capacidad,ingreso_estimado) VALUES
(1,1,'Congreso de Turismo','Congreso','2025-04-12','2025-04-14',250,1800000),
(2,2,'Festival de Verano','Festival','2025-07-03','2025-07-05',180,1200000),
(3,3,'Rueda de Negocios','Networking','2026-02-20','2026-02-21',140,950000);
