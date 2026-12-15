-- =====================================================
-- PRACTICA UNIDAD IV
-- Base de datos: bdventas
-- Motor: PostgreSQL 16
-- Descripcion: Creacion de tabla y datos de prueba
-- =====================================================

CREATE TABLE IF NOT EXISTS ventas (
    id SERIAL PRIMARY KEY,
    idcliente INT NOT NULL,
    fecha_venta DATE NOT NULL,
    importe NUMERIC(10,2) NOT NULL,
    estado VARCHAR(15) NOT NULL
        CHECK (estado IN ('Pagada', 'Pendiente')),
    ciudad VARCHAR(30) NOT NULL
        CHECK (ciudad IN (
            'Culiacan',
            'Los Mochis',
            'Guasave',
            'Guamuchil',
            'Mazatlan'
        ))
);

-- Generacion de 50,000 registros
INSERT INTO ventas (
    idcliente,
    fecha_venta,
    importe,
    estado,
    ciudad
)
SELECT
    floor(random() * 2000 + 1)::INT,
    DATE '2025-01-01' + floor(random() * 699)::INT,
    round((random() * 14950 + 50)::NUMERIC, 2),
    CASE
        WHEN random() < 0.7 THEN 'Pagada'
        ELSE 'Pendiente'
    END,
    (ARRAY[
        'Culiacan',
        'Los Mochis',
        'Guasave',
        'Guamuchil',
        'Mazatlan'
    ])[floor(random() * 5 + 1)::INT]
FROM generate_series(1, 50000);

-- Verificacion de registros
SELECT COUNT(*) AS total_registros
FROM ventas;
