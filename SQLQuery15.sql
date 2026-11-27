-- =============================================
-- SCRIPT: 03_consultas.sql
-- DESCRIPCIÓN: Consultas con JOIN, agregación y subconsultas
-- =============================================
USE SeguroVital;
GO

-- CONSULTA 1 (JOIN): Listar el nombre del asegurado, el monto de su reclamación y el nombre del médico que lo atendió.
-- Pregunta que responde: ¿Qué asegurados han hecho reclamaciones y quién los atendió?
SELECT 
    A.Nombre + ' ' + A.Apellido AS 'Nombre del Asegurado',
    R.Monto_Reclamado AS 'Monto Reclamado',
    M.Nombre + ' ' + M.Apellido AS 'Médico Tratante',
    R.Estado_Reclamacion AS 'Estado'
FROM RECLAMACION R
INNER JOIN ASEGURADO A ON R.ID_ASEGURADO = A.ID_ASEGURADO
INNER JOIN MEDICO M ON R.ID_MEDICO = M.ID_MEDICO;
GO

-- CONSULTA 2 (Agregación + JOIN): Total reclamado y cantidad de casos por médico.
-- Pregunta que responde: ¿Cuál es el monto total reclamado por cada médico y cuántos casos ha atendido?
SELECT 
    M.Nombre + ' ' + M.Apellido AS 'Médico',
    M.Especialidad AS 'Especialidad',
    COUNT(R.ID_RECLAMACION) AS 'Cantidad de Casos',
    SUM(R.Monto_Reclamado) AS 'Total Reclamado'
FROM MEDICO M
INNER JOIN RECLAMACION R ON M.ID_MEDICO = R.ID_MEDICO
GROUP BY M.ID_MEDICO, M.Nombre, M.Apellido, M.Especialidad
ORDER BY [Total Reclamado] DESC;
GO

-- CONSULTA 3 (Subconsulta): Asegurados con pólizas de cobertura superior al promedio.
-- Pregunta que responde: ¿Qué asegurados tienen pólizas con una cobertura mayor al promedio de todas las pólizas?
SELECT 
    A.Nombre + ' ' + A.Apellido AS 'Asegurado',
    P.Numero_Poliza AS 'Número de Póliza',
    P.Monto_Cobertura AS 'Cobertura',
    AP.ROL AS 'Rol en la Póliza'
FROM ASEGURADO A
INNER JOIN ASEGURADO_POLIZA AP ON A.ID_ASEGURADO = AP.ID_ASEGURADO
INNER JOIN POLIZA P ON AP.ID_POLIZA = P.ID_POLIZA
WHERE P.Monto_Cobertura > (SELECT AVG(Monto_Cobertura) FROM POLIZA);
GO