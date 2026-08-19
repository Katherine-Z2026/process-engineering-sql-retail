-- =====================================================
-- Proyecto: Retail Process Analytics
-- Descripción: Carga de datos ficticios para pruebas
-- Motor: SQL Server
-- =====================================================

USE RetailProcessAnalytics;
GO

-- =====================================================
-- Clientes
-- =====================================================

INSERT INTO dbo.Clientes (Nombre, Email, Region, FechaRegistro)
VALUES
('Camila Soto', 'camila.soto@email.cl', 'Metropolitana', '2026-07-15'),
('Diego Morales', 'diego.morales@email.cl', 'Valparaiso', '2026-07-20'),
('Fernanda Rojas', 'fernanda.rojas@email.cl', 'Biobio', '2026-08-01'),
('Matias Perez', 'matias.perez@email.cl', 'Metropolitana', '2026-08-05'),
('Daniela Silva', 'daniela.silva@email.cl', 'Los Lagos', '2026-08-10');
GO

-- =====================================================
-- Productos
-- =====================================================

INSERT INTO dbo.Productos (NombreProducto, Categoria, Precio, Activo)
VALUES
('Zapatilla Running', 'Calzado', 39990.00, 1),
('Polera Deportiva', 'Vestuario', 19990.00, 1),
('Pantalon Deportivo', 'Vestuario', 29990.00, 1),
('Mochila Urbana', 'Accesorios', 24990.00, 1),
('Calcetines Deportivos', 'Accesorios', 7990.00, 1),
('Zapatilla Trekking', 'Calzado', 59990.00, 1),
('Chaqueta Impermeable', 'Vestuario', 69990.00, 1),
('Botella Termica', 'Accesorios', 14990.00, 1);
GO

-- =====================================================
-- Centros de Distribución
-- =====================================================

INSERT INTO dbo.CentrosDistribucion
    (NombreCentro, Region, CapacidadDiaria, Activo)
VALUES
('CD Santiago', 'Metropolitana', 500, 1),
('CD Valparaiso', 'Valparaiso', 250, 1),
('CD Puerto Montt', 'Los Lagos', 150, 1);
GO

-- =====================================================
-- Pedidos
-- =====================================================

INSERT INTO dbo.Pedidos
    (ClienteID, CentroID, FechaPedido, Estado)
VALUES
(1, 1, '2026-08-11', 'Despachado'),
(2, 2, '2026-08-12', 'Preparando'),
(3, 1, '2026-08-13', 'Despachado'),
(4, 1, '2026-08-14', 'Pendiente'),
(5, 3, '2026-08-15', 'Despachado'),
(1, 1, '2026-08-16', 'Preparando');
GO

-- =====================================================
-- Detalle de Pedidos
-- =====================================================

INSERT INTO dbo.DetallePedido
    (PedidoID, ProductoID, Cantidad, PrecioUnitario)
VALUES
(1, 1, 1, 39990.00),
(1, 5, 2, 7990.00),
(2, 4, 1, 24990.00),
(3, 2, 2, 19990.00),
(3, 3, 1, 29990.00),
(4, 6, 1, 59990.00),
(5, 7, 1, 69990.00),
(5, 8, 1, 14990.00),
(6, 1, 1, 39990.00),
(6, 2, 1, 19990.00);
GO
