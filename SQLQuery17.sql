-- =============================================
-- SCRIPT: 05_seguridad.sql
-- DESCRIPCIÓN: Creación de usuario de mínimo privilegio (a prueba de errores)
-- =============================================
USE master;
GO

-- Crear el Login solo si no existe
IF NOT EXISTS (SELECT * FROM sys.server_principals WHERE name = 'Usuario_Consulta')
BEGIN
    CREATE LOGIN Usuario_Consulta WITH PASSWORD = 'Seguro2024!';
END
GO

USE SeguroVital;
GO

-- Crear el Usuario en la base de datos solo si no existe
IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = 'Usuario_Consulta')
BEGIN
    CREATE USER Usuario_Consulta FOR LOGIN Usuario_Consulta;
END
GO

-- Asignarle el rol de lectura (SELECT)
ALTER ROLE db_datareader ADD MEMBER Usuario_Consulta;
GO