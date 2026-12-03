# Etapa 2. Análisis de la evolución del desempeño comercial

## 1. Objetivo

Analizar la evolución de las ventas registradas de Maven Fuzzy Factory durante el período comprendido entre el 19 de marzo de 2012 y el 19 de marzo de 2015, con el propósito de identificar tendencias, variaciones mensuales y crecimiento interanual.

El análisis busca proporcionar información que permita comprender el comportamiento comercial del negocio y apoyar la toma de decisiones.

## 2. Fuente de datos

Se utilizó la tabla `order_items` del conjunto de datos `proyecto2sql.Maven_Fuzz`, disponible en Google BigQuery.

La métrica principal utilizada fue `price_usd`, correspondiente al valor registrado de los artículos.

**Consideración:** los resultados representan ventas registradas en esta tabla. No se han realizado ajustes por posibles descuentos, devoluciones u otros conceptos no evaluados en esta etapa.

## 3. Evolución mensual de ventas durante 2012

Se analizó el comportamiento mensual de las ventas desde el inicio de operaciones, el 19 de marzo de 2012.

| Mes | Ventas registradas | Variación mensual |
|---|---:|---:|
| Marzo | $2,999.40 | — |
| Abril | $4,949.01 | 65.00% |
| Mayo | $5,398.92 | 9.09% |
| Junio | $6,998.60 | 29.63% |
| Julio | $8,448.31 | 20.71% |
| Agosto | $11,397.72 | 34.91% |
| Septiembre | $14,347.13 | 25.88% |
| Octubre | $18,546.29 | 29.27% |
| Noviembre | $30,893.82 | 66.58% |
| Diciembre | $25,294.94 | -18.12% |

**Hallazgos:**

- Las ventas mostraron una tendencia creciente desde marzo hasta noviembre.
- Noviembre registró el mayor incremento mensual, con 66.58%.
- En diciembre se observó una disminución del 18.12% respecto a noviembre.

Marzo corresponde al primer mes de operaciones y contiene únicamente información desde el día 19.

## 4. Evolución mensual de ventas durante 2013

| Mes | Ventas registradas | Variación mensual |
|---|---:|---:|
| Enero | $19,966.10 | — |
| Febrero | $26,515.02 | 32.80% |
| Marzo | $19,896.15 | -24.96% |
| Abril | $28,584.47 | 43.67% |
| Mayo | $29,364.29 | 2.73% |
| Junio | $30,544.07 | 4.02% |
| Julio | $31,143.96 | 1.96% |
| Agosto | $31,373.92 | 0.74% |
| Septiembre | $32,723.65 | 4.30% |
| Octubre | $38,242.62 | 16.87% |
| Noviembre | $46,631.02 | 21.93% |
| Diciembre | $58,262.60 | 24.94% |

**Hallazgos:**

- Febrero presentó un crecimiento respecto a enero.
- Marzo registró una contracción del 24.96%.
- A partir de abril se observó una recuperación.
- Durante mayo y septiembre el crecimiento mensual fue moderado.
- En el último trimestre se observó una aceleración de las ventas, alcanzando el mayor valor mensual en diciembre.

## 5. Evolución mensual de ventas durante 2014

| Mes | Ventas registradas | Variación mensual |
|---|---:|---:|
| Enero | $56,568.89 | — |
| Febrero | $66,012.52 | 16.69% |
| Marzo | $68,189.73 | 3.30% |
| Abril | $78,725.43 | 15.45% |
| Mayo | $88,935.27 | 12.97% |
| Junio | $80,051.25 | -9.99% |
| Julio | $83,288.55 | 4.04% |
| Agosto | $84,716.08 | 1.71% |
| Septiembre | $92,232.49 | 8.87% |
| Octubre | $103,905.98 | 12.66% |
| Noviembre | $128,162.98 | 23.35% |
| Diciembre | $144,823.02 | 13.00% |

**Hallazgos:**

- Diez de las once variaciones mensuales fueron positivas.
- Junio presentó una disminución del 9.99% respecto a mayo.
- En julio se observó una recuperación.
- Durante el último trimestre las ventas superaron los $100,000 mensuales.
- Diciembre alcanzó el mayor valor mensual del año, con $144,823.02.

## 6. Comparación interanual: 2013 vs. 2014

Se compararon las ventas de cada mes de 2013 frente al mismo mes de 2014.

Los resultados mostraron variaciones positivas en los doce meses analizados.

| Mes | Ventas 2013 | Ventas 2014 | Variación interanual |
|---|---:|---:|---:|
| Enero | $19,966.10 | $56,568.89 | 183.32% |
| Febrero | $26,515.02 | $66,012.52 | 148.96% |
| Marzo | $19,896.15 | $68,189.73 | 242.73% |
| Abril | $28,584.47 | $78,725.43 | 175.41% |
| Mayo | $29,364.29 | $88,935.27 | 202.87% |
| Junio | $30,544.07 | $80,051.25 | 162.08% |
| Julio | $31,143.96 | $83,288.55 | 167.43% |
| Agosto | $31,373.92 | $84,716.08 | 170.02% |
| Septiembre | $32,723.65 | $92,232.49 | 181.85% |
| Octubre | $38,242.62 | $103,905.98 | 171.70% |
| Noviembre | $46,631.02 | $128,162.98 | 174.84% |
| Diciembre | $58,262.60 | $144,823.02 | 148.57% |

