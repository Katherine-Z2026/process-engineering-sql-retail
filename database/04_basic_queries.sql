-- =====================================================
-- Proyecto: Retail Process Analytics
-- Descripción: Consultas básicas para exploración de datos
-- Motor: SQL Server
-- =====================================================

USE RetailProcessAnalytics;
GO

-- =====================================================
-- 1. Selección de columnas
-- Objetivo: visualizar información básica de los clientes
-- =====================================================

SELECT
    ClienteID,
    Nombre,
    Region
FROM dbo.Clientes;


-- =====================================================
-- 2. Filtro con WHERE
-- Objetivo: identificar clientes de la Región Metropolitana
-- =====================================================

SELECT
    ClienteID,
    Nombre,
    Region
FROM dbo.Clientes
WHERE Region = 'Metropolitana';


-- =====================================================
-- 3. Ordenamiento con ORDER BY
-- Objetivo: visualizar productos desde mayor a menor precio
-- =====================================================

SELECT
    ProductoID,
    NombreProducto,
    Categoria,
    Precio
FROM dbo.Productos
ORDER BY Precio DESC;


-- =====================================================
-- 4. WHERE + ORDER BY
-- Objetivo: identificar productos con precio superior a $30.000
-- =====================================================

SELECT
    NombreProducto,
    Categoria,
    Precio
FROM dbo.Productos
WHERE Precio > 30000
ORDER BY Precio DESC;


-- =====================================================
-- 5. Valores únicos con DISTINCT
-- Objetivo: identificar las categorías de productos disponibles
-- =====================================================

SELECT DISTINCT
    Categoria
FROM dbo.Productos;


-- =====================================================
-- 6. TOP
-- Objetivo: identificar los tres productos de mayor precio
-- =====================================================

SELECT TOP 3
    NombreProducto,
    Precio
FROM dbo.Productos
ORDER BY Precio DESC;


-- =====================================================
-- 7. Filtro con IN
-- Objetivo: identificar pedidos que aún se encuentran en proceso
-- =====================================================

SELECT
    PedidoID,
    FechaPedido,
    Estado
FROM dbo.Pedidos
WHERE Estado IN ('Pendiente', 'Preparando');


-- =====================================================
-- 8. Rango de fechas con BETWEEN
-- Objetivo: consultar pedidos realizados dentro de un período
-- =====================================================

SELECT
    PedidoID,
    FechaPedido,
    Estado
FROM dbo.Pedidos
WHERE FechaPedido BETWEEN '2026-08-12' AND '2026-08-15'
ORDER BY FechaPedido;


-- =====================================================
-- 9. Búsqueda de texto con LIKE
-- Objetivo: identificar productos cuyo nombre contiene "Zapatilla"
-- =====================================================

SELECT
    ProductoID,
    NombreProducto,
    Precio
FROM dbo.Productos
WHERE NombreProducto LIKE '%Zapatilla%';
