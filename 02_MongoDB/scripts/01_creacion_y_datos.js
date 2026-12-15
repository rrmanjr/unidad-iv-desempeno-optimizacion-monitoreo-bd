// =====================================================
// PRACTICA UNIDAD IV
// BASE DE DATOS: BDventas
// MOTOR: MongoDB 7
// DESCRIPCION: Generacion de 50,000 documentos
// =====================================================

use BDventas;

// Crear coleccion si no existe
if (!db.getCollectionNames().includes("Ventas")) {
    db.createCollection("Ventas");
}

// Generar documentos de prueba
const ciudades = [
    "Culiacan",
    "Los Mochis",
    "Guasave",
    "Guamuchil",
    "Mazatlan"
];

const documentos = [];

for (let i = 1; i <= 50000; i++) {
    const fecha = new Date(
        Date.UTC(2025, 0, 1) +
        Math.floor(Math.random() * 699) * 86400000
    );

    documentos.push({
        id: i,
        idcliente: Math.floor(Math.random() * 2000) + 1,
        fecha_venta: fecha,
        importe: Number((Math.random() * 14950 + 50).toFixed(2)),
        estado: Math.random() < 0.7 ? "Pagada" : "Pendiente",
        ciudad: ciudades[Math.floor(Math.random() * ciudades.length)]
    });

    if (documentos.length === 1000) {
        db.Ventas.insertMany(documentos);
        documentos.length = 0;
    }
}

if (documentos.length > 0) {
    db.Ventas.insertMany(documentos);
}

// Verificar total de documentos
print("Total de documentos: " + db.Ventas.countDocuments());
