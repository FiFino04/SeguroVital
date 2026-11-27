-- =============================================
-- SCRIPT: 06_indices.sql
-- DESCRIPCIÓN: Creación de índices justificados (a prueba de errores)
-- =============================================
USE SeguroVital;
GO

-- Índice para búsquedas rápidas por Apellido de Asegurado.
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_ASEGURADO_APELLIDO' AND object_id = OBJECT_ID('ASEGURADO'))
BEGIN
    CREATE NONCLUSTERED INDEX IX_ASEGURADO_APELLIDO ON ASEGURADO (Apellido);
END
GO

-- Índice para búsquedas rápidas por Estado de Reclamación.
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_RECLAMACION_ESTADO' AND object_id = OBJECT_ID('RECLAMACION'))
BEGIN
    CREATE NONCLUSTERED INDEX IX_RECLAMACION_ESTADO ON RECLAMACION (Estado_Reclamacion);
END
GO