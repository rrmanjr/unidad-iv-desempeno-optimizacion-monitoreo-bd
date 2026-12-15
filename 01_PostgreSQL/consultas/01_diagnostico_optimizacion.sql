-- PRACTICA UNIDAD IV
-- CONSULTAS DE DIAGNOSTICO Y OPTIMIZACION
-- Motor: PostgreSQL 16
-- Base de datos: bdventas

-- 1. Diagnostico inicial: busqueda por cliente
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM ventas
WHERE idcliente = 407;

-- 2. Consulta por cliente y rango de fechas
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM ventas
WHERE idcliente = 407
  AND fecha_venta >= DATE '2025-01-01'
  AND fecha_venta < DATE '2026-01-01';

-- 3. Actualizacion de estadisticas
ANALYZE ventas;

-- 4. Consulta por cliente con indice simple
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM ventas
WHERE idcliente = 407;

-- 5. Consulta por cliente y fecha con indice simple
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM ventas
WHERE idcliente = 407
  AND fecha_venta >= DATE '2025-01-01'
  AND fecha_venta < DATE '2026-01-01';

-- 6. Evaluacion del indice compuesto
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM ventas
WHERE idcliente = 407
  AND fecha_venta >= DATE '2025-01-01'
  AND fecha_venta < DATE '2026-01-01';

-- 7. Verificacion de indices
SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'ventas';

-- 8. Total de registros
SELECT COUNT(*) AS total_registros
FROM ventas;
