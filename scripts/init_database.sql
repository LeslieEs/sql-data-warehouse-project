/******************************************************************************
Autor      : Leslie
Proyecto   : Data Warehouse
Descripción: Creación de la base de datos y esquemas del Data Warehouse
Fecha      : ##/##/2026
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
    PRINT 'La base de datos DataWarehouse ya existe.';
END
GO

USE DataWarehouse;
GO

-- Crear esquema Bronze si no existe
IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = 'bronze'
)
BEGIN
    EXEC('CREATE SCHEMA bronze');
    PRINT 'Esquema bronze creado.';
END
GO

-- Crear esquema Silver si no existe
IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = 'silver'
)
BEGIN
    EXEC('CREATE SCHEMA silver');
    PRINT 'Esquema silver creado.';
END
GO

-- Crear esquema Gold si no existe
IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = 'gold'
)
BEGIN
    EXEC('CREATE SCHEMA gold');
    PRINT 'Esquema gold creado.';
END
GO

PRINT 'Inicialización del Data Warehouse completada.';
GO
