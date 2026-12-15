# INFORME FINAL

## UNIDAD IV. DESEMPEÑO, OPTIMIZACIÓN Y MONITOREO DE BASES DE DATOS



**Asignatura:** Gestión de Seguridad y Fundamentos de Bases de Datos  

**Práctica:** Unidad IV – Desempeño, optimización y monitoreo de bases de datos  

**Motores utilizados:** PostgreSQL 16 y MongoDB 7  

**Herramientas:** Docker Desktop, PowerShell, psql y mongosh  

**Fecha de elaboración:** 15 de diciembre de 2026  

**Estudiantes:** Martinez Orozco Franciella Mitchelle, Ramirez Majarrez Rosa Isabel 

**Grupo:** 4-3



---



## 1. Introducción



En esta práctica se desarrollaron actividades de administración, diagnóstico, optimización y monitoreo de bases de datos utilizando PostgreSQL y MongoDB.



Se trabajó con un escenario de ventas que permitió analizar el rendimiento de consultas, implementar índices, estudiar la concurrencia, identificar bloqueos, consultar métricas de actividad y realizar respaldos y restauraciones.



El propósito fue aplicar conocimientos relacionados con la administración de bases de datos y evaluar el comportamiento de ambos motores mediante pruebas controladas y resultados medibles.



## 2. Objetivos



### Objetivo general



Evaluar y mejorar el desempeño de bases de datos PostgreSQL y MongoDB mediante técnicas de diagnóstico, optimización, administración de índices, monitoreo, concurrencia y respaldo de información.



### Objetivos específicos



- Identificar consultas costosas mediante planes de ejecución.

- Analizar el comportamiento de las consultas antes y después de implementar índices.

- Comparar índices simples y compuestos.

- Realizar operaciones de agregación y analizar modelos de documentos.

- Comprobar el comportamiento de los motores ante situaciones de concurrencia.

- Obtener métricas de actividad, conexiones y almacenamiento.

- Diseñar un tablero de monitoreo y proponer alertas.

- Realizar respaldos y comprobar su restauración en bases de datos de prueba.



## 3. Entorno de trabajo



Para el desarrollo de la práctica se utilizaron las siguientes herramientas:



| Herramienta | Versión o configuración |

|---|---|

| PostgreSQL | 16.16 |

| MongoDB | 7.0.50 |

| Mongosh | 2.14.3 |

| Docker Desktop | Entorno de contenedores |

| PowerShell | Terminal de Windows |

| Git y GitHub | Control de versiones |



### Contenedores utilizados



- PostgreSQL: `postgres-unidad4`, puerto 5432.

- MongoDB: `mongodb-unidad4`, puerto 27018.



### Bases de datos



- PostgreSQL: `bdventas`.

- MongoDB: `BDventas`.



Se trabajó con 50,000 registros de ventas en cada motor. También se crearon bases de datos de prueba para comprobar los procedimientos de restauración sin modificar las bases originales.



## 4. Diagnóstico inicial y optimización



Se realizaron consultas para identificar el comportamiento de ambos motores utilizando un conjunto de 50,000 registros.



### 4.1 PostgreSQL



En la consulta inicial por cliente sin índice se obtuvo:



- Filas devueltas: 22.

- Filas filtradas: 49,978.

- Tiempo de ejecución: 3.254 ms.

- Búferes utilizados: 422.

- Plan de ejecución: Sequential Scan.



En la consulta por fecha sin índice se obtuvieron 13 filas, con 49,987 filas filtradas y un tiempo de ejecución de 4.640 ms.



Posteriormente se aplicaron índices y se compararon los resultados.



### 4.2 MongoDB



En la consulta inicial por cliente sin índice se obtuvo:



- Documentos devueltos: 27.

- Documentos examinados: 50,000.

- Claves de índice examinadas: 0.

- Tiempo de ejecución: 12 ms.

- Plan de ejecución: COLLSCAN.



En la consulta por cliente y fecha sin índice se obtuvieron 11 documentos, se examinaron 50,000 y el tiempo registrado fue de 61 ms.



### 4.3 Interpretación



Los resultados iniciales mostraron que ambos motores realizaban exploraciones amplias de los datos al no contar con índices adecuados para las consultas evaluadas. Esto permitió identificar oportunidades de optimización.



## 5. Implementación y comparación de índices



Se implementaron índices simples y compuestos para mejorar las búsquedas por cliente y fecha.



### 5.1 PostgreSQL



Se crearon los siguientes índices:



- `idx_ventas_idcliente`

- `idx_ventas_cliente_fecha`



