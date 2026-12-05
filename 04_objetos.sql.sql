-- =============================================
-- SCRIPT: 04_objetos.sql
-- DESCRIPCIÓN: Vista, Procedimiento Almacenado y Trigger
-- =============================================
USE SeguroVital;
GO

-- 1. VISTA: Resumen de Reclamaciones
CREATE OR ALTER VIEW VW_Resumen_Reclamaciones AS
SELECT 
    R.ID_RECLAMACION,
    A.Nombre + ' ' + A.Apellido AS 'Asegurado',
    M.Nombre + ' ' + M.Apellido AS 'Medico',
    R.Fecha_Reclamacion,
    R.Monto_Reclamado,
    R.Estado_Reclamacion
FROM RECLAMACION R
INNER JOIN ASEGURADO A ON R.ID_ASEGURADO = A.ID_ASEGURADO
LEFT JOIN MEDICO M ON R.ID_MEDICO = M.ID_MEDICO;
GO

-- 2. PROCEDIMIENTO ALMACENADO CON VALIDACIÓN
CREATE OR ALTER PROCEDURE SP_Insertar_Reclamacion
    @ID_ASEGURADO INT,
    @ID_POLIZA INT,
    @ID_MEDICO INT,
    @Monto DECIMAL(10,2),
    @Descripcion VARCHAR(300)
AS
BEGIN
    IF @Monto <= 0
    BEGIN
        RAISERROR('Error: El monto de la reclamación debe ser mayor a cero.', 16, 1);
        RETURN;
    END

    INSERT INTO RECLAMACION (Fecha_Reclamacion, Monto_Reclamado, Estado_Reclamacion, Descripcion, ID_ASEGURADO, ID_POLIZA, ID_MEDICO)
    VALUES (GETDATE(), @Monto, 'En Revisión', @Descripcion, @ID_ASEGURADO, @ID_POLIZA, @ID_MEDICO);
    
    PRINT 'Reclamación insertada correctamente.';
END
GO

-- 3. TRIGGER (Para varias filas)
CREATE OR ALTER TRIGGER TR_Reclamacion_Alerta_Monto
ON RECLAMACION
AFTER INSERT
AS
BEGIN
    UPDATE R
    SET R.Estado_Reclamacion = 'En Revisión'
    FROM RECLAMACION R
    INNER JOIN inserted I ON R.ID_RECLAMACION = I.ID_RECLAMACION
    WHERE I.Monto_Reclamado > 5000.00;
END
GO