-- ANGEL GABRIEL CHAVEZ OTZOY
-- 24248
-- 06 / 02 / 2026

-- PARTE 3

-- setup 
\connect ejercicio0603;

-- tabla departamento
CREATE TABLE Departamento (
    id_departamento  INTEGER      NOT NULL,
    nombre           VARCHAR(100) NOT NULL UNIQUE,
    id_jefe          INTEGER,
    PRIMARY KEY (id_departamento)
);

-- tabla medico
-- relacion muchos a uno (un medico pertenece a un departamento)
CREATE TABLE Medico (
    num_colegiado    INTEGER      NOT NULL,
    nombre_completo  VARCHAR(200) NOT NULL,
    especialidad     VARCHAR(100) NOT NULL,
    telefono         VARCHAR(30)  NOT NULL,
    id_departamento  INTEGER      NOT NULL,
    PRIMARY KEY (num_colegiado),
    FOREIGN KEY (id_departamento) REFERENCES Departamento(id_departamento)
);

-- tabla paciente
CREATE TABLE Paciente (
    num_expediente   INTEGER      NOT NULL,
    nombre           VARCHAR(200) NOT NULL,
    fecha_nacimiento DATE         NOT NULL,
    direccion        VARCHAR(300),
    num_seguro       VARCHAR(50)  NOT NULL UNIQUE,
    PRIMARY KEY (num_expediente)
);

-- tabla telefono_paciente
-- relacion muchos a uno (un paciente puede tener varios telefonos)
CREATE TABLE Telefono_Paciente (
    id_telefono      INTEGER     NOT NULL,
    numero           VARCHAR(30) NOT NULL,
    num_expediente   INTEGER     NOT NULL,
    PRIMARY KEY (id_telefono),
    FOREIGN KEY (num_expediente) REFERENCES Paciente(num_expediente)
);

-- tabla sala
CREATE TABLE Sala (
    num_sala     INTEGER      NOT NULL,
    descripcion  VARCHAR(200),
    PRIMARY KEY (num_sala)
);

-- tabla cita
-- relacion muchos a uno (una cita pertenece a un paciente, medico y sala)
CREATE TABLE Cita (
    id_cita          INTEGER      NOT NULL,
    fecha            DATE         NOT NULL,
    hora             TIME         NOT NULL,
    motivo_consulta  VARCHAR(300) NOT NULL,
    estado           VARCHAR(20)  NOT NULL
                         CHECK (estado IN ('pendiente', 'completada', 'cancelada')),
    num_expediente   INTEGER      NOT NULL,
    num_colegiado    INTEGER      NOT NULL,
    num_sala         INTEGER      NOT NULL,
    PRIMARY KEY (id_cita),
    FOREIGN KEY (num_expediente) REFERENCES Paciente(num_expediente),
    FOREIGN KEY (num_colegiado)  REFERENCES Medico(num_colegiado),
    FOREIGN KEY (num_sala)       REFERENCES Sala(num_sala)
);

-- tabla diagnostico
CREATE TABLE Diagnostico (
    codigo_cie10  VARCHAR(10)  NOT NULL,
    descripcion   VARCHAR(500) NOT NULL,
    fecha_emision DATE         NOT NULL,
    PRIMARY KEY (codigo_cie10)
);

-- tabla intermedia cita_diagnostico
-- relacion muchos a muchos (una cita tiene varios diagnosticos y viceversa)
CREATE TABLE Cita_Diagnostico (
    id_cita       INTEGER     NOT NULL,
    codigo_cie10  VARCHAR(10) NOT NULL,
    PRIMARY KEY (id_cita, codigo_cie10),
    FOREIGN KEY (id_cita)      REFERENCES Cita(id_cita),
    FOREIGN KEY (codigo_cie10) REFERENCES Diagnostico(codigo_cie10)
);

-- tabla medicamento
CREATE TABLE Medicamento (
    id_medicamento   INTEGER      NOT NULL,
    nombre_generico  VARCHAR(150) NOT NULL,
    presentacion     VARCHAR(100) NOT NULL,
    dosis_recomendada VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_medicamento)
);

-- tabla intermedia prescripcion
-- relacion muchos a muchos (diagnostico y medicamento)
CREATE TABLE Prescripcion (
    codigo_cie10       VARCHAR(10) NOT NULL,
    id_medicamento     INTEGER     NOT NULL,
    cantidad_recetada  INTEGER     NOT NULL CHECK (cantidad_recetada > 0),
    duracion_dias      INTEGER     NOT NULL CHECK (duracion_dias > 0),
    PRIMARY KEY (codigo_cie10, id_medicamento),
    FOREIGN KEY (codigo_cie10)   REFERENCES Diagnostico(codigo_cie10),
    FOREIGN KEY (id_medicamento) REFERENCES Medicamento(id_medicamento)
);

-- tabla intermedia atiende
-- relacion muchos a muchos (un medico atiende varios pacientes y viceversa)
CREATE TABLE Atiende (
    num_colegiado   INTEGER NOT NULL,
    num_expediente  INTEGER NOT NULL,
    PRIMARY KEY (num_colegiado, num_expediente),
    FOREIGN KEY (num_colegiado)  REFERENCES Medico(num_colegiado),
    FOREIGN KEY (num_expediente) REFERENCES Paciente(num_expediente)
);
