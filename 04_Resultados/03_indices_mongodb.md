# Resultados de índices en MongoDB

## Configuración de la prueba

- Motor: MongoDB 7.0.50
- Base de datos: BDventas
- Colección: Ventas
- Documentos registrados: 50,000
- Consulta: cliente 407 con ventas entre el 1 de enero y el 1 de enero de 2026.

## Índices creados

1. `idx_ventas_idcliente`: índice simple sobre `idcliente`.
2. `idx_ventas_cliente_fecha`: índice compuesto sobre `idcliente` y `fecha_venta`.

## Comparación de resultados

| Métrica | Sin índice | Índice simple | Índice compuesto |
|---|---:|---:|---:|
| Plan de ejecución | COLLSCAN | IXSCAN + FETCH | IXSCAN + FETCH |
| Tiempo de ejecución | 61 ms | 6 ms | 1 ms |
| Claves examinadas | 0 | 27 | 11 |
| Documentos examinados | 50,000 | 27 | 11 |
| Documentos devueltos | 11 | 11 | 11 |

## Análisis

Sin índices, MongoDB realizó un recorrido completo de la colección (COLLSCAN), examinando los 50,000 documentos para encontrar las 11 coincidencias.

Con el índice simple, utilizó `idx_ventas_idcliente` para localizar los documentos del cliente 407. Después tuvo que aplicar el filtro de fecha, examinando 27 documentos y devolviendo 11.

Con el índice compuesto, utilizó `idx_ventas_cliente_fecha` para aplicar ambos criterios de búsqueda. Solamente examinó 11 claves y 11 documentos, devolviendo los mismos 11 resultados.

## Conclusión

Para esta consulta, el índice compuesto presentó el mejor resultado, ya que permitió filtrar por cliente y fecha simultáneamente. Los documentos examinados disminuyeron de 50,000 a 11.

El tiempo registrado fue de 1 ms con el índice compuesto, frente a 6 ms con el índice simple y 61 ms sin índices. Estos tiempos corresponden a esta ejecución y pueden variar en pruebas posteriores.

## Consideración sobre el costo de escritura

Los índices mejoran las consultas de lectura, pero requieren espacio de almacenamiento y mantenimiento durante las operaciones de inserción, actualización y eliminación. Por ello, deben conservarse los índices que aporten beneficios a las consultas frecuentes.
