-- =====================================================
-- Proyecto: Retail Process Analytics
-- Descripción: Análisis de KPIs operacionales y comerciales
-- Motor: SQL Server
-- =====================================================

USE RetailProcessAnalytics;
GO

-- =====================================================
-- 1. Cantidad total de pedidos
-- Objetivo: conocer el volumen total de pedidos registrados
-- =====================================================

SELECT
    COUNT(*) AS TotalPedidos
FROM dbo.Pedidos;


-- =====================================================
-- 2. Pedidos por estado
-- Objetivo: identificar la distribución de pedidos según estado
-- =====================================================

SELECT
    Estado,
    COUNT(*) AS CantidadPedidos
FROM dbo.Pedidos
GROUP BY Estado
ORDER BY CantidadPedidos DESC;


-- =====================================================
-- 3. Venta total
-- Objetivo: calcular el monto total asociado a los pedidos
-- =====================================================

SELECT
    SUM(Cantidad * PrecioUnitario) AS VentaTotal
FROM dbo.DetallePedido;


-- =====================================================
-- 4. Ticket promedio por pedido
-- Objetivo: calcular el valor promedio de los pedidos
-- =====================================================

SELECT
    AVG(TotalPedido) AS TicketPromedio
FROM (
    SELECT
        PedidoID,
        SUM(Cantidad * PrecioUnitario) AS TotalPedido
    FROM dbo.DetallePedido
    GROUP BY PedidoID
) AS Totales;


-- =====================================================
-- 5. Pedidos por Centro de Distribución
-- Objetivo: conocer la carga operativa asociada a cada CD
-- =====================================================

SELECT
    cd.NombreCentro AS CentroDistribucion,
    COUNT(p.PedidoID) AS CantidadPedidos
FROM dbo.Pedidos AS p
INNER JOIN dbo.CentrosDistribucion AS cd
    ON p.CentroID = cd.CentroID
GROUP BY cd.NombreCentro
ORDER BY CantidadPedidos DESC;


-- =====================================================
-- 6. Venta por Centro de Distribución
-- Objetivo: identificar el monto asociado a los pedidos
-- procesados por cada centro de distribución
-- =====================================================

SELECT
    cd.NombreCentro AS CentroDistribucion,
    SUM(dp.Cantidad * dp.PrecioUnitario) AS VentaTotal
FROM dbo.Pedidos AS p
INNER JOIN dbo.CentrosDistribucion AS cd
    ON p.CentroID = cd.CentroID
INNER JOIN dbo.DetallePedido AS dp
    ON p.PedidoID = dp.PedidoID
GROUP BY cd.NombreCentro
ORDER BY VentaTotal DESC;


-- =====================================================
-- 7. Venta por categoría
-- Objetivo: identificar las categorías con mayor monto de venta
-- =====================================================

SELECT
    pr.Categoria,
    SUM(dp.Cantidad * dp.PrecioUnitario) AS VentaTotal
FROM dbo.DetallePedido AS dp
INNER JOIN dbo.Productos AS pr
    ON dp.ProductoID = pr.ProductoID
GROUP BY pr.Categoria
ORDER BY VentaTotal DESC;


-- =====================================================
-- 8. Unidades vendidas por producto
-- Objetivo: identificar los productos con mayor volumen
-- de unidades vendidas
-- =====================================================

SELECT
    pr.NombreProducto AS Producto,
    SUM(dp.Cantidad) AS UnidadesVendidas
FROM dbo.DetallePedido AS dp
INNER JOIN dbo.Productos AS pr
    ON dp.ProductoID = pr.ProductoID
GROUP BY pr.NombreProducto
ORDER BY UnidadesVendidas DESC;


-- =====================================================
-- 9. Distribución porcentual de pedidos por estado
-- Objetivo: conocer la proporción de pedidos según estado
-- =====================================================

SELECT
    Estado,
    COUNT(*) AS CantidadPedidos,
    CAST(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM dbo.Pedidos)
        AS DECIMAL(5,2)
    ) AS Porcentaje
FROM dbo.Pedidos
GROUP BY Estado
ORDER BY CantidadPedidos DESC;


-- =====================================================
-- 10. Tasa de pedidos despachados
-- Objetivo: medir el porcentaje de pedidos finalizados
-- =====================================================

SELECT
    COUNT(*) AS TotalPedidos,
    SUM(CASE
            WHEN Estado = 'Despachado' THEN 1
            ELSE 0
        END) AS PedidosDespachados,
    CAST(
        SUM(CASE
                WHEN Estado = 'Despachado' THEN 1
                ELSE 0
            END) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS PorcentajeDespachado
FROM dbo.Pedidos;
