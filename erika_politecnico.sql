-- Usar la base de datos Instituto_Tecnico_MEDELLIN
USE Instituto_Tecnico_MEDELLIN;

-- Crear la tabla Curso_academico si no existe (para SQL Server no usamos `IF NOT EXISTS` en CREATE TABLE)
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name = 'Curso_academico' AND xtype = 'U')
BEGIN
    CREATE TABLE Curso_academico (
        Id_curso VARCHAR(8) PRIMARY KEY NOT NULL,
        Nombre_curso VARCHAR(100) NOT NULL
    );
END

-- Crear la tabla Docente si no existe
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name = 'Docente' AND xtype = 'U')
BEGIN
    CREATE TABLE Docente (
        Id_docente VARCHAR(8) PRIMARY KEY NOT NULL,
        Nombres VARCHAR(30) NOT NULL,
        Apellidos VARCHAR(30) NOT NULL,
        Programa VARCHAR(50) NOT NULL,
        Dirección VARCHAR(50) NOT NULL,
        Teléfono VARCHAR(25) NOT NULL,
        Correo_Electronico VARCHAR(50) NOT NULL,
        Fecha_Inicio DATE NOT NULL,
        Fecha_Termino DATE NOT NULL,
        Id_curso VARCHAR(8) NOT NULL,
        FOREIGN KEY (Id_curso) REFERENCES Curso_academico(Id_curso)
    );
END

-- Insertar datos de ejemplo en la tabla Docente
INSERT INTO Docente (Id_docente, Nombres, Apellidos, Programa, Dirección, Teléfono, Correo_Electronico, Fecha_Inicio, Fecha_Termino, Id_curso)
VALUES
('D001', 'Juan', 'Pérez', 'Matemáticas', 'Calle Ficticia 123', '3012345678', 'juan.perez@example.com', '2022-01-01', '2025-01-01', 'C001'),
('D002', 'María', 'Gómez', 'Biología', 'Avenida Central 456', '3012345679', 'maria.gomez@example.com', '2021-05-01', '2024-05-01', 'C002');
