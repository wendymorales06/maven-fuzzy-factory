
-- ============================================================
-- PROYECTO: MAVEN FUZZY FACTORY
-- ETAPA 1: VALIDACION INICIAL DE DATOS
-- FUENTE: proyecto2sql.Maven_Fuzz
-- HERRAMIENTA: GOOGLE BIGQUERY
-- ============================================================


-- 1. VALIDACION DE LA TABLA ORDERS

SELECT
    COUNT(*) AS total_registros,
    COUNT(order_id) AS total,
    COUNT(DISTINCT order_id) AS total_unicas,
    COUNTIF(order_id IS NULL) AS nulos

FROM `proyecto2sql.Maven_Fuzz.orders`;


-- 2. VALIDACION DE LA TABLA ORDER_ITEMS

SELECT
    COUNT(*) AS total_registros,
    COUNT(order_item_id) AS total_articulos,
    COUNT(DISTINCT order_item_id) AS articulos_unicos,
    COUNT(order_id) AS total_ordenes,
    COUNT(DISTINCT order_id) AS ordenes_unicas,
    COUNTIF(order_id IS NULL) AS ordenes_nulas,
    COUNT(product_id) AS total_productos,
    COUNT(DISTINCT product_id) AS productos_unicos

FROM `proyecto2sql.Maven_Fuzz.order_items`;


-- 3. CLASIFICACION DE ORDENES POR REGISTROS DE ARTICULOS

WITH operacion AS (

    SELECT
        order_id AS numero_orden,
        COUNT(order_item_id) AS total_por_orden

    FROM `proyecto2sql.Maven_Fuzz.order_items`
    GROUP BY numero_orden

),

clasificacion AS (

    SELECT
        numero_orden,
        total_por_orden,

        CASE
            WHEN total_por_orden = 1 THEN '1 articulo'
            WHEN total_por_orden = 2 THEN '2 articulos'
            ELSE '3 o mas articulos'
        END AS categoria_orden

    FROM operacion
)

SELECT
    categoria_orden,
    COUNT(numero_orden) AS total_ordenes

FROM clasificacion
GROUP BY categoria_orden
ORDER BY categoria_orden;


-- 4. COBERTURA TEMPORAL DE ORDER_ITEMS

SELECT
    DATE(MIN(created_at)) AS fecha_minima,
    DATE(MAX(created_at)) AS fecha_maxima

FROM `proyecto2sql.Maven_Fuzz.order_items`;


-- 5. COBERTURA TEMPORAL DE ORDERS

SELECT
    DATE(MIN(created_at)) AS fecha_minima,
    DATE(MAX(created_at)) AS fecha_maxima

FROM `proyecto2sql.Maven_Fuzz.orders`;


-- 6. DISTRIBUCION ANUAL DE ORDENES

WITH fechas_registros AS (

    SELECT
        EXTRACT(YEAR FROM created_at) AS anio,
        COUNT(order_id) AS total_registros

    FROM `proyecto2sql.Maven_Fuzz.orders`
    GROUP BY anio

)

SELECT
    anio,
    total_registros,
    SUM(total_registros) OVER() AS total_registros_globales

FROM fechas_registros
ORDER BY anio;


-- 7. DISTRIBUCION HISTORICA DE REGISTROS DE ARTICULOS

WITH historico_registros AS (

    SELECT
        EXTRACT(YEAR FROM created_at) AS anio,
        COUNT(order_id) AS total_registros

    FROM `proyecto2sql.Maven_Fuzz.order_items`
    GROUP BY anio

)

SELECT
    anio,
    total_registros,

    SUM(total_registros) OVER(
        ORDER BY anio
    ) AS registros_articulos_acumulados,

    ROUND(
        SAFE_DIVIDE(
            total_registros * 100,
            SUM(total_registros) OVER()
        ), 2
    ) AS pct_participacion

FROM historico_registros
ORDER BY anio;