Resultados de la consulta por cliente y fecha:



| Configuración | Tiempo registrado | Búferes |

|---|---:|---:|

| Sin índice, consulta por cliente | 3.254 ms | 422 |

| Índice simple, cliente y fecha | 0.136 ms | 24 |

| Índice compuesto, cliente y fecha | 0.085 ms | 15 |



Con el índice compuesto se observó una reducción del tiempo de ejecución respecto al índice simple, de aproximadamente 37.5 % en la medición realizada.



### 5.2 MongoDB



Se crearon los índices:



- `idx_ventas_idcliente`

- `idx_ventas_cliente_fecha`



Resultados de la consulta por cliente y fecha:



| Configuración | Tiempo registrado | Documentos examinados |

|---|---:|---:|

| Sin índice | 61 ms | 50,000 |

| Índice simple | 6 ms | 27 |

| Índice compuesto | 1 ms | 11 |



La implementación del índice compuesto permitió reducir la cantidad de documentos examinados y mejorar el tiempo de respuesta de la consulta evaluada.



### 5.3 Interpretación



Los resultados demuestran que los índices adecuados mejoran el rendimiento de las consultas. Sin embargo, también representan un costo adicional de almacenamiento y mantenimiento durante las operaciones de escritura. Por ello, deben seleccionarse de acuerdo con las consultas más frecuentes.



## 6. Agregaciones y modelado de datos en MongoDB



Se realizó una agregación para agrupar las ventas por cliente y obtener información como:



- Cantidad de ventas.

- Importe total.

- Promedio de importe.

- Ordenamiento de los clientes según el importe acumulado.



Entre los resultados obtenidos se identificó al cliente 1624 con 40 ventas y un importe acumulado de 360,496.41.



También se realizó una consulta de ejemplo para relacionar información mediante `$lookup`. El resultado de `datosCliente` fue un arreglo vacío porque no se contaba con una colección `Clientes` con registros relacionados.



### 6.1 Modelo referenciado y desnormalizado



Se analizaron dos alternativas de modelado:



- **Modelo referenciado:** mantiene la información relacionada en documentos o colecciones independientes y utiliza identificadores para relacionarlos.

- **Modelo desnormalizado:** incorpora información relacionada dentro del documento principal para facilitar determinadas consultas.



Se identificaron ventajas y desventajas de ambas alternativas, considerando la duplicación de información, la consistencia y el rendimiento de las consultas.



## 7. Pruebas de concurrencia



Se realizaron pruebas controladas para observar el comportamiento de PostgreSQL y MongoDB ante operaciones simultáneas.



### 7.1 PostgreSQL



Se utilizaron dos sesiones para modificar registros de una tabla de prueba y observar los bloqueos generados durante las transacciones.



También se provocó un escenario de deadlock mediante operaciones sobre registros en distinto orden.



PostgreSQL detectó el interbloqueo y canceló una de las transacciones para liberar los recursos.



El contador de estadísticas registró un deadlock durante las pruebas.



### 7.2 MongoDB



Se realizó una actualización atómica mediante `$inc` sobre la colección `PruebaContador`.



El documento de prueba terminó con el valor `cantidad: 115`, comprobando el funcionamiento de la operación atómica sin modificar la colección principal de ventas.



### 7.3 Interpretación



Las pruebas permitieron observar la importancia de administrar correctamente las transacciones, mantener operaciones breves y utilizar mecanismos de actualización adecuados para reducir conflictos.



## 8. Monitoreo de bases de datos



Se consultaron métricas de PostgreSQL y MongoDB para observar su actividad, conexiones, almacenamiento y comportamiento general.



### 8.1 Métricas de PostgreSQL



| Indicador | Resultado |

|---|---:|

| Conexiones observadas | 3 |

| Transacciones confirmadas | 298 |

| Transacciones revertidas | 4 |

| Deadlocks registrados | 1 |

| Tamaño de la base | 13 MB |



Se utilizó `pg_stat_activity` para identificar sesiones activas, sesiones inactivas y consultas en ejecución.



### 8.2 Métricas de MongoDB



| Indicador | Resultado |

|---|---:|

| Conexiones actuales | 11 |

| Conexiones disponibles | 99,893 |

| Conexiones rechazadas | 0 |

| Documentos almacenados | 50,001 |

| Tamaño de datos | 6.24 MB |

| Tamaño de índices | 1.47 MB |

| Memoria residente | 190 MB |



Los contadores operativos obtenidos mediante `serverStatus()` representan valores acumulados y no operaciones por segundo.



### 8.3 Tablero de monitoreo



