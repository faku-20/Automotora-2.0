-- Ejecutar una única vez en instalaciones que ya tienen la tabla autos creada.
ALTER TABLE autos ADD COLUMN imagen_url VARCHAR(2048) NULL AFTER precio;
