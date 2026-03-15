/* PROYECTO: GESTOR DE ACTIVIDADES EXTRACURRICULARES - UTEC
   ENTREGA: SEGUNDA ENTREGA (CONEXIÓN ADO.NET Y CRUD)
   GRUPO: 12
*/

-- 1. CREACIÓN DE LA BASE DE DATOS
CREATE DATABASE GestionActividades_G12;
GO

USE GestionActividades_G12;
GO

-- 2. TABLA DE CATEGORÍAS (Para llenar el DropDownList)
CREATE TABLE Categorias (
    id_categoria INT PRIMARY KEY IDENTITY(1,1),
    nombre_categoria VARCHAR(50) NOT NULL
);

-- 3. TABLA DE EVENTOS (Entidad Principal - CRUD 1)
CREATE TABLE Eventos (
    id_evento INT PRIMARY KEY IDENTITY(1,1),
    nombre_evento VARCHAR(100) NOT NULL,
    descripcion VARCHAR(MAX) NULL,
    fecha DATETIME NULL,
    id_categoria INT,
    cupos_disponibles INT,
    CONSTRAINT FK_Categoria FOREIGN KEY (id_categoria) REFERENCES Categorias(id_categoria)
);

-- 4. TABLA DE INSCRIPCIONES (Entidad Relacionada - CRUD 2)
CREATE TABLE Inscripciones (
    id_inscripcion INT PRIMARY KEY IDENTITY(1,1),
    carnet_estudiante VARCHAR(12) NOT NULL,
    nombre_estudiante VARCHAR(100) NOT NULL,
    id_evento INT,
    fecha_registro DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_EventoInscripcion FOREIGN KEY (id_evento) REFERENCES Eventos(id_evento)
);

-- 5. DATOS DE PRUEBA INICIALES
INSERT INTO Categorias (nombre_categoria) VALUES 
('Deportes'), 
('Académico'), 
('Cultura y Arte'), 
('Tecnología'),
('Social / Voluntariado');

-- 6. CONSULTA DE PRUEBA (PARA VERIFICAR INNER JOIN)
-- SELECT i.carnet_estudiante, i.nombre_estudiante, e.nombre_evento 
-- FROM Inscripciones i 
-- INNER JOIN Eventos e ON i.id_evento = e.id_evento;/* PROYECTO: GESTOR DE ACTIVIDADES EXTRACURRICULARES - UTEC
   ENTREGA: SEGUNDA ENTREGA (CONEXIÓN ADO.NET Y CRUD)
   GRUPO: 12
*/

-- 1. CREACIÓN DE LA BASE DE DATOS
CREATE DATABASE GestionActividades_G12;
GO

USE GestionActividades_G12;
GO

-- 2. TABLA DE CATEGORÍAS (Para llenar el DropDownList)
CREATE TABLE Categorias (
    id_categoria INT PRIMARY KEY IDENTITY(1,1),
    nombre_categoria VARCHAR(50) NOT NULL
);

-- 3. TABLA DE EVENTOS (Entidad Principal - CRUD 1)
CREATE TABLE Eventos (
    id_evento INT PRIMARY KEY IDENTITY(1,1),
    nombre_evento VARCHAR(100) NOT NULL,
    descripcion VARCHAR(MAX) NULL,
    fecha DATETIME NULL,
    id_categoria INT,
    cupos_disponibles INT,
    CONSTRAINT FK_Categoria FOREIGN KEY (id_categoria) REFERENCES Categorias(id_categoria)
);

-- 4. TABLA DE INSCRIPCIONES (Entidad Relacionada - CRUD 2)
CREATE TABLE Inscripciones (
    id_inscripcion INT PRIMARY KEY IDENTITY(1,1),
    carnet_estudiante VARCHAR(12) NOT NULL,
    nombre_estudiante VARCHAR(100) NOT NULL,
    id_evento INT,
    fecha_registro DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_EventoInscripcion FOREIGN KEY (id_evento) REFERENCES Eventos(id_evento)
);

-- 5. DATOS DE PRUEBA INICIALES
INSERT INTO Categorias (nombre_categoria) VALUES 
('Deportes'), 
('Académico'), 
('Cultura y Arte'), 
('Tecnología');

-- 6. CONSULTA DE PRUEBA (PARA VERIFICAR INNER JOIN)
-- SELECT i.carnet_estudiante, i.nombre_estudiante, e.nombre_evento 
-- FROM Inscripciones i 
-- INNER JOIN Eventos e ON i.id_evento = e.id_evento;
