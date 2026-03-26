-- ============================================
-- PROYECTO: ANÁLISIS DE VENTAS
-- Autor: Yefferson
-- Base de datos: PostgreSQL
-- ============================================

-- ============================================
-- 1. KPIs GENERALES
-- ============================================

-- Ventas Totales
SELECT SUM(sales) AS ventas_totales
FROM ventas;

-- Total de clientes únicos
SELECT COUNT(DISTINCT customer_id) AS total_clientes
FROM ventas;

-- Total de pedidos
SELECT COUNT(DISTINCT order_id) AS total_pedidos
FROM ventas;

-- Ticket promedio
SELECT AVG(sales) AS ticket_promedio
FROM ventas;

-- ============================================
-- 2. ANÁLISIS TEMPORAL
-- ============================================

-- Ventas por año
SELECT year, SUM(sales) AS ventas_totales
FROM ventas
GROUP BY year
ORDER BY year;

-- Ventas por año y mes
SELECT year, month, SUM(sales) AS ventas_totales
FROM ventas
GROUP BY year, month
ORDER BY year, month;

-- ============================================
-- 3. ANÁLISIS GEOGRÁFICO
-- ============================================

-- Ventas por región
SELECT region, SUM(sales) AS ventas_totales
FROM ventas
GROUP BY region
ORDER BY ventas_totales DESC;

-- Top 5 estados con más ventas
SELECT state, SUM(sales) AS ventas_totales
FROM ventas
GROUP BY state
ORDER BY ventas_totales DESC
LIMIT 5;

-- Top 10 ciudades con más ventas
SELECT city, SUM(sales) AS ventas_totales
FROM ventas
GROUP BY city
ORDER BY ventas_totales DESC
LIMIT 10;

-- ============================================
-- 4. ANÁLISIS DE PRODUCTOS
-- ============================================

-- Ventas por categoría
SELECT category, SUM(sales) AS ventas_totales
FROM ventas
GROUP BY category
ORDER BY ventas_totales DESC;

-- Promedio de ventas por categoría
SELECT category, AVG(sales) AS promedio_ventas
FROM ventas
GROUP BY category
ORDER BY promedio_ventas DESC;

-- Top 10 productos más vendidos
SELECT product_name, SUM(sales) AS ventas_totales
FROM ventas
GROUP BY product_name
ORDER BY ventas_totales DESC
LIMIT 10;

-- ============================================
-- 5. ANÁLISIS DE CLIENTES
-- ============================================

-- Top 5 clientes con más compras
SELECT customer_name, SUM(sales) AS ventas_totales
FROM ventas
GROUP BY customer_name
ORDER BY ventas_totales DESC
LIMIT 5;

-- Pedidos por segmento
SELECT segment, COUNT(DISTINCT order_id) AS cantidad_pedidos
FROM ventas
GROUP BY segment
ORDER BY cantidad_pedidos DESC;

-- ============================================
-- 6. ANÁLISIS AVANZADO (WINDOW FUNCTIONS)
-- ============================================

-- Ranking de productos por categoría (Top 3)
SELECT *
FROM (
SELECT
category,
product_name,
SUM(sales) AS ventas_totales,
ROW_NUMBER() OVER(PARTITION BY category ORDER BY SUM(sales) DESC) AS ranking
FROM ventas
GROUP BY category, product_name
) AS ranking_productos
WHERE ranking <= 3;

-- Ranking de ciudades por región (Top 3)
SELECT *
FROM (
SELECT
region,
city,
SUM(sales) AS ventas_totales,
ROW_NUMBER() OVER(PARTITION BY region ORDER BY SUM(sales) DESC) AS ranking
FROM ventas
GROUP BY region, city
) AS ranking_ciudades
WHERE ranking <= 3;
