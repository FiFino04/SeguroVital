-- =============================================
-- SCRIPT: 02_datos.sql
-- DESCRIPCIÓN: Inserción de datos de prueba (a prueba de duplicados)
-- =============================================
USE SeguroVital;
GO

-- 1. Insertar Asegurados (solo si la tabla está vacía)
IF NOT EXISTS (SELECT 1 FROM ASEGURADO)
BEGIN
    INSERT INTO ASEGURADO (Nombre, Apellido, Cedula, Fecha_Nacimiento, Correo_Electronico, Telefono_Contacto, Estado_Asegurado, Fecha_Afiliacion)
    VALUES 
    ('Juan', 'Perez', '001-1234567-1', '1985-05-15', 'juan.perez@email.com', '809-555-1234', 'Activo', '2023-01-10'),
    ('Maria', 'Lopez', '001-7654321-2', '1990-08-22', 'maria.lopez@email.com', NULL, 'Activo', '2023-02-15'),
    ('Carlos', 'Gomez', '001-1112223-3', '1978-11-30', 'carlos.gomez@email.com', '829-555-5678', 'Activo', '2023-03-01'),
    ('Ana', 'Martinez', '001-3334445-4', '1995-02-14', 'ana.martinez@email.com', '849-555-9012', 'Inactivo', '2022-12-20'),
    ('Luis', 'Rodriguez', '001-5556667-5', '1982-07-07', 'luis.rodriguez@email.com', NULL, 'Activo', '2023-04-05'),
    ('Elena', 'Fernandez', '001-7778889-6', '2000-10-10', 'elena.fernandez@email.com', '809-555-3456', 'Activo', '2023-05-12'),
    ('Pedro', 'Sanchez', '001-9990001-7', '1970-01-25', 'pedro.sanchez@email.com', '829-555-7890', 'Activo', '2022-11-08'),
    ('Lucia', 'Diaz', '001-2223334-8', '1988-09-18', 'lucia.diaz@email.com', NULL, 'Inactivo', '2023-06-20'),
    ('Jorge', 'Ramirez', '001-4445556-9', '1992-04-03', 'jorge.ramirez@email.com', '849-555-2345', 'Activo', '2023-07-01'),
    ('Carmen', 'Torres', '001-6667778-0', '1975-12-12', 'carmen.torres@email.com', '809-555-6789', 'Activo', '2023-08-15');
END
GO

-- 2. Insertar Médicos
IF NOT EXISTS (SELECT 1 FROM MEDICO)
BEGIN
    INSERT INTO MEDICO (Exequatur, Nombre, Apellido, Especialidad, Telefono_Consultorio, Direccion_Consultorio_Centro, Correo_institucional)
    VALUES 
    ('EX-1001', 'Roberto', 'Vargas', 'Cardiología', '809-555-1111', 'Hospital Central, Piso 2', 'roberto.vargas@hospital.com'),
    ('EX-1002', 'Silvia', 'Mendez', 'Pediatría', NULL, 'Clínica Infantil, Consultorio 4', 'silvia.mendez@clinica.com'),
    ('EX-1003', 'Andres', 'Castillo', 'Dermatología', '829-555-2222', 'Torre Médica, Oficina 501', 'andres.castillo@torre.com'),
    ('EX-1004', 'Patricia', 'Rojas', 'Ginecología', '849-555-3333', NULL, 'patricia.rojas@salud.com'),
    ('EX-1005', 'Fernando', 'Herrera', 'Traumatología', '809-555-4444', 'Hospital del Norte, Bloque B', 'fernando.herrera@norte.com'),
    ('EX-1006', 'Gabriela', 'Santos', 'Oftalmología', NULL, NULL, 'gabriela.santos@vision.com'),
    ('EX-1007', 'Hector', 'Morales', 'Medicina General', '829-555-5555', 'Centro Médico Familiar', 'hector.morales@familiar.com'),
    ('EX-1008', 'Diana', 'Peralta', 'Neurología', '849-555-6666', 'Hospital Metropolitano, Piso 4', 'diana.peralta@metro.com'),
    ('EX-1009', 'Ricardo', 'Guzman', 'Urología', '809-555-7777', NULL, 'ricardo.guzman@uro.com'),
    ('EX-1010', 'Valeria', 'Núñez', 'Endocrinología', NULL, 'Clínica de Especialidades', 'valeria.nunez@especialidades.com');
