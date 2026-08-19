-- =====================================================
-- Proyecto: Retail Process Analytics
-- Descripción: Consultas con JOIN para análisis relacional
-- Motor: SQL Server
-- =====================================================

USE RetailProcessAnalytics;
GO

-- =====================================================
-- 1. Pedidos y clientes
-- Objetivo: identificar el cliente asociado a cada pedido
-- =====================================================

SELECT
    p.PedidoID,
    p.FechaPedido,
    c.Nombre AS Cliente,
    p.Estado
FROM dbo.Pedidos AS p
INNER JOIN dbo.Clientes AS c
    ON p.ClienteID = c.ClienteID;


-- =====================================================
-- 2. Pedidos, clientes y centros de distribución
-- Objetivo: visualizar quién realizó el pedido y qué
-- centro de distribución es responsable de procesarlo
-- =====================================================

SELECT
    p.PedidoID,
    p.FechaPedido,
    c.Nombre AS Cliente,
    cd.NombreCentro AS CentroDistribucion,
    p.Estado
FROM dbo.Pedidos AS p
INNER JOIN dbo.Clientes AS c
    ON p.ClienteID = c.ClienteID
INNER JOIN dbo.CentrosDistribucion AS cd
    ON p.CentroID = cd.CentroID
ORDER BY p.FechaPedido;


-- =====================================================
-- 3. Detalle completo de pedidos
-- Objetivo: integrar información de clientes, pedidos,
-- centros de distribución y productos
-- =====================================================

SELECT
    p.PedidoID,
    p.FechaPedido,
    c.Nombre AS Cliente,
    cd.NombreCentro AS CentroDistribucion,
    pr.NombreProducto AS Producto,
    dp.Cantidad,
    dp.PrecioUnitario,
    p.Estado
FROM dbo.Pedidos AS p
INNER JOIN dbo.Clientes AS c
    ON p.ClienteID = c.ClienteID
INNER JOIN dbo.CentrosDistribucion AS cd
    ON p.CentroID = cd.CentroID
INNER JOIN dbo.DetallePedido AS dp
    ON p.PedidoID = dp.PedidoID
INNER JOIN dbo.Productos AS pr
    ON dp.ProductoID = pr.ProductoID
ORDER BY p.PedidoID;


-- =====================================================
-- 4. Detalle de pedidos con cálculo de subtotal
-- Objetivo: calcular el monto correspondiente a cada
-- línea de producto dentro de un pedido
-- =====================================================

SELECT
    p.PedidoID,
    p.FechaPedido,
    c.Nombre AS Cliente,
    cd.NombreCentro AS CentroDistribucion,
    pr.NombreProducto AS Producto,
    dp.Cantidad,
    dp.PrecioUnitario,
    dp.Cantidad * dp.PrecioUnitario AS Subtotal,
    p.Estado
FROM dbo.Pedidos AS p
INNER JOIN dbo.Clientes AS c
    ON p.ClienteID = c.ClienteID
INNER JOIN dbo.CentrosDistribucion AS cd
    ON p.CentroID = cd.CentroID
INNER JOIN dbo.DetallePedido AS dp
    ON p.PedidoID = dp.PedidoID
INNER JOIN dbo.Productos AS pr
    ON dp.ProductoID = pr.ProductoID
ORDER BY p.PedidoID;
