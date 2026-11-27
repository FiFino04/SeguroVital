# SeguroVital
🏥 Sistema de Gestión de Seguros Médicos - SeguroVital
📌 Descripción del Proyecto
SeguroVital es un sistema de gestión de seguros médicos diseñado para administrar el ciclo de vida completo de una aseguradora. El sistema permite registrar asegurados, gestionar pólizas, mantener un catálogo de médicos y procesar reclamaciones médicas realizadas por los pacientes.

La base de datos fue desarrollada siguiendo principios de normalización hasta la Tercera Forma Normal (3FN) para garantizar integridad, consistencia y eficiencia en el almacenamiento de la información.

🎯 Objetivos del Sistema
Gestionar asegurados titulares y beneficiarios.
Administrar pólizas de seguro médico.
Registrar médicos y sus especialidades.
Controlar reclamaciones y siniestros médicos.
Mantener la integridad y seguridad de los datos.
Optimizar consultas mediante índices y objetos programables.
🗂️ Modelo de Datos
La base de datos está compuesta por las siguientes entidades:

1. ASEGURADO
Almacena la información de las personas afiliadas al seguro.

Características:

Cédula única.
Datos personales y de contacto.
Fecha de contratación.
2. MEDICO
Contiene la información de los profesionales de la salud.

Características:

Exequátur único.
Especialidad médica.
Información de contacto.
3. POLIZA
Representa los contratos de seguros médicos.

Características:

Número de póliza.
Fechas de vigencia.
Monto de cobertura.
4. ASEGURADO_POLIZA
Tabla intermedia que resuelve la relación Muchos a Muchos (N:M) entre asegurados y pólizas.

Características:

Asocia asegurados con pólizas.
Define si el asegurado es:
Titular
Beneficiario
5. RECLAMACION
Registra las solicitudes de cobertura médica realizadas por los asegurados.

Características:

Vinculación con asegurado.
Vinculación con póliza.
Asociación opcional con médico tratante.
Estado y monto reclamado.
🔗 Relaciones Implementadas
Relación	Tipo
Asegurado ↔ Póliza	N:M
Póliza ↔ Reclamación	1:N
Asegurado ↔ Reclamación	1:N
Médico ↔ Reclamación	1:N
⚙️ Características Técnicas
✅ Integridad Referencial
Se implementaron llaves foráneas (FK) para garantizar la consistencia de los datos y evitar registros huérfanos.

✅ Restricciones CHECK
Validaciones implementadas para prevenir información inválida:

Estados permitidos únicamente.
Correos electrónicos con formato básico válido.
Montos mayores que cero.
Valores obligatorios según reglas del negocio.
✅ Objetos Programables
Vista
VW_Resumen_Reclamaciones
Permite generar reportes rápidos sobre las reclamaciones registradas.

Procedimiento Almacenado
SP_Insertar_Reclamacion
Gestiona la inserción de reclamaciones validando el monto solicitado.

Trigger
TR_Reclamacion_Alerta_Monto
Actualiza automáticamente el estado de una reclamación cuando el monto supera los $5,000.

✅ Seguridad
Se creó un usuario de consulta con privilegios mínimos:

Usuario_Consulta
Permisos:

Lectura (SELECT) únicamente.
✅ Optimización
Índices implementados para mejorar el rendimiento:

IX_ASEGURADO_APELLIDO
IX_RECLAMACION_ESTADO
🚀 Despliegue del Proyecto
Para ejecutar correctamente el proyecto, los scripts deben ejecutarse en el siguiente orden:

1️⃣ Crear estructura de la base de datos
01_ddl.sql
Crea:

Base de datos SeguroVital
Tablas
Restricciones PK
Restricciones FK
Restricciones UQ
Restricciones CHECK
2️⃣ Insertar datos de prueba
02_datos.sql
Inserta datos de ejemplo respetando el orden de dependencias entre tablas.

Contenido:

Mínimo 10 registros por tabla.
3️⃣ Ejecutar consultas
03_consultas.sql
Incluye:

Consultas con JOIN.
Consultas con agregación.
Subconsultas.
Reportes gerenciales.
4️⃣ Crear objetos programables
04_objetos.sql
Crea:

Vista
Procedimiento almacenado
Trigger
5️⃣ Configurar seguridad
05_seguridad.sql
Crea:

Login
Usuario de consulta
Permisos de solo lectura
6️⃣ Crear índices
06_indices.sql
Genera los índices utilizados para optimizar búsquedas y reportes.

🛡️ Consideraciones
Todos los scripts son idempotentes, lo que significa que pueden ejecutarse múltiples veces sin provocar errores por objetos ya existentes.
El modelo cumple con las reglas de normalización hasta 3FN.
Se aplicó el principio de Mínimo Privilegio para la gestión de usuarios.
Las restricciones garantizan la calidad e integridad de los datos.
👥 Autor
Proyecto Académico - Sistema de Gestión de Seguros Médicos SeguroVital

Base de Datos Relacional desarrollada en SQL Server.


=========================================================
              DIAGRAMA ENTIDAD - RELACIÓN
=========================================================

    +----------------+       +----------------+
    |   ASEGURADO    |       |     POLIZA     |
    +----------------+       +----------------+
    | PK IdAsegurado |       | PK IdPoliza    |
    +----------------+       +----------------+
            |                       |
            |                       |
            |      N : M            |
            +----------+------------+
                       |
                       |
          +--------------------------+
          |   ASEGURADO_POLIZA       |
          +--------------------------+
          | PK,FK IdAsegurado        |
          | PK,FK IdPoliza           |
          | TipoAsegurado            |
          +--------------------------+

                       |
                       |
                       v

    +----------------+       +----------------+
    |    MEDICO      |       | RECLAMACION    |
    +----------------+       +----------------+
    | PK IdMedico    |------<| PK IdReclamacion
    +----------------+       | FK IdAsegurado
                             | FK IdPoliza
                             | FK IdMedico
                             | Monto
                             | Estado
                             +----------------+

=========================================================
