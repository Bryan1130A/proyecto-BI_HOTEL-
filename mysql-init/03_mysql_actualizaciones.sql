USE hotel_gestion;

ALTER TABLE hotel ADD COLUMN fecha_registro DATE DEFAULT '2025-01-01';
ALTER TABLE campania ADD COLUMN canal VARCHAR(40) DEFAULT 'Digital';
CREATE INDEX idx_meta_periodo ON meta_mensual(periodo);
CREATE INDEX idx_ppto_periodo ON presupuesto(periodo);
CREATE INDEX idx_evento_fecha ON evento(fecha_inicio);
