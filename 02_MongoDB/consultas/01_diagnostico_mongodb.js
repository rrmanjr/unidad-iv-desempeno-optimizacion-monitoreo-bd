// =====================================================
// PRACTICA UNIDAD IV
// DIAGNOSTICO DE RENDIMIENTO - MONGODB
// Base de datos: BDventas
// =====================================================

use BDventas;

// 1. Buscar ventas del cliente 407 y analizar ejecucion
db.Ventas.find({ idcliente: 407 })
    .explain("executionStats");

// 2. Consultar cantidad de documentos
db.Ventas.countDocuments();

// 3. Consultar estructura de un documento
db.Ventas.findOne();

// 4. Consultar estadisticas de la coleccion
db.Ventas.stats();

// 5. Consultar metricas generales del servidor
db.serverStatus().connections;

db.serverStatus().opcounters;

db.serverStatus().mem;

db.serverStatus().wiredTiger.cache;
