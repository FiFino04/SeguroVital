-- =============================================
-- SCRIPT: 01_ddl.sql
-- DESCRIPCIÓN: Creación de base de datos, tablas y restricciones
-- =============================================

IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'SeguroVital')
BEGIN
    CREATE DATABASE SeguroVital;
END
GO

USE SeguroVital;
GO

-- 1. Tabla ASEGURADO
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ASEGURADO')
BEGIN
    CREATE TABLE ASEGURADO (
        ID_ASEGURADO INT IDENTITY(1,1) NOT NULL,
        Nombre VARCHAR(50) NOT NULL,
        Apellido VARCHAR(50) NOT NULL,
        Cedula VARCHAR(15) NOT NULL,
        Fecha_Nacimiento DATE NOT NULL,
        Correo_Electronico VARCHAR(50) NOT NULL,
        Telefono_Contacto VARCHAR(15) NULL,
        Estado_Asegurado VARCHAR(10) NOT NULL CONSTRAINT DF_ASEGURADO_ESTADO DEFAULT 'Activo',
        Fecha_Afiliacion DATE NOT NULL,
        CONSTRAINT PK_ASEGURADO PRIMARY KEY (ID_ASEGURADO),
        CONSTRAINT UQ_ASEGURADO_CEDULA UNIQUE (Cedula),
        CONSTRAINT CK_ASEGURADO_ESTADO CHECK (Estado_Asegurado IN ('Activo', 'Inactivo'))
    );
END
GO

-- 2. Tabla MEDICO
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'MEDICO')
BEGIN
    CREATE TABLE MEDICO (
        ID_MEDICO INT IDENTITY(1,1) NOT NULL,
        Exequatur VARCHAR(20) NOT NULL,
        Nombre VARCHAR(50) NOT NULL,
        Apellido VARCHAR(50) NOT NULL,
        Especialidad VARCHAR(50) NOT NULL,
        Telefono_Consultorio VARCHAR(15) NULL,
        Direccion_Consultorio_Centro VARCHAR(150) NULL,
        Correo_institucional VARCHAR(100) NOT NULL,
        CONSTRAINT PK_MEDICO PRIMARY KEY (ID_MEDICO),
        CONSTRAINT UQ_MEDICO_EXEQUATUR UNIQUE (Exequatur),
        CONSTRAINT CK_MEDICO_CORREO CHECK (Correo_institucional LIKE '%@%.%')
    );
END
GO

-- 3. Tabla POLIZA
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'POLIZA')
BEGIN
    CREATE TABLE POLIZA (
        ID_POLIZA INT IDENTITY(1,1) NOT NULL,
        Numero_Poliza VARCHAR(50) NOT NULL,
        Fecha_Inicio DATE NOT NULL,
        Fecha_Fin DATE NOT NULL,
        Monto_Cobertura MONEY NOT NULL,
        Estado_Poliza VARCHAR(15) NOT NULL,
        Fecha_Contratacion DATE NOT NULL,
        CONSTRAINT PK_POLIZA PRIMARY KEY (ID_POLIZA),
        CONSTRAINT UQ_POLIZA_NUMERO UNIQUE (Numero_Poliza),
        CONSTRAINT CK_POLIZA_ESTADO CHECK (Estado_Poliza IN ('Activa', 'Cancelada', 'Vencida'))
    );
END
GO

-- 4. Tabla RECLAMACION
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'RECLAMACION')
BEGIN
    CREATE TABLE RECLAMACION (
        ID_RECLAMACION INT IDENTITY(1,1) NOT NULL,
        Fecha_Reclamacion DATE NOT NULL,
        Monto_Reclamado MONEY NOT NULL,
        Estado_Reclamacion VARCHAR(20) NOT NULL,
        Descripcion VARCHAR(300) NULL,
        DocumentosSoporte VARBINARY(MAX) NULL,
        ID_ASEGURADO INT NOT NULL,
        ID_POLIZA INT NOT NULL,
        ID_MEDICO INT NULL,
        CONSTRAINT PK_RECLAMACION PRIMARY KEY (ID_RECLAMACION),
        CONSTRAINT CK_RECLAMACION_ESTADO CHECK (Estado_Reclamacion IN ('En Revisión', 'Aprobada', 'Rechazada')),
        CONSTRAINT FK_RECLAMACION_ASEGURADO FOREIGN KEY (ID_ASEGURADO) REFERENCES ASEGURADO(ID_ASEGURADO),
        CONSTRAINT FK_RECLAMACION_POLIZA FOREIGN KEY (ID_POLIZA) REFERENCES POLIZA(ID_POLIZA),
        CONSTRAINT FK_RECLAMACION_MEDICO FOREIGN KEY (ID_MEDICO) REFERENCES MEDICO(ID_MEDICO)
    );
END
GO

-- 5. Tabla ASEGURADO_POLIZA
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ASEGURADO_POLIZA')
BEGIN
    CREATE TABLE ASEGURADO_POLIZA (
        ID_ASEGURADO INT NOT NULL,
        ID_POLIZA INT NOT NULL,
        ROL VARCHAR(20) NOT NULL,
        Fecha_Alta DATE NOT NULL,
        CONSTRAINT PK_ASEGURADO_POLIZA PRIMARY KEY (ID_ASEGURADO, ID_POLIZA),
        CONSTRAINT CK_ASEGURADO_POLIZA_ROL CHECK (ROL IN ('Titular', 'Beneficiario')),
        CONSTRAINT FK_ASEGURADO_POLIZA_ASEGURADO FOREIGN KEY (ID_ASEGURADO) REFERENCES ASEGURADO(ID_ASEGURADO),
        CONSTRAINT FK_ASEGURADO_POLIZA_POLIZA FOREIGN KEY (ID_POLIZA) REFERENCES POLIZA(ID_POLIZA)
    );
END
GO