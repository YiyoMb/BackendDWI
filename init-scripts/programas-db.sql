-- init-scripts/programas-db.sql
DROP DATABASE IF EXISTS idgs09;
CREATE DATABASE idgs09;
USE idgs09;

CREATE TABLE Division (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    clave VARCHAR(45),
    nombre VARCHAR(45),
    activo BOOLEAN
);

CREATE TABLE programa_educativo (
    id_pe INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    clave VARCHAR(230),
    programa_educativo VARCHAR(230),
    activo INT,
    id_division INT,
    id_pro INT,
    FOREIGN KEY (id_division) REFERENCES Division(id)
);

-- Insertar datos iniciales
INSERT INTO Division (clave, nombre, activo) VALUES
 ('DIV01', 'Ingeniería en Software', TRUE),
 ('DIV02', 'Ingeniería en Mecatrónica', TRUE),
 ('DIV03', 'Ciencias Básicas', FALSE);

INSERT INTO programa_educativo (clave, programa_educativo, activo, id_division) VALUES
('ISW101', 'Licenciatura en Ingeniería en Software', 1, 1),
('MEC102', 'Licenciatura en Ingeniería Mecatrónica', 1, 2),
('CB103', 'Programa de Matemáticas Aplicadas', 0, 3);