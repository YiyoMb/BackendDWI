-- init-scripts/profesores-db.sql
CREATE DATABASE IF NOT EXISTS idgs09_profesor;
USE idgs09_profesor;

CREATE TABLE profesor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    genero VARCHAR(10) NOT NULL,
    id_pe VARCHAR(20),
    activo BOOLEAN NOT NULL DEFAULT TRUE
);

INSERT INTO profesor (nombre, apellidos, genero, id_pe, activo) VALUES
('Juan', 'Pérez Gómez', 'Masculino', NULL, TRUE),
('María', 'López Ramírez', 'Femenino', 'PE001', TRUE),
('Carlos', 'Hernández Díaz', 'Masculino', NULL, TRUE),
('Laura', 'Martínez Soto', 'Femenino', 'PE002', TRUE),
('Ana', 'García Torres', 'Femenino', NULL, FALSE),
('Luis', 'Ruiz Vega', 'Masculino', 'PE003', TRUE);