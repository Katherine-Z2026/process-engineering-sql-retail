-- =====================================================
-- Proyecto: Retail Process Analytics
-- Descripción: Creación de las tablas principales
-- Motor: SQL Server
-- =====================================================

USE RetailProcessAnalytics;
GO
CREATE TABLE dbo.Clientes (
    ClienteID INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Email VARCHAR(150),
    Region VARCHAR(50),
    FechaRegistro DATE NOT NULL
);
GO

CREATE TABLE dbo.Productos (
    ProductoID INT IDENTITY(1,1) PRIMARY KEY,
    NombreProducto VARCHAR(100) NOT NULL,
    Categoria VARCHAR(50) NOT NULL,
    Precio DECIMAL(10,2) NOT NULL,
    Activo BIT NOT NULL
);
GO

CREATE TABLE dbo.CentrosDistribucion (
    CentroID INT IDENTITY(1,1) PRIMARY KEY,
    NombreCentro VARCHAR(100) NOT NULL,
    Region VARCHAR(50) NOT NULL,
    CapacidadDiaria INT NOT NULL,
    Activo BIT NOT NULL
);
GO

CREATE TABLE dbo.Pedidos (
    PedidoID INT IDENTITY(1,1) PRIMARY KEY,
    ClienteID INT NOT NULL,
    CentroID INT NOT NULL,
    FechaPedido DATE NOT NULL,
    Estado VARCHAR(30) NOT NULL,

    CONSTRAINT FK_Pedidos_Clientes
        FOREIGN KEY (ClienteID)
        REFERENCES dbo.Clientes(ClienteID),

    CONSTRAINT FK_Pedidos_Centros
        FOREIGN KEY (CentroID)
        REFERENCES dbo.CentrosDistribucion(CentroID)
);
GO

CREATE TABLE dbo.DetallePedido (
    DetalleID INT IDENTITY(1,1) PRIMARY KEY,
    PedidoID INT NOT NULL,
    ProductoID INT NOT NULL,
    Cantidad INT NOT NULL,
    PrecioUnitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT FK_DetallePedido_Pedidos
        FOREIGN KEY (PedidoID)
        REFERENCES dbo.Pedidos(PedidoID),

    CONSTRAINT FK_DetallePedido_Productos
        FOREIGN KEY (ProductoID)
        REFERENCES dbo.Productos(ProductoID)
);
GO
