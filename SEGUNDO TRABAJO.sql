CREATE TABLE Estudiantes (
  num_matricula INT PRIMARY KEY,
  nombre VARCHAR(100),
  correo VARCHAR(100)
);

CREATE TABLE Profesores (
  cod_profesor INT PRIMARY KEY,
  nombre VARCHAR(100),
  especialidad VARCHAR(100)
);

CREATE TABLE Cursos (
  cod_curso INT PRIMARY KEY,
  nombre VARCHAR(100),
  creditos INT,
  cod_profesor INT,
  FOREIGN KEY (cod_profesor) REFERENCES Profesores(cod_profesor)
);

CREATE TABLE Matriculas (
  id_matricula INT PRIMARY KEY,
  num_matricula INT,
  cod_curso INT,
  FOREIGN KEY (num_matricula) REFERENCES Estudiantes(num_matricula),
  FOREIGN KEY (cod_curso) REFERENCES Cursos(cod_curso)
);
