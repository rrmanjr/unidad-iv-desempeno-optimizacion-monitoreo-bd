-- =====================================================
-- PRACTICA UNIDAD IV
-- INDICES DE POSTGRESQL
-- Base de datos: bdventas
-- =====================================================

-- 1. Crear indice simple por cliente
CREATE INDEX IF NOT EXISTS idx_ventas_idcliente
ON ventas (idcliente);

-- 2. Crear indice compuesto por cliente y fecha
CREATE INDEX IF NOT EXISTS idx_ventas_cliente_fecha
ON ventas (idcliente, fecha_venta);

-- 3. Consultar los indices existentes
SELECT
    indexname,
    indexdef
FROM pg_indexes
WHERE tablename = 'ventas';

-- 4. Evaluar busqueda por cliente
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM ventas
WHERE idcliente = 407;

-- 5. Evaluar busqueda por cliente y rango de fechas
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM ventas
WHERE idcliente = 407
  AND fecha_venta >= DATE '2025-01-01'
  AND fecha_venta < DATE '2026-01-01';

-- 6. Actualizar estadisticas
ANALYZE ventas;
