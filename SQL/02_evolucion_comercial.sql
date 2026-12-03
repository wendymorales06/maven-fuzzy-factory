
-- ============================================================
-- PROYECTO: MAVEN FUZZY FACTORY
-- FASE 2: EVOLUCION DEL DESEMPENO COMERCIAL
-- FUENTE: proyecto2sql.Maven_Fuzz.order_items
-- ============================================================


-- 1. DISTRIBUCION HISTORICA DE REGISTROS POR ANIO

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
    SUM(total_registros) OVER(ORDER BY anio) AS registros_articulos_acumulados,
    ROUND(
        SAFE_DIVIDE(
            total_registros * 100,
            SUM(total_registros) OVER()
        ), 2
    ) AS pct_participacion
FROM historico_registros
ORDER BY anio;


-- 2. COMPARATIVO DE VENTAS MENSUALES: 2013 VS. 2014

SELECT
    EXTRACT(MONTH FROM created_at) AS numero_mes,
    FORMAT_DATE('%B', DATE(created_at)) AS meses,
    ROUND(SUM(IF(EXTRACT(YEAR FROM created_at) = 2013, price_usd, 0)), 2) AS ventas_2013,
    ROUND(SUM(IF(EXTRACT(YEAR FROM created_at) = 2014, price_usd, 0)), 2) AS ventas_2014,
    ROUND(
        SAFE_DIVIDE(
            SUM(IF(EXTRACT(YEAR FROM created_at) = 2014, price_usd, 0)) -
            SUM(IF(EXTRACT(YEAR FROM created_at) = 2013, price_usd, 0)),
            SUM(IF(EXTRACT(YEAR FROM created_at) = 2013, price_usd, 0))
        ) * 100, 2
    ) AS variacion_pct
FROM `proyecto2sql.Maven_Fuzz.order_items`
WHERE EXTRACT(YEAR FROM created_at) IN (2013, 2014)
GROUP BY numero_mes, meses
ORDER BY numero_mes;


-- 3. EVOLUCION MENSUAL DEL PRIMER ANIO DE OPERACIONES: 2012

WITH operaciones_2012 AS (
    SELECT
        EXTRACT(MONTH FROM created_at) AS mes,
        ROUND(SUM(price_usd), 2) AS ventas_2012
    FROM `proyecto2sql.Maven_Fuzz.order_items`
    WHERE EXTRACT(YEAR FROM created_at) = 2012
      AND EXTRACT(MONTH FROM created_at) BETWEEN 3 AND 12
    GROUP BY mes
)

SELECT
    mes,
    ventas_2012,
    LAG(ventas_2012) OVER(ORDER BY mes) AS venta_mes_anterior,
    ROUND(
        SAFE_DIVIDE(
            ventas_2012 - LAG(ventas_2012) OVER(ORDER BY mes),
            LAG(ventas_2012) OVER(ORDER BY mes)
        ) * 100, 2
    ) AS crecimiento_pct
FROM operaciones_2012
ORDER BY mes;


-- 4. EVOLUCION MENSUAL DE VENTAS: 2013

WITH cte_ventas_2013 AS (
    SELECT
        EXTRACT(MONTH FROM created_at) AS mes,
        ROUND(SUM(price_usd), 2) AS ventas_2013
    FROM `proyecto2sql.Maven_Fuzz.order_items`
    WHERE EXTRACT(YEAR FROM created_at) = 2013
    GROUP BY mes
)

SELECT
    mes,
    ventas_2013,
    LAG(ventas_2013) OVER(ORDER BY mes) AS venta_mes_anterior,
    ROUND(
        SAFE_DIVIDE(
            ventas_2013 - LAG(ventas_2013) OVER(ORDER BY mes),
            LAG(ventas_2013) OVER(ORDER BY mes)
        ) * 100, 2
    ) AS variacion_pct
FROM cte_ventas_2013
ORDER BY mes;


-- 5. EVOLUCION MENSUAL DE VENTAS: 2014

WITH cte_ventas_2014 AS (
    SELECT
        EXTRACT(MONTH FROM created_at) AS mes,
        ROUND(SUM(price_usd), 2) AS ventas_2014
    FROM `proyecto2sql.Maven_Fuzz.order_items`
    WHERE EXTRACT(YEAR FROM created_at) = 2014
    GROUP BY mes
)

SELECT
    mes,
    ventas_2014,
    LAG(ventas_2014) OVER(ORDER BY mes) AS ventas_mes_anterior,
    ROUND(
        SAFE_DIVIDE(
            ventas_2014 - LAG(ventas_2014) OVER(ORDER BY mes),
            LAG(ventas_2014) OVER(ORDER BY mes)
        ) * 100, 2
    ) AS variacion_pct
FROM cte_ventas_2014
ORDER BY mes;


