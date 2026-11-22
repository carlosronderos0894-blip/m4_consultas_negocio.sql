-- ══════════════════════════════════════════════════════════════
-- RetailPro — M4: Consultas SQL de Negocio
-- Base de datos: Ventas_Tech_DB | Tabla: ventas
-- Autor: [Tu nombre]
-- Fecha: 2026-11-22
-- ══════════════════════════════════════════════════════════════

USE Ventas_Tech_DB;
GO

-- ── CONSULTA 1: Resumen ejecutivo mensual ─────────────────────
-- Total facturado, cantidad de pedidos y ticket promedio por mes
SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;

-- ── CONSULTA 2: Ranking de productos (Top 5) ───────────────────
-- Top 5 productos por total facturado, unidades vendidas y total generado
SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

-- ── CONSULTA 3: Clientes recurrentes ──────────────────────────
-- Clientes con más de 1 pedido, cantidad de pedidos y total gastado
SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;

-- ── CONSULTA 4: Productos por encima/por debajo del promedio ──
-- Compara el total facturado de cada producto contra el promedio de facturación por producto
WITH FacturacionPorProducto AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)
SELECT
    f.id_producto,
    f.total_facturado,
    CASE
        WHEN f.total_facturado >= (SELECT AVG(total_facturado) FROM FacturacionPorProducto)
            THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparativa_promedio
FROM FacturacionPorProducto AS f
ORDER BY f.total_facturado DESC;

-- ══════════════════════════════════════════════════════════════
-- HALLAZGOS DE NEGOCIO (completar/ajustar según tus resultados)
-- ══════════════════════════════════════════════════════════════
-- 1. [Ej.: Las ventas registradas en la base corresponden al mes 3 (marzo de 2024), concentrando el total de pedidos analizados en ese período.]
-- 2. [Ej.: Los productos del Top 5 concentran la mayor parte de la facturación total, liderados por el id_producto con mayor ingreso acumulado.]
-- 3. [Ej.: Existe un grupo de clientes recurrentes (más de 1 pedido) que aporta un volumen relevante de compras repetidas y mayor gasto acumulado.]

-- ══════════════════════════════════════════════════════════════
-- HALLAZGOS DE NEGOCIO
-- ══════════════════════════════════════════════════════════════
-- 1. Resumen mensual: Toda la actividad registrada corresponde al mes 3 (marzo), con un total facturado de 6444.00 en 10 pedidos y un ticket promedio de 644.40.
-- 2. Liderazgo de producto y volumen: El producto id_producto = 1 lidera la facturación con 3600.00 (3 unidades), mientras que id_producto = 2 es el de mayor rotación en unidades (13) con 364.00 facturados.
-- 3. Recurrencia de clientes: Se identifican 5 clientes recurrentes (con 2 pedidos cada uno), destacando id_cliente = 1 (2640.00) e id_cliente = 5 (2100.00) como los de mayor gasto acumulado.