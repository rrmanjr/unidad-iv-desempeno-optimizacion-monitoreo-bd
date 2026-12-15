\# 07. TABLERO DE MONITOREO DE BASES DE DATOS



\## 1. Objetivo



Diseñar una maqueta de tablero de monitoreo para visualizar el estado y el rendimiento de PostgreSQL y MongoDB, utilizando las métricas obtenidas durante las pruebas de la Unidad IV.



El tablero permite identificar el comportamiento de las bases de datos, observar tiempos de respuesta, revisar conexiones, analizar el almacenamiento y detectar posibles problemas de desempeño.



\*\*Nota:\*\* Este tablero es una representación documental basada en mediciones realizadas durante las pruebas. No corresponde a una herramienta de monitoreo automatizada ni a una medición en tiempo real.



\## 2. Indicadores de monitoreo



| N.º | Indicador | Motor | Valor registrado | Unidad |

|---|---|---|---:|---|

| 1 | Tiempo de consulta optimizada por cliente y fecha | PostgreSQL | 0.085 | ms |

| 2 | Filas examinadas en consulta sin índice por cliente | PostgreSQL | 50,000 | filas |

| 3 | Conexiones actuales | PostgreSQL | 3 | conexiones |

| 4 | Tamaño de la base de datos | PostgreSQL | 13 | MB |

| 5 | Tiempo de consulta optimizada por cliente y fecha | MongoDB | 1 | ms |

| 6 | Documentos examinados en consulta sin índice por cliente | MongoDB | 50,000 | documentos |

| 7 | Conexiones actuales | MongoDB | 11 | conexiones |

| 8 | Tamaño de los datos de la base | MongoDB | 6.24 | MB |

| 9 | Bloqueos por interbloqueo detectados | PostgreSQL | 1 | deadlock |

| 10 | Documentos almacenados en la colección Ventas | MongoDB | 50,000 | documentos |



\## 3. Interpretación de los indicadores



\- \*\*Tiempo de consulta:\*\* después de crear el índice compuesto, PostgreSQL registró 0.085 ms y MongoDB 1 ms en las consultas optimizadas. Los tiempos corresponden a pruebas puntuales y no representan promedios.

\- \*\*Filas y documentos examinados:\*\* las consultas iniciales sin índices examinaron 50,000 registros, lo que evidenció la necesidad de optimizar las búsquedas.

\- \*\*Conexiones:\*\* PostgreSQL registró 3 conexiones y MongoDB 11 conexiones durante las consultas de monitoreo.

\- \*\*Almacenamiento:\*\* PostgreSQL ocupó aproximadamente 13 MB y MongoDB registró 6.24 MB de tamaño de datos.

\- \*\*Deadlocks:\*\* PostgreSQL registró un interbloqueo durante la prueba controlada de concurrencia, lo que permitió comprobar el mecanismo de detección del motor.

\- \*\*Volumen de datos:\*\* ambas bases de datos trabajaron con 50,000 ventas para realizar las pruebas de desempeño y optimización.



\## 4. Representación del tablero



El tablero se organiza en cuatro áreas:



1\. \*\*Rendimiento:\*\* tiempos de respuesta de consultas antes y después de la optimización.

2\. \*\*Actividad:\*\* conexiones y consultas activas en los motores.

3\. \*\*Almacenamiento:\*\* tamaño de las bases de datos y volumen de registros.

4\. \*\*Concurrencia:\*\* bloqueos y deadlocks detectados durante las pruebas.



\## 5. Reporte de incidente de desempeño



\*\*Incidente:\*\* Consulta de larga duración en PostgreSQL.



\*\*Motor:\*\* PostgreSQL 16.



\*\*Procedimiento realizado:\*\* Se ejecutó la instrucción `SELECT pg\_sleep(30);` para simular una consulta de larga duración. Posteriormente, se consultó la vista `pg\_stat\_activity` desde otra sesión para identificar la actividad.



\*\*Evidencia observada:\*\* Se identificó el proceso PID 548 con la consulta `SELECT pg\_sleep(30);` en estado activo. Al momento de obtener la captura, llevaba aproximadamente 7.75 segundos de ejecución.



\*\*Diagnóstico:\*\* La consulta permanecía activa durante la simulación. La vista `pg\_stat\_activity` permitió identificar el proceso, su estado y el tiempo transcurrido.



\*\*Acción realizada:\*\* Se monitoreó la consulta desde una segunda sesión, sin modificar los datos de la tabla de ventas.



\*\*Resultado:\*\* Se comprobó que PostgreSQL permite identificar consultas activas y revisar su duración mediante sus vistas estadísticas.



\*\*Evidencia:\*\* `03\_Evidencias/06\_Monitoreo/05\_simulacion\_consulta\_lenta\_postgresql.png`



\## 6. Conclusión



El diseño del tablero permitió organizar las principales métricas obtenidas durante las pruebas de PostgreSQL y MongoDB. Los indicadores muestran la importancia de monitorear los tiempos de respuesta, las conexiones, el almacenamiento, el volumen de registros y los problemas de concurrencia.



Las pruebas demostraron que el uso de índices adecuados puede reducir considerablemente el tiempo de ejecución y la cantidad de registros examinados. Asimismo, la consulta simulada permitió comprobar la utilidad de las herramientas de diagnóstico de PostgreSQL.



El tablero se presenta como una maqueta académica basada en resultados reales recopilados durante la práctica. La recolección automática de métricas y la configuración de alertas quedan fuera de la implementación realizada.

