# RESULTADOS DEL DIAGNOSTICO INICIAL Y OPTIMIZACION

## 1. Entorno de pruebas

### PostgreSQL
- Version: 16.16
- Base de datos: bdventas
- Registros: 50,000
- Tamano de la base de datos: 12 MB

### MongoDB
- Version: 7.0.50
- Base de datos: BDventas
- Coleccion: Ventas
- Documentos: 50,000
- Tamano logico: 6.24 MB
- Tamano de almacenamiento: 2.24 MB

## 2. Diagnostico inicial

### PostgreSQL
Consulta por cliente 407 sin indice:
- Plan: Seq Scan.
- Filas devueltas: 22.
- Filas descartadas: 49,978.
- Tiempo de ejecucion: 3.254 ms.
- Buffers compartidos: 422.

### MongoDB
Consulta por cliente 407 sin indice:
- Plan: COLLSCAN.
- Documentos devueltos: 27.
- Documentos examinados: 50,000.
- Tiempo de ejecucion: 12 ms.
- Indices iniciales: solamente _id_.

## 3. Optimizacion en PostgreSQL

Consulta por cliente con indice simple:
- Plan: Bitmap Heap Scan.
- Filas devueltas: 22.
- Tiempo de ejecucion: 0.100 ms.
- Buffers compartidos: 24.
- Reduccion aproximada del tiempo: 96.9%.

Consulta por cliente y fecha:
- Plan con indice simple: Bitmap Heap Scan.
- Filas devueltas: 13.
- Tiempo de ejecucion: 0.136 ms.
- Reduccion aproximada frente a la medicion posterior a ANALYZE: 97.2%.

## 4. Observaciones

- La consulta inicial de ambos motores examino una gran cantidad de registros para localizar las ventas del cliente.
- Los indices permiten reducir el trabajo necesario para localizar los registros.
- En PostgreSQL, ANALYZE actualizo las estadisticas, pero no produjo una mejora perceptible por si solo.
- Los tiempos corresponden a las ejecuciones registradas durante las pruebas y pueden variar entre ejecuciones.
- El resultado del indice compuesto de PostgreSQL queda pendiente de registrar.
- La comparacion de indices en MongoDB queda pendiente de completar.
