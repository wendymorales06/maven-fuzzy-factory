# Etapa 2. Análisis de la evolución del desempeño comercial

## 1. Objetivo

Analizar la evolución de las ventas registradas de Maven Fuzzy Factory durante el periodo comprendido entre el 19 de marzo de 2012 y el 19 de marzo de 2015, con el propósito de identificar tendencias, variaciones mensuales y crecimiento interanual.

El análisis busca comprender el comportamiento comercial del negocio y establecer una base para posteriores análisis de desempeño.

## 2. Fuente de datos

Se utilizó la tabla `order_items` del conjunto de datos `Maven_Fuzz`, disponible en Google BigQuery.

Para este análisis se utilizó el campo `price_usd` como valor de ventas registradas.

**Consideración:** los resultados representan ventas registradas de artículos. No se consideran ventas netas, ya que no se ha validado información suficiente sobre descuentos, devoluciones u otros ajustes.

## 3. Evolución mensual de ventas en 2012

Se analizó el comportamiento mensual de las ventas desde marzo hasta diciembre de 2012, considerando que marzo corresponde al inicio de operaciones y es un mes parcial.

| Mes | Ventas | Variación mensual |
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

- Las ventas presentaron una tendencia creciente durante la mayor parte del periodo.
- Noviembre registró el mayor crecimiento mensual, con 66.58%.
- En diciembre se observó una disminución de 18.12% respecto a noviembre, equivalente a $5,598.88.

La disminución de diciembre representa una variación mensual puntual y no permite concluir por sí sola que exista una tendencia estructural negativa.

## 4. Evolución mensual de ventas en 2013

Se evaluó el comportamiento mensual de las ventas durante 2013.

| Mes | Ventas | Variación mensual |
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

- Marzo presentó una disminución de 24.96% respecto a febrero.
- Entre abril y septiembre se observó un crecimiento más moderado.
- A partir de octubre se identificó una aceleración del crecimiento mensual.
- Diciembre registró el mayor nivel de ventas del año, con $58,262.60.

## 5. Evolución mensual de ventas en 2014

Se analizó el comportamiento mensual de las ventas durante 2014.

| Mes | Ventas | Variación mensual |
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
- Junio presentó una contracción de 9.99%, equivalente a una disminución de $8,884.02 respecto a mayo.
- En julio se observó una recuperación de las ventas.
- Durante octubre y noviembre se registró una aceleración del crecimiento.
- Diciembre alcanzó el mayor nivel mensual de ventas del periodo analizado, con $144,823.02.

## 6. Comparación interanual de ventas: 2013 vs. 2014

Se compararon las ventas de cada mes de 2013 frente al mismo mes de 2014 para identificar el crecimiento interanual.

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
| Diciembre | $58,262
