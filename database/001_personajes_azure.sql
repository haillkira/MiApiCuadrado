-- Ejecutar en la base Azure SQL existente de Inmobiliaria.
-- Los nombres y tipos coinciden con Models/Personaje.cs.
IF SCHEMA_ID(N'Tarea2Cuadrado') IS NULL
    EXEC(N'CREATE SCHEMA Tarea2Cuadrado');
GO

IF OBJECT_ID(N'Tarea2Cuadrado.Personajes', N'U') IS NULL
BEGIN
    CREATE TABLE Tarea2Cuadrado.Personajes (
        Id INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Tarea2Cuadrado_Personajes PRIMARY KEY,
        Nombre NVARCHAR(150) NOT NULL,
        Tripulacion NVARCHAR(150) NOT NULL,
        Fruta NVARCHAR(150) NULL,
        Recompensa BIGINT NULL,
        Edad INT NULL,
        Rol NVARCHAR(150) NULL
    );
END;
GO

-- Se puede ejecutar varias veces sin duplicar estos registros.
INSERT INTO Tarea2Cuadrado.Personajes (Nombre, Tripulacion, Fruta, Recompensa, Edad, Rol)
SELECT v.Nombre, v.Tripulacion, v.Fruta, v.Recompensa, v.Edad, v.Rol
FROM (VALUES
    (N'Monkey D. Luffy', N'Sombrero de Paja', N'Gomu Gomu', CONVERT(BIGINT, 3000000000), 19, N'Capitán'),
    (N'Roronoa Zoro', N'Sombrero de Paja', NULL, CONVERT(BIGINT, 1111000000), 21, N'Espadachín'),
    (N'Nami', N'Sombrero de Paja', NULL, CONVERT(BIGINT, 366000000), 20, N'Navegante'),
    (N'Usopp', N'Sombrero de Paja', NULL, CONVERT(BIGINT, 500000000), 19, N'Francotirador'),
    (N'Sanji', N'Sombrero de Paja', NULL, CONVERT(BIGINT, 1032000000), 21, N'Cocinero'),
    (N'Tony Tony Chopper', N'Sombrero de Paja', N'Hito Hito', CONVERT(BIGINT, 1000), 17, N'Médico'),
    (N'Nico Robin', N'Sombrero de Paja', N'Hana Hana', CONVERT(BIGINT, 930000000), 30, N'Arqueóloga'),
    (N'Franky', N'Sombrero de Paja', NULL, CONVERT(BIGINT, 394000000), 36, N'Carpintero'),
    (N'Brook', N'Sombrero de Paja', N'Yomi Yomi', CONVERT(BIGINT, 383000000), 90, N'Músico'),
    (N'Jinbe', N'Sombrero de Paja', NULL, CONVERT(BIGINT, 1100000000), 46, N'Timonel')
) AS v(Nombre, Tripulacion, Fruta, Recompensa, Edad, Rol)
WHERE NOT EXISTS (SELECT 1 FROM Tarea2Cuadrado.Personajes AS p WHERE p.Nombre = v.Nombre);
GO

SELECT COUNT(*) AS TotalPersonajes FROM Tarea2Cuadrado.Personajes;
SELECT * FROM Tarea2Cuadrado.Personajes ORDER BY Id;
