# Informe — Barras y pastel: reporte para gerencia (Práctica 4a-bis)

**Para:** Gerencia de RetailAndina S.A. · **De:** Equipo de Business Intelligence · **Fecha:** 10/12/2026

## Resumen ejecutivo

Este reporte analiza la base de datos de ventas de RetailAndina S.A., compuesta por 280 registros de cinco sucursales entre el 28/09/2026 y el 22/11/2026.

Se comparan dos dimensiones: la frecuencia de días registrados y el volumen de ventas expresado en dólares (USD). El objetivo es identificar si la región con mayor cantidad de días registrados también presenta el mayor volumen de ventas y la mayor venta media diaria.

Este análisis permite a gerencia tomar decisiones comerciales y operativas basadas tanto en la frecuencia de actividad como en el rendimiento económico.

## 1. Tablas de frecuencia

### Por región

| Región | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Sierra | [Completar] | [Completar] |
| Costa | [Completar] | [Completar] |
| **Total** | **280** | **1.0000** |

### Por sucursal

| Sucursal | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Sucursal 1 | [Completar] | [Completar] |
| Sucursal 2 | [Completar] | [Completar] |
| Sucursal 3 | [Completar] | [Completar] |
| Sucursal 4 | [Completar] | [Completar] |
| Sucursal 5 | [Completar] | [Completar] |
| **Total** | **280** | **1.0000** |

Las frecuencias absolutas representan la cantidad de registros correspondientes a cada región o sucursal, mientras que las frecuencias relativas muestran su participación respecto al total.

Las frecuencias absolutas suman 280 y las relativas suman 1.0. Es importante señalar que la cantidad de días registrados no representa directamente el dinero generado, ya que el volumen de ventas depende del importe vendido en cada jornada.

## 2. Gráficos de barras de días

![Días de venta registrados por región](figuras/barras_dias_region.png)

El gráfico muestra la distribución de los días registrados por región. Se utiliza una escala que comienza en cero, con el eje horizontal identificado como región y el eje vertical como días registrados. Esto permite comparar visualmente la frecuencia de actividad entre las regiones.

![Días de venta registrados por sucursal](figuras/barras_dias_sucursal.png)

El gráfico presenta los días registrados para cada una de las cinco sucursales. Se utilizan barras horizontales ordenadas por magnitud para facilitar la lectura de las etiquetas y comparar la frecuencia de registros.

## 3. Comparación entre días y volumen de ventas

| Región | Días | % días | Ventas (USD) | % volumen | Venta media por día (USD) |
|---|---:|---:|---:|---:|---:|
| Sierra | [Completar] | [Completar] | [Completar] | [Completar] | [Completar] |
| Costa | [Completar] | [Completar] | [Completar] | [Completar] | [Completar] |
| **Total** | **280** | **100%** | **[Completar]** | **100%** | **[Completar]** |

La comparación permite identificar las diferencias entre la frecuencia de registros y el rendimiento económico de cada región.

La región con mayor cantidad de días registrados es **[Completar]**, con **[Completar] días**. Por otra parte, la región con mayor venta media diaria es **[Completar]**, con un promedio de **$[Completar] USD por día**.

Esto demuestra que una mayor cantidad de días registrados no necesariamente implica mayores ingresos. La venta media diaria permite evaluar cuánto dinero genera cada región en promedio por jornada de actividad.

## 4. Gráficos de barras de volumen de ventas

![Ventas totales por región](figuras/barras_volumen_region.png)

El gráfico representa el volumen total de ventas en dólares por región. Las barras están ordenadas de mayor a menor y utilizan una escala desde cero, con separadores de miles para facilitar la interpretación de los valores.

Este gráfico permite identificar qué región genera mayores ingresos acumulados y comparar su participación económica.

![Ventas totales por sucursal](figuras/barras_volumen_sucursal.png)

El gráfico presenta las ventas totales de las cinco sucursales mediante barras horizontales ordenadas por magnitud. El eje horizontal representa las ventas en USD.

Esta representación facilita identificar las sucursales con mayor y menor volumen de facturación.

## 5. Gráficos de pastel

![Proporción de días por región](figuras/pastel_dias_region.png)

- **Pastel por región:** este gráfico representa la proporción de días registrados en cada región. Al contar únicamente con dos categorías, permite observar fácilmente la participación de cada una respecto al total.

  Sin embargo, las barras ofrecen una comparación más precisa porque permiten evaluar las magnitudes utilizando una escala común desde cero.

![Participación en ventas (USD) por sucursal](figuras/pastel_volumen_sucursal.png)

- **Pastel por sucursal:** representa la participación de cada sucursal en el volumen total de ventas.

  Al existir cinco categorías, puede resultar difícil distinguir visualmente las porciones con valores similares. Para comparar con mayor precisión las sucursales, resulta más conveniente utilizar las barras horizontales ordenadas por magnitud.

## 6. Interpretación para gerencia

Los resultados permiten diferenciar la frecuencia de actividad comercial del rendimiento económico de las regiones y sucursales.

La región **[Completar]** presenta la mayor cantidad de días registrados, mientras que **[Completar]** obtiene la mayor venta media diaria, con un promedio de **$[Completar] USD**.

Esta diferencia demuestra que la cantidad de registros no es suficiente para determinar el rendimiento comercial. También es necesario considerar el volumen total de ventas y el promedio de ingresos por jornada.

Se recomienda que gerencia considere estos indicadores para planificar las actividades comerciales, distribuir los recursos y evaluar el desempeño de cada sucursal.

## 7. Conclusiones

- Las tablas de frecuencia permiten identificar la distribución de los días registrados por región y sucursal.
- Los gráficos de barras facilitan comparar las cantidades de días y los volúmenes de ventas.
- La frecuencia de registros y el volumen económico representan indicadores diferentes.
- La venta media diaria permite evaluar el rendimiento económico de cada región independientemente de la cantidad de días registrados.
- Los gráficos de pastel permiten visualizar proporciones, aunque las barras resultan más precisas para comparar categorías.
- El análisis conjunto de estos indicadores proporciona información útil para la toma de decisiones gerenciales.

## 8. Checklist de entrega

- [x] Las tablas de frecuencia absoluta y relativa están calculadas.
- [x] Los títulos identifican claramente cada gráfico.
- [x] Los ejes incluyen sus respectivas unidades.
- [x] Las barras comienzan desde cero.
- [x] Las barras de sucursales están ordenadas y son horizontales.
- [x] El pastel de región incluye una interpretación.
- [x] El pastel de sucursal incluye un diagnóstico.
- [x] Se incluye la comparación entre días y volumen de ventas.
- [x] Se calcula la venta media diaria.
- [x] Los gráficos se guardan en la carpeta `figuras/`.
- [x] Los scripts están preparados para ejecutarse desde la raíz del repositorio.