Como parte de esta actividad se elaboró una maqueta documental de tablero de monitoreo con indicadores de rendimiento, actividad, almacenamiento y concurrencia.



Se incluyeron los tiempos de consulta, filas y documentos examinados, conexiones actuales, tamaño de las bases de datos y deadlocks registrados.



El tablero también incorpora la interpretación de los indicadores y un reporte de incidente de desempeño.



El documento complementario se encuentra en:



`04_Resultados/07_tablero_monitoreo.md`



La maqueta está basada en las mediciones obtenidas durante las pruebas y no representa un sistema automatizado de monitoreo en tiempo real.



### 8.4 Simulación de consulta lenta



Se ejecutó la instrucción `SELECT pg_sleep(30);` para simular una consulta de larga duración.



Mediante `pg_stat_activity` se identificó el proceso PID 548 en estado activo. Al momento de obtener la captura, llevaba aproximadamente 7.75 segundos de ejecución.



Esta prueba permitió comprobar que PostgreSQL proporciona información sobre las consultas activas y su duración.



**Evidencia:** `03_Evidencias/06_Monitoreo/05_simulacion_consulta_lenta_postgresql.png`



## 9. Propuesta de alertas operativas



Se diseñaron propuestas de alertas para identificar posibles problemas de rendimiento y disponibilidad.



| Alerta | Umbral | Duración | Severidad | Acción sugerida |

|---|---|---|---|---|

| Conexiones elevadas | Más del 80 % del límite configurado | 5 minutos | Alta | Revisar sesiones y límites de conexión |

| Consulta lenta | Más de 1000 ms | 30 segundos | Media | Revisar plan de ejecución e índices |

| Almacenamiento elevado | Más del 80 % del espacio utilizado | 5 minutos | Alta | Revisar crecimiento y capacidad |



También se documentaron alertas propuestas ante fallos de respaldo y falta de espacio de almacenamiento.



Estas alertas son propuestas académicas y no fueron configuradas como mecanismos automáticos dentro de los motores.



El detalle se encuentra en:



`04_Resultados/06_alertas_respaldos_almacenamiento.md`



## 10. Respaldos y restauraciones



Se realizaron respaldos de ambas bases de datos y posteriormente se comprobaron mediante restauraciones en bases de prueba.



### 10.1 Respaldo PostgreSQL



Se utilizó `pg_dump` para generar un respaldo en formato personalizado.



Archivo generado:



`respaldo_bdventas.dump`



Tamaño aproximado: 638 KB.



El archivo se copió a:



`03_Evidencias/07_Respaldos/respaldo_bdventas.dump`



### 10.2 Restauración PostgreSQL



Se creó la base de datos `bdventas_prueba` y se utilizó `pg_restore` para recuperar la información.



La consulta de verificación devolvió 50,000 registros en la tabla `ventas`.



**Evidencia:** `03_Evidencias/07_Respaldos/03_verificacion_restauracion_postgresql.png`



### 10.3 Respaldo MongoDB



Se utilizó `mongodump` para generar un respaldo en formato archive.



Archivo generado:



`respaldo_BDventas.archive`



Tamaño aproximado: 6.24 MB.



El archivo se guardó en:



`03_Evidencias/07_Respaldos/respaldo_BDventas.archive`



### 10.4 Restauración MongoDB



Se utilizó `mongorestore` para recuperar la información en la base de datos `BDventas_prueba`.



Resultados:



- 50,001 documentos restaurados entre las dos colecciones.

- 0 fallos reportados.

- 50,000 documentos verificados en la colección `Ventas`.

- Se comprobó también la restauración del documento de `PruebaContador`.



**Evidencia:** `03_Evidencias/07_Respaldos/04_restauracion_mongodb.png`



Los tamaños y ubicaciones de los archivos fueron comprobados. La duración y el código de salida de cada respaldo no quedaron registrados como métricas independientes.



## 11. Resultados generales



A partir de las pruebas realizadas se obtuvieron los siguientes resultados:



1. Se trabajó con 50,000 registros de ventas en ambos motores.

2. Se identificaron consultas que realizaban exploraciones completas de registros o documentos.

3. Se implementaron índices simples y compuestos para mejorar las consultas.

4. Se observó una mejora en los tiempos de ejecución después de la optimización.

5. Se realizaron agregaciones en MongoDB y se analizaron alternativas de modelado documental.

6. Se comprobó el comportamiento de PostgreSQL ante bloqueos y deadlocks.

7. Se verificó una actualización atómica mediante `$inc` en MongoDB.

8. Se obtuvieron métricas de conexiones, almacenamiento y actividad.

