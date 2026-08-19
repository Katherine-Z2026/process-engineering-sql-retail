-- =====================================================
-- Proyecto: Retail Process Analytics
-- Descripción: Restricciones preventivas de calidad de datos
-- Motor: SQL Server
-- =====================================================

USE RetailProcessAnalytics;
GO

-- =====================================================
-- 1. Validar precio de productos
-- Regla: el precio debe ser mayor a cero
-- =====================================================

ALTER TABLE dbo.Productos
ADD CONSTRAINT CK_Productos_Precio
CHECK (Precio > 0);
GO


-- =====================================================
-- 2. Validar cantidad en detalle de pedido
-- Regla: la cantidad debe ser mayor a cero
-- =====================================================

ALTER TABLE dbo.DetallePedido
ADD CONSTRAINT CK_DetallePedido_Cantidad
CHECK (Cantidad > 0);
GO


-- =====================================================
-- 3. Validar estados permitidos del pedido
-- Regla: solo se permiten estados definidos por el proceso
-- =====================================================

ALTER TABLE dbo.Pedidos
ADD CONSTRAINT CK_Pedidos_Estado
CHECK (
    Estado IN ('Pendiente', 'Preparando', 'Despachado')
);
GO