END
GO

-- 3. Insertar Pólizas
IF NOT EXISTS (SELECT 1 FROM POLIZA)
BEGIN
    INSERT INTO POLIZA (Numero_Poliza, Fecha_Inicio, Fecha_Fin, Monto_Cobertura, Estado_Poliza, Fecha_Contratacion)
    VALUES 
    ('POL-2023-001', '2023-01-01', '2023-12-31', 50000.00, 'Activa', '2022-12-15'),
    ('POL-2023-002', '2023-02-01', '2024-01-31', 100000.00, 'Activa', '2023-01-20'),
    ('POL-2023-003', '2023-03-01', '2024-02-29', 75000.00, 'Activa', '2023-02-15'),
    ('POL-2023-004', '2022-12-01', '2023-11-30', 30000.00, 'Vencida', '2022-11-10'),
    ('POL-2023-005', '2023-04-01', '2024-03-31', 150000.00, 'Activa', '2023-03-20'),
    ('POL-2023-006', '2023-05-01', '2024-04-30', 60000.00, 'Activa', '2023-04-15'),
    ('POL-2023-007', '2023-06-01', '2024-05-31', 80000.00, 'Activa', '2023-05-25'),
    ('POL-2023-008', '2023-01-15', '2024-01-14', 120000.00, 'Cancelada', '2023-01-05'),
    ('POL-2023-009', '2023-07-01', '2024-06-30', 45000.00, 'Activa', '2023-06-20'),
    ('POL-2023-010', '2023-08-01', '2024-07-31', 90000.00, 'Activa', '2023-07-15');
END
GO

-- 4. Insertar en la tabla intermedia
IF NOT EXISTS (SELECT 1 FROM ASEGURADO_POLIZA)
BEGIN
    INSERT INTO ASEGURADO_POLIZA (ID_ASEGURADO, ID_POLIZA, ROL, Fecha_Alta)
    VALUES 
    (1, 1, 'Titular', '2023-01-05'),
    (2, 1, 'Beneficiario', '2023-01-05'),
    (3, 2, 'Titular', '2023-01-25'),
    (4, 2, 'Beneficiario', '2023-01-25'),
    (5, 3, 'Titular', '2023-02-20'),
    (6, 3, 'Beneficiario', '2023-02-20'),
    (7, 4, 'Titular', '2022-11-15'),
    (8, 5, 'Titular', '2023-03-25'),
    (9, 6, 'Titular', '2023-04-20'),
    (10, 7, 'Titular', '2023-05-30');
END
GO

-- 5. Insertar Reclamaciones
IF NOT EXISTS (SELECT 1 FROM RECLAMACION)
BEGIN
    INSERT INTO RECLAMACION (Fecha_Reclamacion, Monto_Reclamado, Estado_Reclamacion, Descripcion, DocumentosSoporte, ID_ASEGURADO, ID_POLIZA, ID_MEDICO)
    VALUES 
    ('2023-02-10', 1500.00, 'Aprobada', 'Consulta por dolor de pecho y electrocardiograma.', NULL, 1, 1, 1),
    ('2023-02-20', 800.00, 'Aprobada', 'Control pediátrico de rutina.', NULL, 2, 1, 2),
    ('2023-03-05', 2500.00, 'En Revisión', 'Tratamiento dermatológico por alergia severa.', NULL, 3, 2, 3),
    ('2023-03-15', 1200.00, 'Aprobada', 'Consulta ginecológica y ultrasonido.', NULL, 4, 2, 4),
    ('2023-04-10', 3000.00, 'Rechazada', 'Cirugía estética no cubierta por la póliza.', NULL, 5, 3, NULL),
    ('2023-04-25', 500.00, 'Aprobada', 'Examen de la vista y receta de lentes.', NULL, 6, 3, 6),
    ('2023-05-12', 950.00, 'En Revisión', 'Consulta general por fiebre y malestar.', NULL, 7, 4, 7),
    ('2023-06-01', 4000.00, 'Aprobada', 'Tratamiento neurológico por migraña crónica.', NULL, 8, 5, 8),
    ('2023-07-20', 1500.00, 'Aprobada', 'Consulta urológica y análisis de laboratorio.', NULL, 9, 6, 9),
    ('2023-08-30', 1000.00, 'En Revisión', 'Control endocrinológico por tiroides.', NULL, 10, 7, 10);
END
GO