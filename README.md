# 🏥 Sistema de Gestión de Seguros Médicos - SeguroVital

## 📌 Descripción del Proyecto

**SeguroVital** es un sistema de gestión de seguros médicos diseñado para administrar el ciclo de vida completo de una aseguradora. El sistema permite registrar asegurados, gestionar pólizas, mantener un catálogo de médicos y procesar reclamaciones médicas realizadas por los pacientes.

La base de datos fue desarrollada siguiendo principios de **normalización hasta la Tercera Forma Normal (3FN)** para garantizar integridad, consistencia y eficiencia en el almacenamiento de la información.

---

## 🎯 Objetivos del Sistema

- Gestionar asegurados titulares y beneficiarios.
- Administrar pólizas de seguro médico.
- Registrar médicos y sus especialidades.
- Controlar reclamaciones y siniestros médicos.
- Mantener la integridad y seguridad de los datos.
- Optimizar consultas mediante índices y objetos programables.

---

## 🗂️ Modelo de Datos (5 Entidades)

La base de datos está compuesta por las siguientes entidades:

### 1. ASEGURADO
Almacena la información de las personas afiliadas al seguro.
*   **Características:**
    *   Cédula única (`UQ_`).
    *   Datos personales y de contacto.
    *   Fecha de afiliación.

### 2. MEDICO
Contiene la información de los profesionales de la salud.
*   **Características:**
    *   Exequátur único (`UQ_`).
    *   Especialidad médica.
    *   Información de contacto.

### 3. POLIZA
Representa los contratos de seguros médicos.
*   **Características:**
    *   Número de póliza único (`UQ_`).
    *   Fechas de vigencia.
    *   Monto de cobertura.

### 4. ASEGURADO_POLIZA (Tabla Intermedia)
Resuelve la relación **Muchos a Muchos (N:M)** entre asegurados y pólizas.
*   **Características:**
    *   Asocia asegurados con pólizas.
    *   Define el rol del asegurado: **Titular** o **Beneficiario**.

### 5. RECLAMACION
Registra las solicitudes de cobertura médica realizadas por los asegurados.
*   **Características:**
    *   Vinculación con asegurado y póliza.
    *   Asociación opcional con médico tratante (`NULL` permitido).
    *   Estado y monto reclamado.

---

## 🔗 Relaciones Implementadas

| Relación | Tipo |
| :--- | :--- |
| Asegurado ↔ Póliza | **N:M** |
| Póliza ↔ Reclamación | 1:N |
| Asegurado ↔ Reclamación | 1:N |
| Médico ↔ Reclamación | 1:N |

---

## ⚙️ Características Técnicas

### ✅ Integridad Referencial
Se implementaron llaves foráneas (`FK_`) para garantizar la consistencia de los datos y evitar registros huérfanos.

### ✅ Restricciones CHECK
Validaciones implementadas para prevenir información inválida:
*   Estados permitidos únicamente.
*   Correos electrónicos con formato básico válido.
*   Montos mayores que cero.
*   Valores obligatorios según reglas del negocio.

### ✅ Objetos Programables
*   **Vista:** `VW_Resumen_Reclamaciones` (permite generar reportes rápidos sobre las reclamaciones registradas).
*   **Procedimiento Almacenado:** `SP_Insertar_Reclamacion` (gestiona la inserción de reclamaciones validando el monto solicitado).
*   **Trigger:** `TR_Reclamacion_Alerta_Monto` (actualiza automáticamente el estado de una reclamación cuando el monto supera los $5,000).

### ✅ Seguridad
Se creó un usuario de consulta con privilegios mínimos:
*   **Usuario:** `Usuario_Consulta`
*   **Permisos:** Lectura (`SELECT`) únicamente (Mínimo Privilegio).

### ✅ Optimización
Índices implementados para mejorar el rendimiento:
*   `IX_ASEGURADO_APELLIDO`
*   `IX_RECLAMACION_ESTADO`

---

## 🚀 Despliegue del Proyecto (Orden de Scripts)

Para ejecutar correctamente el proyecto, los scripts deben ejecutarse en el siguiente orden. Todos están blindados para evitar errores si se ejecutan más de una vez.

| Paso | Archivo | Contenido |
| :---: | :--- | :--- |
| **1** | `01_ddl.sql` | Crea la base de datos `SeguroVital`, las tablas y restricciones (PK, FK, UQ, CHECK). |
| **2** | `02_datos.sql` | Inserta mínimo 10 registros por tabla respetando el orden de dependencias. |
| **3** | `03_consultas.sql` | Ejecuta consultas con JOIN, agregación y subconsultas para reportes gerenciales. |
| **4** | `04_objetos.sql` | Crea la Vista, el Procedimiento Almacenado y el Trigger. |
| **5** | `05_seguridad.sql` | Crea el Login y el Usuario de consulta con permisos de solo lectura. |
| **6** | `06_indices.sql` | Genera los índices utilizados para optimizar búsquedas y reportes. |

---


El modelo está compuesto por 5 entidades. A continuación se detalla la estructura y las relaciones:

### 🗂️ Entidades y Atributos Principales

*   **ASEGURADO**: (ID_ASEGURADO) PK, Cedula (UQ), Nombre, Apellido, Fecha_Nacimiento, Correo, Teléfono, Estado.
*   **MEDICO**: (ID_MEDICO) PK, Exequatur (UQ), Nombre, Apellido, Especialidad, Teléfono, Correo.
*   **POLIZA**: (ID_POLIZA) PK, Numero_Poliza (UQ), Fecha_Inicio, Fecha_Fin, Monto_Cobertura, Estado.
*   **ASEGURADO_POLIZA**: (ID_ASEGURADO, ID_POLIZA) PK Compuesta, Rol, Fecha_Alta.
*   **RECLAMACION**: (ID_RECLAMACION) PK, Fecha_Reclamacion, Monto_Reclamado, Estado, ID_ASEGURADO (FK), ID_POLIZA (FK), ID_MEDICO (FK).

## 📊 Diagrama Entidad-Relación (E-R)  

                                  DIAGRAMA ENTIDAD-RELACIÓN

                


       [ASEGURADO]                      [POLIZA]
       (ID_ASEGURADO) PK                (ID_POLIZA) PK
       (Cedula) UQ                      (Numero_Poliza) UQ
       (Nombre, Apellido)               (Monto_Cobertura)
       (Fecha_Nacimiento)               (Fecha_Inicio, Fecha_Fin)
             |                               |
             |                               |
             +-----------+       +-----------+
                         |       |
                  [ASEGURADO_POLIZA]  <--- (Resuelve N:M)
                  (ID_ASEGURADO) FK
                  (ID_POLIZA)    FK
                  (Rol, Fecha_Alta)
                         |
                         |
       [MEDICO]          |
       (ID_MEDICO) PK    |
       (Exequatur) UQ    |
       (Especialidad)    |
             |           |
             |           |
             +-----------+
                         |
                         |
                   [RECLAMACION]
                   (ID_RECLAMACION) PK
                   (Fecha_Reclamacion)
                   (Monto_Reclamado)
                   (Estado_Reclamacion)
                         ^
                         |
           +-------------+-------------+
           |             |             |
     [ID_ASEGURADO] [ID_POLIZA]  [ID_MEDICO]
         (FK)          (FK)         (FK Opcional)


PK = Llave Primaria
FK = Llave Foránea
UQ = Restricción Única
N:M = Relación Muchos a Muchos
