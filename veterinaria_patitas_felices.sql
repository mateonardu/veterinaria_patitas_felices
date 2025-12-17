
CREATE DATABASE IF NOT EXISTS veterinaria_patitas_felices;
USE veterinaria_patitas_felices;


CREATE TABLE duenos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    direccion VARCHAR(100)
);


CREATE TABLE mascotas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    especie VARCHAR(30) NOT NULL,
    fecha_nacimiento DATE,
    id_dueno INT,
    FOREIGN KEY (id_dueno) REFERENCES duenos(id)
);


CREATE TABLE veterinarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    matricula VARCHAR(20) NOT NULL UNIQUE,
    especialidad VARCHAR(50) NOT NULL
);


CREATE TABLE historial_clinico (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_mascota INT,
    id_veterinario INT,
    fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    descripcion VARCHAR(250) NOT NULL,
    FOREIGN KEY (id_mascota) REFERENCES mascotas(id) ON DELETE CASCADE,
    FOREIGN KEY (id_veterinario) REFERENCES veterinarios(id)
);



INSERT INTO duenos (nombre, apellido, telefono, direccion) VALUES
('Rodrigo', 'Diaz', '11-2345-6789', 'Juan Domingo Perón 742'),
('Maria', 'Gomez', '11-9876-5432', 'Pedernera 123'),
('Martin', 'Palermo', '11-5555-1111', 'Belgrano 456');

INSERT INTO mascotas (nombre, especie, fecha_nacimiento, id_dueno) VALUES
('Luna', 'Perro', '2021-05-10', 1),
('Michi', 'Gato', '2020-09-22', 2),
('Tobi', 'Perro', '2022-01-15', 3);

INSERT INTO veterinarios (nombre, apellido, matricula, especialidad) VALUES
('Ana', 'Lopez', 'MAT-1001', 'Clinica general'),
('Diego', 'Ruiz', 'MAT-1002', 'Cirugia');

INSERT INTO historial_clinico (id_mascota, id_veterinario, descripcion) VALUES
(1, 1, 'Control anual y vacunacion al dia.'),
(2, 1, 'Desparasitacion interna. Buen estado general.'),
(3, 2, 'Revision por cojera leve. Se indica reposo 48hs.');

UPDATE duenos
SET direccion = 'Av. 9 de Julio 992'
WHERE id = 1;

UPDATE veterinarios
SET especialidad = 'Dermatologia'
WHERE matricula = 'MAT-1001';

UPDATE historial_clinico
SET descripcion = 'Descripcion actualizada del control.'
WHERE id = 1;

DELETE FROM mascotas
WHERE id = 1;

SELECT 
    m.nombre AS nombre_mascota,
    m.especie,
    CONCAT(d.nombre, ' ', d.apellido) AS nombre_dueno
FROM mascotas m
JOIN duenos d ON m.id_dueno = d.id;

SELECT
    m.nombre AS nombre_mascota,
    m.especie,
    CONCAT(d.nombre, ' ', d.apellido) AS nombre_dueno,
    CONCAT(v.nombre, ' ', v.apellido) AS nombre_veterinario,
    h.fecha_registro,
    h.descripcion
FROM historial_clinico h
JOIN mascotas m ON h.id_mascota = m.id
JOIN duenos d ON m.id_dueno = d.id
JOIN veterinarios v ON h.id_veterinario = v.id
ORDER BY h.fecha_registro DESC;