**Hallazgos:**

- Todos los meses de 2014 registraron ventas superiores a sus equivalentes de 2013.
- Marzo presentó la mayor variación interanual, con 242.73%.
- Diciembre presentó la menor variación interanual, con 148.57%.
- Diciembre fue el mes con mayores ventas registradas en ambos años.

## 7. Comparación del primer trimestre de 2015

Se analizó el comportamiento mensual del primer trimestre de 2015.

| Mes | Ventas registradas | Variación mensual |
|---|---:|---:|
| Enero | $132,211.54 | — |
| Febrero | $129,212.94 | -2.27% |
| Marzo | $78,951.07 | -38.90% |

**Hallazgos:**

- Febrero registró una disminución del 2.27% respecto a enero.
- Marzo presentó una disminución del 38.90% respecto a febrero.

Marzo de 2015 contiene información únicamente hasta el 19 de marzo, por lo que su comparación mensual directa con febrero no representa períodos de igual duración.

## 8. Comparación de períodos equivalentes: 2014 vs. 2015

Para evitar distorsiones por la cobertura parcial de 2015, se compararon períodos equivalentes: del 1 de enero al 19 de marzo de cada año.

| Mes | Ventas 2014 | Ventas 2015 | Diferencia |
|---|---:|---:|---:|
| Enero | $56,568.89 | $132,211.54 | $75,642.65 |
| Febrero | $66,012.52 | $129,212.94 | $63,200.42 |
| Marzo (1–19) | $44,064.80 | $78,951.07 | $34,886.27 |
| **Total** | **$166,646.21** | **$340,375.55** | **$173,729.34** |

El crecimiento del período comparable fue del **104.25%** respecto a 2014.

También se evaluó la participación de cada mes en el incremento total:

| Mes | Diferencia | Participación |
|---|---:|---:|
| Enero | $75,642.65 | 43.54% |
| Febrero | $63,200.42 | 36.38% |
| Marzo (1–19) | $34,886.27 | 20.08% |
| **Total** | **$173,729.34** | **100.00%** |

**Hallazgos:**

- Los tres meses presentaron diferencias positivas respecto a 2014.
- Enero fue el mes que más contribuyó al incremento total.
- El período comparable de 2015 registró ventas superiores a las de 2014.

## 9. Análisis de temporada alta: noviembre y diciembre

Se compararon noviembre y diciembre de 2013 frente a los mismos meses de 2014.

| Indicador | Noviembre | Diciembre |
|---|---:|---:|
| Ventas 2013 | $46,631.02 | $58,262.60 |
| Ventas 2014 | $128,162.98 | $144,823.02 |
| Diferencia absoluta | $81,531.96 | $86,560.42 |
| Variación interanual | 174.84% | 148.57% |
| Participación en ventas de nov.-dic. 2013 | 44.46% | 55.54% |
| Participación en ventas de nov.-dic. 2014 | 46.95% | 53.05% |

**Hallazgos:**

- Ambos meses registraron un crecimiento significativo en 2014 respecto a 2013.
- Diciembre presentó el mayor importe de ventas en ambos años.
- Noviembre tuvo una variación interanual superior a diciembre.
- La distribución de las ventas entre noviembre y diciembre fue relativamente similar en ambos años.

Esta comparación permite describir el comportamiento comercial durante estos meses, pero no demuestra por sí sola que las festividades o una campaña específica hayan causado el crecimiento.

## 10. Conclusiones de la etapa

1. Durante el período histórico analizado se observó una evolución positiva de las ventas, aunque con variaciones y contracciones en determinados meses.
2. En 2013 se identificó una recuperación progresiva después de la caída registrada en marzo.
3. En 2014 todos los meses superaron las ventas de sus respectivos meses de 2013.
4. El primer trimestre comparable de 2015 presentó un crecimiento del 104.25% frente al mismo período de 2014.
5. Enero fue el principal contribuyente al incremento de ventas del primer trimestre comparable de 2015.
6. Durante noviembre y diciembre de 2014 se registraron ventas superiores a las de los mismos meses de 2013.
7. Los resultados describen el crecimiento de las ventas registradas, pero no identifican todavía los factores que lo impulsaron.

## 11. Consideraciones y limitaciones

- El negocio inició operaciones el 19 de marzo de 2012.
- La cobertura de datos finaliza el 19 de marzo de 2015.
- Los años 2012 y 2015 son períodos parciales y no deben compararse directamente con años calendario completos.
- Marzo de 2015 contiene información hasta el día 19.
- Las ventas se calcularon utilizando `order_items.price_usd`.
- Esta etapa no incluye un análisis de costos, margen bruto, rentabilidad por producto ni gastos operativos.
- No se atribuyen causas comerciales a las variaciones observadas sin investigaciones adicionales.

## 12. Herramientas y conocimientos aplicados

- Google BigQuery.
- SQL.
- CTEs.
- Funciones de agregación.
- CASE e IF.
- Funciones de fecha: EXTRACT y DATE.
- FORMAT_DATE.
- Funciones de ventana: LAG y SUM OVER.
- SAFE_DIVIDE.
- NULLIF.
- Comparaciones interanuales.
- Variaciones absolutas y porcentuales.
- Análisis de participación.

**Estado:** Etapa 2 completada. Análisis de la evolución del desempeño comercial.
