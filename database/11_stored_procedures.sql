-- =====================================================
-- Proyecto: Retail Process Analytics
-- Descripción: Procedimientos almacenados para consultas parametrizadas
-- Motor: SQL Server
-- =====================================================

USE RetailProcessAnalytics;
GO

-- =====================================================
-- Procedimiento: usp_ConsultarPedidosPorFecha
-- Objetivo: consultar pedidos dentro de un rango de fechas
-- y consolidar el monto total asociado a cada pedido.
--
-- Parámetros:
-- @FechaInicio : fecha inicial del período
-- @FechaFin    : fecha final del período
-- =====================================================

CREATE OR ALTER PROCEDURE dbo.usp_ConsultarPedidosPorFecha
    @FechaInicio DATE,
    @FechaFin DATE
AS
BEGIN

    SELECT
        PedidoID,
        FechaPedido,
        Cliente,
        CentroDistribucion,
        Estado,
        Cumplimiento,
        SUM(Subtotal) AS TotalPedido
    FROM dbo.vw_ResumenPedidos
    WHERE FechaPedido BETWEEN @FechaInicio AND @FechaFin
    GROUP BY
        PedidoID,
        FechaPedido,
        Cliente,
        CentroDistribucion,
        Estado,
        Cumplimiento
    ORDER BY FechaPedido;

END;
GO


-- =====================================================
-- Ejemplo 1
-- Consultar pedidos entre el 11 y 14 de agosto de 2026
-- =====================================================

EXEC dbo.usp_ConsultarPedidosPorFecha
    @FechaInicio = '2026-08-11',
    @FechaFin = '2026-08-14';
GO


-- =====================================================
-- Ejemplo 2
-- Consultar pedidos entre el 15 y 16 de agosto de 2026
-- =====================================================

EXEC dbo.usp_ConsultarPedidosPorFecha
    @FechaInicio = '2026-08-15',
    @FechaFin = '2026-08-16';
GO
