# Evaluacion del indice compuesto en PostgreSQL

## Consulta evaluada
Busqueda de ventas del cliente 407 durante el periodo 2025.

## Resultado
- Plan: Bitmap Heap Scan.
- Indice utilizado: idx_ventas_cliente_fecha.
- Filas devueltas: 13.
- Buffers compartidos: 15.
- Tiempo de planificacion: 0.153 ms.
- Tiempo de ejecucion: 0.085 ms.

## Comparacion con el indice simple
- Tiempo con indice simple: 0.136 ms.
- Tiempo con indice compuesto: 0.085 ms.
- Reduccion aproximada: 37.5%.
- Buffers con indice simple: 24.
- Buffers con indice compuesto: 15.

## Interpretacion
PostgreSQL utilizo correctamente el indice compuesto para aplicar
las condiciones de busqueda por cliente y rango de fechas.

El indice compuesto obtuvo un menor tiempo de ejecucion y utilizo
menos buffers que el indice simple en las mediciones realizadas.

## Conclusion
Para consultas que filtran simultaneamente por idcliente y
fecha_venta, el indice compuesto resulta conveniente en esta prueba.

## Comparación experimental del costo de escritura

Se realizaron dos inserciones de 10,000 registros en una tabla temporal de PostgreSQL dentro de `bdventas_prueba`.

| Condición | Registros insertados | Tiempo |
|---|---:|---:|
| Sin índice adicional | 10,000 | 41.270 ms |
| Con índice compuesto | 10,000 | 53.360 ms |

El tiempo de inserción aumentó 12.090 ms, aproximadamente un 29.3%, después de crear el índice compuesto.

Esto muestra que los índices pueden incrementar el trabajo necesario durante las operaciones de escritura, debido a su mantenimiento.

**Nota metodológica:** se utilizó la misma tabla temporal y se midió una ejecución por condición. Los resultados corresponden a esta prueba y pueden variar en otras ejecuciones. La tabla original no fue modificada.
