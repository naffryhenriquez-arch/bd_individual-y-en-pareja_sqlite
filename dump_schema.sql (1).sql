CREATE TABLE categorias (
  id_categoria INTEGER PRIMARY KEY AUTOINCREMENT,
  nombre_categoria VARCHAR(100) NOT NULL UNIQUE,
  estado VARCHAR(20) NOT NULL DEFAULT 'ACTIVA' CHECK (estado IN ('ACTIVA','INACTIVA'))
);

CREATE TABLE libros (
  id_libro INTEGER PRIMARY KEY AUTOINCREMENT,
  nombre_libro VARCHAR(150) NOT NULL,
  id_categoria INTEGER NOT NULL,
  isbn VARCHAR(30) NOT NULL UNIQUE,
  cantidad_disponible INTEGER NOT NULL DEFAULT 0 CHECK (cantidad_disponible >= 0),
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria) ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE personas (
  id_persona INTEGER PRIMARY KEY AUTOINCREMENT,
  nombres VARCHAR(100) NOT NULL,
  apellidos VARCHAR(100) NOT NULL,
  fecha_inscripcion DATE NOT NULL DEFAULT CURRENT_DATE,
  UNIQUE (nombres, apellidos)
);

CREATE TABLE prestamos (
  id_prestamo INTEGER PRIMARY KEY AUTOINCREMENT,
  id_libro INTEGER NOT NULL,
  id_persona INTEGER NOT NULL,
  fecha_prestamo DATE NOT NULL DEFAULT CURRENT_DATE,
  fecha_devolucion DATE,
  cantidad INTEGER NOT NULL DEFAULT 1 CHECK (cantidad > 0),
  multa DECIMAL(10,2) NOT NULL DEFAULT 0.00 CHECK (multa >= 0),
  FOREIGN KEY (id_libro) REFERENCES libros(id_libro) ON UPDATE CASCADE ON DELETE RESTRICT,
  FOREIGN KEY (id_persona) REFERENCES personas(id_persona) ON UPDATE CASCADE ON DELETE RESTRICT,
  CHECK (fecha_devolucion IS NULL OR fecha_devolucion >= fecha_prestamo)
);

CREATE TABLE sqlite_sequence(name,seq);

CREATE TABLE usuarios (
  id_usuario INTEGER PRIMARY KEY AUTOINCREMENT,
  nombres VARCHAR(100) NOT NULL,
  apellidos VARCHAR(100) NOT NULL,
  usuario VARCHAR(30) NOT NULL UNIQUE,
  clave_hash VARCHAR(255) NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_libros_categoria ON libros(id_categoria);

CREATE INDEX idx_personas_apellidos ON personas(apellidos);

CREATE INDEX idx_prestamos_libro ON prestamos(id_libro);

CREATE INDEX idx_prestamos_persona ON prestamos(id_persona);
