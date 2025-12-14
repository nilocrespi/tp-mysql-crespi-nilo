-- Ejercicio 1 – Crear Base de Datos

CREATE DATABASE veterinaria_patitas_felices;


-- Ejercicio 2 – Crear tabla duenos

CREATE TABLE duenos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR (50) NOT NULL,
    apellido VARCHAR (50) NOT NULL,
    telefono VARCHAR (20) NOT NULL,
    direccion VARCHAR (100)
);


-- Ejercicio 3 – Crear tabla mascotas

CREATE TABLE mascotas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR (50) NOT NULL,
    especie VARCHAR (30) NOT NULL,
    fecha_nacimiento DATE,
    id_dueno INT,
    FOREIGN KEY (id_dueno) REFERENCES duenos (id)
);


-- Ejercicio 4 – Crear tabla veterinarios

CREATE TABLE veterinarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR (50) NOT NULL,
    apellido VARCHAR (50) NOT NULL,
    matricula VARCHAR (20) UNIQUE NOT NULL,
    especialidad VARCHAR (50) NOT NULL
);


-- Ejercicio 5 – Crear tabla historial_clinico

CREATE TABLE historial_clinico (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_mascota INT,
    id_veterinario INT,
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    descripcion VARCHAR (250) NOT NULL,
    FOREIGN KEY (id_mascota) REFERENCES mascotas (id) ON DELETE CASCADE,
    FOREIGN KEY (id_veterinario) REFERENCES veterinarios (id)
);


-- Ejercicio 6 – Insertar registros

    -- 3 dueños con información completa

INSERT INTO duenos (nombre, apellido, telefono, direccion) VALUES
("Matias", "Corbelini", "1234-1234", "Mitre 4068"),
("Fernando", "Martinez", "4321-4321", "Medrano 666"),
("Gabriela", "Cichelo", "5432-8765", "Gascon 123");

    -- 3 mascotas, cada una asociada a un dueño

INSERT INTO mascotas (nombre, especie, fecha_nacimiento, id_dueno) VALUES
("Ivo", "Gato", "2020-11-10", 1),
("Kiki", "Gato", "2021-06-05", 2),
("Coco", "Perro", "2017-03-02", 3);

    -- 2 veterinarios con especialidades distintas

INSERT INTO veterinarios (nombre, apellido, matricula, especialidad) VALUES
("Marcelo", "Perez", "78965423", "Cardiologia"),
("Fernando", "Navarro", "55588776", "Kinesiologia");

    -- 3 registros de historial clínico

INSERT INTO historial_clinico (id_mascota, id_veterinario, descripcion) VALUES
(1,1,"Chequeo"),
(2,2,"Entablillado"),
(3,1,"Radiografia");


-- Ejercicio 7 – Actualizar registros

    -- Cambiar la dirección de un dueño (por ID o nombre).

UPDATE duenos
SET direccion = "Nueva calle 123"
WHERE id = 2;

    -- Actualizar la especialidad de un veterinario (por ID o matrícula).

UPDATE veterinarios
SET especialidad = "Psicologia canina"
WHERE id = 1;

    -- Editar la descripción de un historial clínico (por ID).

UPDATE historial_clinico
SET descripcion = "Le hicimos mimitos en la panza"
WHERE id = 3;


-- Ejercicio 8 – Eliminar registros

    -- Eliminar una mascota (por ID o nombre).

DELETE FROM mascotas WHERE id = 3;


-- Ejercicio 9 – JOIN simple

    --Consulta que muestre:
    --● Nombre de la mascota
    --● Especie
    --● Nombre completo del dueño (nombre + apellido)

SELECT mascotas.nombre, mascotas.especie, duenos.nombre, duenos.apellido
FROM mascotas
JOIN duenos ON mascotas.id_dueno = duenos.id;


-- Ejercicio 10 – JOIN múltiple con historial
    
    --Consulta que muestre todas las entradas del historial clínico con:
    --● Nombre y especie de la mascota
    --● Nombre completo del dueño
    --● Nombre completo del veterinario
    --● Fecha de registro
    --● Descripción
    --● Ordenados por fecha de registro descendente (DESC).

SELECT 
    mascotas.nombre,
    mascotas.especie,
    duenos.nombre,
    duenos.apellido,
    veterinarios.nombre,
    veterinarios.apellido,
    historial_clinico.fecha_registro,
    historial_clinico.descripcion
FROM historial_clinico
JOIN mascotas ON historial_clinico.id_mascota = mascotas.id
JOIN duenos ON mascotas.id_dueno = duenos.id
JOIN veterinarios ON historial_clinico.id_veterinario = veterinarios.id
ORDER BY historial_clinico.fecha_registro DESC;