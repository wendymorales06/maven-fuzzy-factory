# Etapa 1. Validación inicial de datos

## 1. Objetivo

Realizar una validación inicial de las fuentes de datos de Maven Fuzzy Factory para conocer su estructura, volumen de registros, granularidad y cobertura temporal antes de iniciar el análisis del desempeño comercial.

Esta etapa busca establecer una base de datos confiable para las siguientes fases del proyecto.

## 2. Fuentes de datos

Se trabajó inicialmente con dos tablas del conjunto de datos `Maven_Fuzz`, disponibles en Google BigQuery:

- `orders`: contiene información relacionada con las órdenes realizadas por los clientes.
- `order_items`: contiene información detallada de los artículos asociados a cada orden.

Ambas tablas incluyen información de fechas e identificadores. También disponen de información de precios y costos, que será utilizada en las etapas posteriores del análisis.

## 3. Validación de volumen e identificadores

### Tabla orders

Resultados obtenidos:

| Indicador | Resultado |
|---|---:|
| Total de registros | 32,313 |
| Identificadores no nulos | 32,313 |
| Identificadores únicos | 32,313 |
| Valores nulos en order_id | 0 |

**Conclusión:** los resultados respaldan una granularidad de una fila por orden, utilizando `order_id` como identificador único.

### Tabla order_items

Resultados obtenidos:

| Indicador | Resultado |
|---|---:|
| Total de registros | 40,025 |
| Identificadores únicos de artículos | 40,025 |
| Órdenes únicas asociadas | 32,313 |
| Valores nulos en order_id | 0 |
| Registros con product_id | 40,025 |
| Productos distintos | 4 |

**Conclusión:** cada registro representa una línea de artículo asociada a una orden. Una misma orden puede estar relacionada con más de un registro.

## 4. Clasificación de órdenes por registros de artículos

Se analizó la cantidad de registros de artículos asociados a cada orden.

Resultados:

| Clasificación | Órdenes |
|---|---:|
| 1 artículo registrado | 24,601 |
| 2 artículos registrados | 7,712 |
| 3 o más artículos registrados | 0 |
| **Total** | **32,313** |

La distribución muestra que el 76.14% de las órdenes tiene un registro de artículo y el 23.86% tiene dos.

Esta clasificación representa registros de artículos por orden, no necesariamente unidades físicas compradas.

## 5. Cobertura temporal

Se identificó el rango histórico disponible en ambas tablas.

| Tabla | Fecha inicial | Fecha final |
|---|---|---|
| orders | 2012-03-19 | 2015-03-19 |
| order_items | 2012-03-19 | 2015-03-19 |

**Conclusión:** ambas fuentes presentan la misma cobertura temporal, desde el 19 de marzo de 2012 hasta el 19 de marzo de 2015.

## 6. Distribución anual de órdenes

| Año | Total de órdenes |
|---|---:|
| 2012 | 2,586 |
| 2013 | 7,447 |
| 2014 | 16,860 |
| 2015 | 5,420 |
| **Total** | **32,313** |

Se utilizó una función de ventana para contrastar los registros anuales con el total histórico.

## 7. Distribución histórica de registros de artículos

| Año | Registros | Acumulado | Participación |
|---|---:|---:|---:|
| 2012 | 2,586 | 2,586 | 6.46% |
| 2013 | 7,613 | 10,199 | 19.02% |
| 2014 | 22,581 | 32,780 | 56.42% |
| 2015 | 7,245 | 40,025 | 18.10% |
| **Total** | **40,025** | | **100%** |

La distribución permite observar cómo se concentran los registros de artículos a lo largo del periodo histórico.

## 8. Conclusiones de la etapa

1. Se identificaron 32,313 órdenes y 40,025 registros de artículos.
2. Los identificadores evaluados presentan unicidad y no se encontraron valores nulos en los identificadores de orden.
3. Se identificaron cuatro productos distintos en la tabla `order_items`.
4. Se confirmó que las tablas `orders` y `order_items` comparten el mismo rango temporal.
5. Se identificó que las órdenes pueden contener uno o dos registros de artículos.
6. Se estableció una base inicial para continuar con el análisis comercial.

## 9. Consideraciones para las siguientes etapas

Los años 2012 y 2015 corresponden a periodos parciales dentro de la cobertura disponible. Por esta razón, sus resultados anuales deberán interpretarse considerando la duración efectiva de cada periodo.

También será necesario conservar la granularidad de cada tabla al relacionarlas para evitar duplicaciones en los cálculos de ingresos y costos.

## 10. Herramientas utilizadas

- Google BigQuery.
- SQL.
- CTEs.
- Funciones de agregación.
- Funciones de ventana.
- CASE.
- SAFE_DIVIDE.

**Estado:** Etapa 1 completada. Validación inicial de las fuentes de datos.
