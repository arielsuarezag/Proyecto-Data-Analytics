
USE Ventas_Tech_DB;
GO

-- =====================================================
-- PRE-ENTREGA 5: CONSULTAS CON JOINS
-- PROYECTO: RETAILPRO
-- =====================================================


-- =====================================================
-- CONSULTA 1: VISTA BASE DEL PROYECTO (INNER JOIN)
-- Propósito: integrar ventas, clientes, productos y
-- categorías para disponer de una vista enriquecida
-- que pueda utilizarse como fuente de Power BI.
-- =====================================================

SELECT
    v.fecha_venta,
    c.id_cliente,
    c.nombre AS nombre_cliente,
    c.email,
    c.ciudad,
    p.id_producto,
    p.nombre_producto,
    cat.nombre_categoria,
    v.cantidad,
    v.precio_unitario,
    (v.cantidad * v.precio_unitario) AS total_venta
FROM ventas AS v
INNER JOIN clientes AS c
    ON v.id_cliente = c.id_cliente
INNER JOIN productos AS p
    ON v.id_producto = p.id_producto
INNER JOIN categorias AS cat
    ON p.id_categoria = cat.id_categoria
ORDER BY v.fecha_venta;

-- Hallazgo: Las 10 ventas quedaron enriquecidas con
-- datos de clientes, productos, ciudades y categorías.


-- =====================================================
-- CONSULTA 2: CLIENTES SIN VENTAS (LEFT JOIN)
-- Propósito: detectar clientes registrados que nunca
-- compraron para que el área de CRM pueda contactarlos.
-- =====================================================

SELECT
    c.nombre,
    c.email,
    c.fecha_registro
FROM clientes AS c
LEFT JOIN ventas AS v
    ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;

-- Hallazgo: No se encontraron clientes sin compras.
-- CRM puede observar que todos los clientes registrados
-- realizaron al menos una compra.


-- =====================================================
-- CONSULTA 3: PRODUCTOS SIN VENTAS (LEFT JOIN)
-- Propósito: identificar productos del catálogo que
-- todavía no registraron ventas para el área de producto.
-- =====================================================

SELECT
    p.nombre_producto,
    cat.nombre_categoria,
    p.precio
FROM productos AS p
INNER JOIN categorias AS cat
    ON p.id_categoria = cat.id_categoria
LEFT JOIN ventas AS v
    ON p.id_producto = v.id_producto
WHERE v.id_venta IS NULL;

-- Hallazgo: No se encontraron productos sin ventas.
-- Todos los artículos del catálogo registraron movimiento.


-- =====================================================
-- CONSULTA 4: CONSOLIDADO POR CANAL (UNION ALL)
-- Propósito: comparar la facturación de la primera y
-- segunda quincena de marzo de 2024.
-- El canal se genera como un valor de texto en cada SELECT.
-- =====================================================

SELECT
    canal,
    SUM(total) AS total_canal
FROM (
    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Primera quincena' AS canal
    FROM ventas
    WHERE fecha_venta >= '20240301'
      AND fecha_venta < '20240311'

    UNION ALL

    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Segunda quincena' AS canal
    FROM ventas
    WHERE fecha_venta >= '20240311'
      AND fecha_venta < '20240401'

) AS consolidado
GROUP BY canal
ORDER BY total_canal DESC;

-- Hallazgo: La primera quincena facturó $3.620,
-- superando a la segunda quincena, que facturó $2.824.

-- =====================================================
-- FIN DE LA PRE-ENTREGA 5
-- =====================================================