-- 6. EVOLUCION MENSUAL DEL PRIMER TRIMESTRE: 2015

WITH ventas_trimestre_2015_1 AS (
    SELECT
        EXTRACT(MONTH FROM created_at) AS mes,
        ROUND(SUM(price_usd), 2) AS ventas_2015
    FROM `proyecto2sql.Maven_Fuzz.order_items`
    WHERE EXTRACT(QUARTER FROM created_at) = 1
      AND EXTRACT(YEAR FROM created_at) = 2015
    GROUP BY mes
)

SELECT
    mes,
    ventas_2015,
    LAG(ventas_2015) OVER(ORDER BY mes) AS ventas_mes_anterior,
    ROUND(
        SAFE_DIVIDE(
            ventas_2015 - LAG(ventas_2015) OVER(ORDER BY mes),
            LAG(ventas_2015) OVER(ORDER BY mes)
        ) * 100, 2
    ) AS variacion_pct
FROM ventas_trimestre_2015_1
ORDER BY mes;


-- 7. COMPARATIVO DEL MISMO PERIODO:
-- ENERO 1 - MARZO 19 DE 2014 VS. 2015

WITH comparativo_ventas_2014 AS (
    SELECT
        EXTRACT(MONTH FROM created_at) AS mes,
        ROUND(SUM(price_usd), 2) AS venta_2014
    FROM `proyecto2sql.Maven_Fuzz.order_items`
    WHERE DATE(created_at) > '2013-12-31'
      AND DATE(created_at) < '2014-03-20'
    GROUP BY mes
),

comparativo_ventas_2015 AS (
    SELECT
        EXTRACT(MONTH FROM created_at) AS mes,
        ROUND(SUM(price_usd), 2) AS venta_2015
    FROM `proyecto2sql.Maven_Fuzz.order_items`
    WHERE DATE(created_at) > '2014-12-31'
      AND DATE(created_at) < '2015-03-20'
    GROUP BY mes
)

SELECT
    c4.mes,
    c4.venta_2014,
    c5.venta_2015,
    ROUND(c5.venta_2015 - c4.venta_2014, 2) AS diferencia,
    ROUND(
        SAFE_DIVIDE(
            c5.venta_2015 - c4.venta_2014,
            SUM(c5.venta_2015 - c4.venta_2014) OVER()
        ) * 100, 2
    ) AS pct_participacion_diferencia
FROM comparativo_ventas_2014 AS c4
INNER JOIN comparativo_ventas_2015 AS c5
    ON c4.mes = c5.mes
ORDER BY c4.mes;


-- 8. COMPARATIVO DE TEMPORADA ALTA:
-- NOVIEMBRE Y DICIEMBRE DE 2013 VS. 2014

WITH ventas_historicas_2013 AS (
    SELECT
        EXTRACT(YEAR FROM created_at) AS anio,
        EXTRACT(MONTH FROM created_at) AS num_mes,
        FORMAT_DATE('%B', DATE(created_at)) AS mes,
        ROUND(SUM(price_usd), 2) AS venta_2013
    FROM `proyecto2sql.Maven_Fuzz.order_items`
    WHERE DATE(created_at) > '2013-10-31'
      AND DATE(created_at) < '2014-01-01'
    GROUP BY anio, num_mes, mes
),

ventas_historicas_2014 AS (
    SELECT
        EXTRACT(YEAR FROM created_at) AS anio,
        EXTRACT(MONTH FROM created_at) AS num_mes,
        FORMAT_DATE('%B', DATE(created_at)) AS mes,
        ROUND(SUM(price_usd), 2) AS venta_2014
    FROM `proyecto2sql.Maven_Fuzz.order_items`
    WHERE DATE(created_at) > '2014-10-31'
      AND DATE(created_at) < '2015-01-01'
    GROUP BY anio, num_mes, mes
)

SELECT
    v3.anio AS anio_2013,
    v3.mes,
    v3.venta_2013,
    v4.anio AS anio_2014,
    v4.venta_2014,
    ROUND(v4.venta_2014 - v3.venta_2013, 2) AS variacion_absoluta,
    ROUND(
        SAFE_DIVIDE(
            v4.venta_2014 - v3.venta_2013,
            v3.venta_2013
        ) * 100, 2
    ) AS variacion_pctual,
    ROUND(
        SAFE_DIVIDE(v4.venta_2014, SUM(v4.venta_2014) OVER()) * 100,
        2
    ) AS pct_participacion_2014,
    ROUND(
        SAFE_DIVIDE(v3.venta_2013, SUM(v3.venta_2013) OVER()) * 100,
        2
    ) AS pct_participacion_2013
FROM ventas_historicas_2013 AS v3
INNER JOIN ventas_historicas_2014 AS v4
    ON v3.num_mes = v4.num_mes
ORDER BY v3.num_mes;
