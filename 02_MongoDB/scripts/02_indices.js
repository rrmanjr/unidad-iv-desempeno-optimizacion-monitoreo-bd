// =====================================================
// PRACTICA UNIDAD IV
// INDICES Y OPTIMIZACION - MONGODB
// Base de datos: BDventas
// =====================================================

use BDventas;

// 1. Crear indice simple por cliente
db.Ventas.createIndex(
    { idcliente: 1 },
    { name: "idx_ventas_idcliente" }
);

// 2. Crear indice compuesto por cliente y fecha
db.Ventas.createIndex(
    { idcliente: 1, fecha_venta: 1 },
    { name: "idx_ventas_cliente_fecha" }
);

// 3. Consultar indices existentes
db.Ventas.getIndexes();

// 4. Evaluar busqueda por cliente
db.Ventas.find({ idcliente: 407 })
    .explain("executionStats");

// 5. Evaluar busqueda por cliente y rango de fechas
db.Ventas.find({
    idcliente: 407,
    fecha_venta: {
        $gte: ISODate("2025-01-01"),
        $lt: ISODate("2026-01-01")
    }
}).explain("executionStats");

// 6. Consultar estadisticas actualizadas
db.Ventas.stats();