9. Se elaboró una maqueta documental de tablero de monitoreo y una propuesta de alertas.

10. Se generaron respaldos y se comprobó su restauración en bases de datos de prueba.



## 12. Conclusiones



El desarrollo de esta práctica permitió comprender la importancia del diagnóstico y la optimización en la administración de bases de datos.



Mediante las pruebas realizadas en PostgreSQL y MongoDB se comprobó que los índices pueden mejorar considerablemente el rendimiento de las consultas, especialmente cuando se trabaja con grandes cantidades de registros.



Las pruebas de concurrencia permitieron observar cómo PostgreSQL administra los bloqueos y detecta interbloqueos, mientras que MongoDB permitió comprobar la utilidad de las operaciones atómicas a nivel de documento.



Asimismo, las actividades de monitoreo facilitaron la identificación de conexiones, tiempos de respuesta, almacenamiento y consultas activas. La elaboración del tablero permitió organizar los resultados y establecer propuestas de alertas para posibles situaciones de riesgo.



Finalmente, los respaldos y las restauraciones demostraron la importancia de contar con mecanismos de recuperación de información y comprobar que los archivos generados puedan utilizarse correctamente.



En conclusión, las actividades permitieron aplicar procedimientos fundamentales de un administrador de bases de datos, relacionando el rendimiento, la disponibilidad, la integridad y la recuperación de la información.



## 13. Limitaciones del trabajo



- El monitoreo se realizó mediante consultas y comandos de diagnóstico, no mediante una plataforma automatizada.

- El tablero elaborado es una maqueta documental.

- Las alertas fueron diseñadas como propuestas y no quedaron configuradas automáticamente.

- Los tiempos de ejecución corresponden a mediciones puntuales del entorno de laboratorio.

- No se registraron por separado la duración y el código de salida de los respaldos.

- Las pruebas se realizaron en un entorno controlado con Docker y no representan necesariamente el comportamiento de un entorno de producción.



## 14. Estructura del repositorio



El repositorio contiene los siguientes elementos:



- `01_PostgreSQL/`: consultas y scripts de PostgreSQL.

- `02_MongoDB/`: consultas y scripts de MongoDB.

- `03_Evidencias/`: capturas de monitoreo, respaldos y restauraciones.

- `04_Resultados/`: documentos con los resultados de las pruebas, índices, agregaciones, monitoreo, alertas y tablero.

- `05_Informe_Final/`: informe final de la Unidad IV.

- `README.md`: descripción del proyecto, herramientas, instrucciones y resultados generales.



## 15. Referencias



- PostgreSQL Global Development Group. Documentación oficial de PostgreSQL. https://www.postgresql.org/docs/

- MongoDB, Inc. Documentación oficial de MongoDB. https://www.mongodb.com/docs/

- Guía práctica de la Unidad IV: Desempeño, optimización y monitoreo de bases de datos. Material proporcionado para la asignatura.


### 5.4 Comparaci�n experimental del costo de escritura

Para evaluar el impacto de los �ndices en las operaciones de escritura, se realizaron pruebas adicionales utilizando tablas y colecciones temporales dentro de las bases de datos de prueba.

**PostgreSQL**

Se insertaron 10,000 registros antes y despu�s de crear un �ndice compuesto sobre `idcliente` y `fecha_venta`.

| Condici�n | Registros | Tiempo |
|---|---:|---:|
| Sin �ndice adicional | 10,000 | 41.270 ms |
| Con �ndice compuesto | 10,000 | 53.360 ms |

El tiempo aument� 12.090 ms, equivalente aproximadamente a un 29.3%.

**MongoDB**

Se insertaron dos lotes distintos de 10,000 documentos en la colecci�n temporal `PruebaCostoEscritura`.

| Condici�n | Documentos | Tiempo |
|---|---:|---:|
| Sin �ndice adicional | 10,000 | 182 ms |
| Con �ndice compuesto | 10,000 | 172 ms |

En esta ejecuci�n se registr� una diferencia de 10 ms a favor de la segunda inserci�n. Este resultado no demuestra que el �ndice reduzca el costo de escritura, ya que los tiempos pueden variar por las condiciones de ejecuci�n.

**Interpretaci�n general**

Los �ndices representan un beneficio para las consultas de lectura, pero tambi�n requieren mantenimiento durante las escrituras. Las mediciones realizadas son experimentales, con una ejecuci�n por condici�n y lotes distintos en MongoDB, por lo que no constituyen una comparaci�n controlada. Se recomienda realizar varias repeticiones para obtener resultados m�s representativos.

