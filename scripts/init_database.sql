/******************************************************************************
PROYECTO    : Data Warehouse
AUTOR       : Leslie
DESCRIPCIÓN : Creación de la base de datos y esquemas del Data Warehouse

WARNING:
- Este script debe ejecutarse únicamente en entornos autorizados.
- Verifique que la base de datos 'DataWarehouse' no corresponda a un
  entorno productivo existente antes de continuar.
- El script NO elimina ni modifica bases de datos existentes; únicamente
  crea objetos cuando estos no existen.
- Se requieren privilegios de creación de bases de datos y esquemas.
- Ejecute con precaución si dispone de permisos de administrador (sysadmin).

******************************************************************************/

USE master;
GO

-- Crear base de datos si no existe
IF NOT EXISTS (
    SELECT 1
    FROM sys.databases
    WHERE name = 'DataWarehouse'
)
BEGIN
    CREATE DATABASE DataWarehouse;

    PRINT 'Base de datos DataWarehouse creada correctamente.';
END
ELSE
BEGIN
    PRINT 'ADVERTENCIA: La base de datos DataWarehouse ya existe.';
    PRINT 'Revise el entorno antes de continuar.';
END
GO

USE DataWarehouse;
GO

-- Crear esquema bronze si no existe
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'bronze')
BEGIN
    EXEC('CREATE SCHEMA bronze');
END
GO

-- Crear esquema silver si no existe
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'silver')
BEGIN
    EXEC('CREATE SCHEMA silver');
END
GO

-- Crear esquema gold si no existe
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'gold')
BEGIN
    EXEC('CREATE SCHEMA gold');
END
GO

PRINT 'Inicialización del Data Warehouse completada.';
GO
