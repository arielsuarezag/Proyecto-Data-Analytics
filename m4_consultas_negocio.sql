USE Ventas_Tech_DB;
GO

-- ==========================================
-- CONSULTA 1: RESUMEN EJECUTIVO MENSUAL
-- ==========================================

SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;

-- ==========================================
-- CONSULTA 2: RANKING DE PRODUCTOS
-- ==========================================

SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

-- ==========================================
-- CONSULTA 3: CLIENTES RECURRENTES
-- ==========================================

SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;

-- ==========================================
-- CONSULTA 4: PRODUCTOS POR ENCIMA O POR DEBAJO
-- DEL PROMEDIO DE FACTURACION
-- ==========================================

WITH FacturacionProductos AS
(
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)

SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado >
             (SELECT AVG(total_facturado)
              FROM FacturacionProductos)
        THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM FacturacionProductos
ORDER BY total_facturado DESC;

-- ==========================================
-- HALLAZGOS DEL ANALISIS
-- ==========================================

-- HALLAZGO 1:
-- El producto 1 (Laptop Pro 15) genero la mayor
-- facturacion, con un total de $3.600.

-- HALLAZGO 2:
-- Los cinco clientes realizaron dos pedidos cada uno,
-- por lo tanto todos pueden considerarse clientes recurrentes.

-- HALLAZGO 3:
-- La facturacion total de marzo fue de $6.444,
-- con 10 pedidos y un ticket promedio de $644,40.
