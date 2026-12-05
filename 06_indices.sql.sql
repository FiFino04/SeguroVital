-- =============================================
-- SCRIPT: 06_indices.sql
-- DESCRIPCIÓN: Creación de índices justificados (a prueba de errores)
-- =============================================
USE SeguroVital;
GO

-- Índice para búsquedas rápidas por Apellido de Asegurado.
CREATE NONCLUSTERED INDEX IX_ASEGURADO_APELLIDO ON ASEGURADO (Apellido);
GO

-- Índice para búsquedas rápidas por Estado de Reclamación.
CREATE NONCLUSTERED INDEX IX_RECLAMACION_ESTADO ON RECLAMACION (Estado_Reclamacion);
GO