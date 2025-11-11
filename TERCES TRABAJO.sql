CREATE TABLE Pacientes (
  num_historia INT PRIMARY KEY,
  nombre VARCHAR(100),
  direccion VARCHAR(150),
  telefono VARCHAR(20)
);

CREATE TABLE Medicos (
  num_colegiatura INT PRIMARY KEY,
  nombre VARCHAR(100),
  especialidad VARCHAR(100)
);

CREATE TABLE Citas (
  id_cita INT PRIMARY KEY,
  num_historia INT,
  num_colegiatura INT,
  fecha DATE,
  hora TIME,
  FOREIGN KEY (num_historia) REFERENCES Pacientes(num_historia),
  FOREIGN KEY (num_colegiatura) REFERENCES Medicos(num_colegiatura)
);
