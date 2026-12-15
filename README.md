# Unidad IV. Desempeño, optimización y monitoreo de bases de datos

Práctica académica sobre diagnóstico, optimización, administración de índices, concurrencia, monitoreo y respaldos utilizando PostgreSQL y MongoDB.

## 1. Tecnologías utilizadas

- PostgreSQL 16.
- MongoDB 7.
- Docker Desktop.
- PowerShell.
- Git y GitHub.

## 2. Estructura del repositorio

- `01_PostgreSQL/`: scripts de creación, datos y consultas.
- `02_MongoDB/`: scripts de creación, datos, índices y consultas.
- `03_Evidencias/`: capturas de las actividades realizadas.
- `04_Resultados/`: análisis y resultados de las pruebas.
- `05_Informe_Final/`: informe técnico de la práctica.

## 3. Entorno de ejecución

Los motores de bases de datos se ejecutaron mediante contenedores Docker.

| Motor | Contenedor | Puerto |
|---|---|---|
| PostgreSQL 16 | postgres-unidad4 | 5432 |
| MongoDB 7 | mongodb-unidad4 | 27018 |

## 4. Datos utilizados

Se trabajó con una base de datos de ventas de 50,000 registros en PostgreSQL y una colección de 50,000 documentos en MongoDB.

También se creó una colección independiente para probar operaciones atómicas en MongoDB.

## 5. Actividades desarrolladas

1. Diagnóstico inicial de PostgreSQL y MongoDB.
2. Optimización de consultas y análisis de planes de ejecución.
3. Creación y evaluación de índices simples y compuestos.
4. Consultas de agregación y comparación de modelos de datos.
5. Pruebas de concurrencia, bloqueos y operaciones atómicas.
6. Monitoreo de métricas y simulación de consultas lentas.
7. Generación de respaldos y restauración en bases de prueba.

## 6. Resultados destacados

- PostgreSQL: consulta optimizada mediante índice compuesto con una reducción del tiempo observado respecto al índice simple.
- MongoDB: consulta con índice compuesto examinó menos documentos que la consulta sin índice.
- PostgreSQL: se identificó un interbloqueo (deadlock) durante las pruebas de concurrencia.
- MongoDB: se comprobó el incremento atómico mediante `$inc`.
- Respaldos: se restauraron 50,000 ventas en PostgreSQL y 50,001 documentos en MongoDB sin errores.

## 7. Respaldos

Los archivos de respaldo se encuentran en `03_Evidencias/07_Respaldos/`.

- `respaldo_bdventas.dump`
- `respaldo_BDventas.archive`

Las restauraciones se realizaron en bases de prueba independientes para proteger los datos originales.

## 8. Documentación

Los resultados detallados se encuentran en `04_Resultados/`. El informe técnico final se integrará en `05_Informe_Final/`.

## 9. Consideraciones

Las alertas de monitoreo documentadas son propuestas de umbrales para el ejercicio académico; no representan alertas automáticas configuradas en los motores.

Las pruebas se realizaron en un entorno local de laboratorio con Docker.
