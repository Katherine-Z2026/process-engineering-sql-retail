-- =====================================================
-- Proyecto: Retail Process Analytics
-- Descripción: Controles de calidad e integridad de datos
-- Motor: SQL Server
-- =====================================================

USE RetailProcessAnalytics;
GO

-- =====================================================
-- 1. Clientes sin email
-- Regla: identificar clientes sin información de contacto
-- =====================================================

SELECT
    ClienteID,
    Nombre,
    Email
FROM dbo.Clientes
WHERE Email IS NULL
   OR Email = '';


-- =====================================================
-- 2. Productos con precio inválido
-- Regla: el precio debe ser mayor a cero
-- =====================================================

SELECT
    ProductoID,
    NombreProducto,
    Precio,
    Activo
FROM dbo.Productos
WHERE Precio <= 0;


-- =====================================================
-- 3. Cantidades inválidas
-- Regla: la cantidad de productos debe ser mayor a cero
-- =====================================================

SELECT
    DetalleID,
    PedidoID,
    ProductoID,
    Cantidad
FROM dbo.DetallePedido
WHERE Cantidad <= 0;


-- =====================================================
-- 4. Estados de pedido no permitidos
-- Regla: solo se permiten los estados definidos
-- =====================================================

SELECT
    PedidoID,
    Estado
FROM dbo.Pedidos
WHERE Estado NOT IN (
    'Pendiente',
    'Preparando',
    'Despachado'
);


-- =====================================================
-- 5. Pedidos despachados sin fecha de despacho
-- Regla: todo pedido despachado debe registrar su fecha
-- =====================================================

SELECT
    PedidoID,
    Estado,
    FechaDespacho
FROM dbo.Pedidos
WHERE Estado = 'Despachado'
  AND FechaDespacho IS NULL;


-- =====================================================
-- 6. Pedidos no despachados con fecha de despacho
-- Regla: un pedido no despachado no debe registrar fecha
-- =====================================================

SELECT
    PedidoID,
    Estado,
    FechaDespacho
FROM dbo.Pedidos
WHERE Estado <> 'Despachado'
  AND FechaDespacho IS NOT NULL;


-- =====================================================
-- 7. Pedidos sin fecha de compromiso
-- Regla: todo pedido debe tener fecha de compromiso
-- =====================================================

SELECT
    PedidoID,
    FechaPedido,
    FechaCompromiso
FROM dbo.Pedidos
WHERE FechaCompromiso IS NULL;


-- =====================================================
-- 8. Inconsistencia entre fechas
-- Regla: la fecha de compromiso no puede ser anterior
-- a la fecha de creación del pedido
-- =====================================================

SELECT
    PedidoID,
    FechaPedido,
    FechaCompromiso
FROM dbo.Pedidos
WHERE FechaCompromiso < FechaPedido;


-- =====================================================
-- 9. Resumen de controles de calidad
-- Objetivo: consolidar incidencias detectadas
-- =====================================================

SELECT
    'Clientes sin email' AS Control,
    COUNT(*) AS RegistrosConError
FROM dbo.Clientes
WHERE Email IS NULL OR Email = ''

UNION ALL

SELECT
    'Productos con precio invalido',
    COUNT(*)
FROM dbo.Productos
WHERE Precio <= 0

UNION ALL

SELECT
    'Cantidades invalidas',
    COUNT(*)
FROM dbo.DetallePedido
WHERE Cantidad <= 0

UNION ALL

SELECT
    'Despachados sin fecha de despacho',
    COUNT(*)
FROM dbo.Pedidos
WHERE Estado = 'Despachado'
  AND FechaDespacho IS NULL

UNION ALL

SELECT
    'Pedidos sin fecha compromiso',
    COUNT(*)
FROM dbo.Pedidos
WHERE FechaCompromiso IS NULL;
