\connect hotel_operaciones
SET search_path TO operaciones, public;

CREATE INDEX IF NOT EXISTS idx_reserva_checkin ON operaciones.reserva(fecha_checkin);
CREATE INDEX IF NOT EXISTS idx_factura_estado ON operaciones.factura(estado);
CREATE INDEX IF NOT EXISTS idx_evento_fecha ON operaciones.evento(fecha_inicio);
