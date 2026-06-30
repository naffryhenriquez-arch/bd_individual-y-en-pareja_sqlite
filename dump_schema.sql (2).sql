CREATE TABLE carreras(
   id_carrera INT PRIMARY KEY,
   id_estudiante int,
   nombre_carrera VARCHAR(100) NOT NULL,
   total_materias INT
);

CREATE TABLE docentes(
  id_docente INT PRIMARY KEY,
  nombres VARCHAR(50) NOT NULL,
  apellidos VARCHAR(50) NOT NULL,
  dui VARCHAR(10) UNIQUE,
  correo VARCHAR(100) UNIQUE,
  telefono VARCHAR(15),
  direccion VARCHAR(200),
  especialidad VARCHAR(100),
  id_carrera INT,
  FOREIGN KEY (id_carrera) REFERENCES carreras(id_carrera)
);

CREATE TABLE estudiantes (
  id INT PRIMARY KEY,
  nombre VARCHAR (50),
  carrera VARCHAR (50),
  promedio FLOAT
);

CREATE TABLE materias(
   id_materia INT PRIMARY KEY,
   nombre_materia VARCHAR(100) NOT NULL,
   id_carrera INT NOT NULL,
   ciclo INT NOT NULL,
   FOREIGN KEY (id_carrera) REFERENCES carreras(id_carrera)
);

CREATE TABLE notas(
   id_nota INT PRIMARY KEY,
    id_estudiante INT NOT NULL,
    id_materia INT NOT NULL,
    nota_1 DECIMAL(4,2),
    nota_2 DECIMAL(4,2),
    nota_3 DECIMAL(4,2),
    promedio_final DECIMAL(4,2),
    fecha_registro DATE,
    FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id),
    FOREIGN KEY (id_materia) REFERENCES materias(id_materia)
);
