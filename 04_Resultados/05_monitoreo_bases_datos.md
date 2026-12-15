# 05. Monitoreo de PostgreSQL y MongoDB

## 1. Monitoreo de PostgreSQL

Base de datos: bdventas  
Versión: PostgreSQL 16.16

| Indicador | Resultado | Unidad |
|---|---:|---|
| Conexiones activas | 3 | conexiones |
| Transacciones confirmadas | 298 | transacciones |
| Transacciones revertidas | 4 | transacciones |
| Deadlocks detectados | 1 | eventos |
| Tamaño de la base de datos | 13 | MB |

### Sesiones y actividad
Se identificaron tres sesiones en pg_stat_activity:
- Dos sesiones inactivas (idle).
- Una sesión activa correspondiente a la consulta de monitoreo.
- No se observaron esperas por bloqueos durante la consulta.

## 2. Monitoreo de MongoDB

Base de datos: BDventas  
Versión: MongoDB 7.0.50

| Indicador | Resultado | Unidad |
|---|---:|---|
| Conexiones actuales | 11 | conexiones |
| Conexiones activas | 3 | conexiones |
| Conexiones rechazadas | 0 | conexiones |
| Documentos | 50,001 | documentos |
| Tamaño lógico | 6.24 | MB |
| Memoria residente | 190 | MB |
| Memoria virtual | 627 | MB |
| Índices | 4 | índices |

### Operaciones acumuladas
- Inserciones: 50,001
- Consultas: 31
- Actualizaciones: 20
- Eliminaciones: 0
- Comandos: 1,905

## 3. Alertas propuestas

| Alerta | Umbral | Duración | Severidad | Acción |
|---|---|---|---|---|
| Conexiones elevadas | Más del 80% del límite configurado | 5 minutos | Alta | Revisar sesiones y límites de conexión |
| Consulta lenta | Más de 1,000 ms | 30 segundos | Media | Analizar EXPLAIN y revisar índices |
| Almacenamiento elevado | Más del 80% utilizado | 5 minutos | Alta | Revisar crecimiento y ampliar capacidad |

Nota: Son umbrales propuestos para el laboratorio. No representan alertas configuradas automáticamente.

## 4. Conclusión

Se recopilaron métricas de conexiones, transacciones, almacenamiento, memoria y operaciones en PostgreSQL y MongoDB.

PostgreSQL registró un deadlock durante la prueba controlada de concurrencia. MongoDB no presentó conexiones rechazadas durante la medición.

Los resultados constituyen una línea base para identificar posibles problemas de rendimiento y establecer alertas preventivas.
