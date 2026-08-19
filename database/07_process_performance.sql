-- =====================================================
-- Proyecto: Retail Process Analytics
-- Descripción: Análisis de cumplimiento operacional y tiempos de proceso
-- Motor: SQL Server
-- =====================================================

USE RetailProcessAnalytics;
GO

-- =====================================================
-- 1. Agregar fechas de compromiso y despacho
-- Objetivo: incorporar variables para medir cumplimiento operacional
-- =====================================================

ALTER TABLE dbo.Pedidos
ADD
    FechaCompromiso DATE NULL,
    FechaDespacho DATE NULL;
GO


-- =====================================================
-- 2. Cargar fechas de compromiso y despacho
-- Objetivo: simular comportamiento operacional de los pedidos
-- =====================================================

UPDATE dbo.Pedidos
SET FechaCompromiso = '2026-08-13',
    FechaDespacho = '2026-08-13'
WHERE PedidoID = 1;

UPDATE dbo.Pedidos
SET FechaCompromiso = '2026-08-14',
    FechaDespacho = NULL
WHERE PedidoID = 2;

UPDATE dbo.Pedidos
SET FechaCompromiso = '2026-08-15',
    FechaDespacho = '2026-08-16'
WHERE PedidoID = 3;

UPDATE dbo.Pedidos
SET FechaCompromiso = '2026-08-16',
    FechaDespacho = NULL
WHERE PedidoID = 4;

UPDATE dbo.Pedidos
SET FechaCompromiso = '2026-08-17',
    FechaDespacho = '2026-08-17'
WHERE PedidoID = 5;

UPDATE dbo.Pedidos
SET FechaCompromiso = '2026-08-18',
    FechaDespacho = NULL
WHERE PedidoID = 6;
GO


-- =====================================================
-- 3. Días de procesamiento
-- Objetivo: medir el tiempo transcurrido entre pedido y despacho
-- =====================================================

SELECT
    PedidoID,
    FechaPedido,
    FechaDespacho,
    DATEDIFF(DAY, FechaPedido, FechaDespacho) AS DiasProcesamiento
FROM dbo.Pedidos
WHERE FechaDespacho IS NOT NULL;


-- =====================================================
-- 4. Clasificación de cumplimiento
-- Objetivo: clasificar cada pedido según fecha de compromiso
-- =====================================================

SELECT
    PedidoID,
    FechaCompromiso,
    FechaDespacho,
    CASE
        WHEN FechaDespacho IS NULL THEN 'Sin despacho'
        WHEN FechaDespacho <= FechaCompromiso THEN 'A tiempo'
        ELSE 'Atrasado'
    END AS Cumplimiento
FROM dbo.Pedidos
ORDER BY PedidoID;


-- =====================================================
-- 5. KPI OTP
-- Objetivo: medir el porcentaje de pedidos despachados a tiempo
-- =====================================================

SELECT
    COUNT(*) AS PedidosDespachados,

    SUM(
        CASE
            WHEN FechaDespacho <= FechaCompromiso THEN 1
            ELSE 0
        END
    ) AS PedidosATiempo,

    CAST(
        SUM(
            CASE
                WHEN FechaDespacho <= FechaCompromiso THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS CumplimientoOTP

FROM dbo.Pedidos
WHERE FechaDespacho IS NOT NULL;
