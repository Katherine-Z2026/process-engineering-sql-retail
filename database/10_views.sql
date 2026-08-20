-- =====================================================
-- Proyecto: Retail Process Analytics
-- Descripción: Vistas para consulta consolidada de información
-- Motor: SQL Server
-- =====================================================

USE RetailProcessAnalytics;
GO

-- =====================================================
-- Vista: vw_ResumenPedidos
-- Objetivo: consolidar información de pedidos, clientes,
-- centros de distribución, productos y cumplimiento
-- operacional en una consulta reutilizable.
-- =====================================================

CREATE OR ALTER VIEW dbo.vw_ResumenPedidos
AS
SELECT
    p.PedidoID,
    p.FechaPedido,
    p.FechaCompromiso,
    p.FechaDespacho,
    c.Nombre AS Cliente,
    cd.NombreCentro AS CentroDistribucion,
    pr.NombreProducto AS Producto,
    pr.Categoria,
    dp.Cantidad,
    dp.PrecioUnitario,
    dp.Cantidad * dp.PrecioUnitario AS Subtotal,
    p.Estado,
    CASE
        WHEN p.FechaDespacho IS NULL THEN 'Sin despacho'
        WHEN p.FechaDespacho <= p.FechaCompromiso THEN 'A tiempo'
        ELSE 'Atrasado'
    END AS Cumplimiento
FROM dbo.Pedidos AS p
INNER JOIN dbo.Clientes AS c
    ON p.ClienteID = c.ClienteID
INNER JOIN dbo.CentrosDistribucion AS cd
    ON p.CentroID = cd.CentroID
INNER JOIN dbo.DetallePedido AS dp
    ON p.PedidoID = dp.PedidoID
INNER JOIN dbo.Productos AS pr
    ON dp.ProductoID = pr.ProductoID;
GO


-- =====================================================
-- Ejemplos de uso
-- =====================================================

-- Consultar todos los registros
SELECT *
FROM dbo.vw_ResumenPedidos;

-- Consultar pedidos atrasados
SELECT *
FROM dbo.vw_ResumenPedidos
WHERE Cumplimiento = 'Atrasado';

-- Consultar información asociada al CD Santiago
SELECT *
FROM dbo.vw_ResumenPedidos
WHERE CentroDistribucion = 'CD Santiago';
