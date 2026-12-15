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
