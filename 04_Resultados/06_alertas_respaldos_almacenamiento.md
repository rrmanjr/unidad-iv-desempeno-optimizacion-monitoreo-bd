# 06. Alertas de respaldos y almacenamiento

## 1. Alerta por fallo en respaldos

- Indicador: resultado de la ejecución del respaldo.
- Condición: el proceso de respaldo termina con error o no genera el archivo esperado.
- Duración: revisión inmediata al finalizar cada respaldo.
- Severidad: Alta.
- Acción recomendada: revisar los registros del proceso, comprobar el espacio disponible, verificar permisos y volver a ejecutar el respaldo.

## 2. Alerta por falta de espacio

- Indicador: porcentaje de espacio utilizado en el almacenamiento.
- Condición: espacio utilizado igual o superior al 80%.
- Duración: condición sostenida durante 5 minutos.
- Severidad: Alta.
- Acción recomendada: revisar el crecimiento de las bases de datos y los archivos de respaldo, eliminar archivos temporales innecesarios y ampliar el almacenamiento cuando sea necesario.

## 3. Alerta por consultas lentas

- Indicador: duración de ejecución de las consultas.
- Condición: una consulta supera los 5 segundos de ejecución.
- Duración: condición detectada durante la ejecución de la consulta.
- Severidad: Media.
- Acción recomendada: identificar la consulta mediante las herramientas de monitoreo, revisar su plan de ejecución y evaluar la creación o modificación de índices.

## 4. Consideraciones

Estas alertas son propuestas de monitoreo para la práctica. No se encuentran configuradas como alertas automáticas en los motores de bases de datos.

## 5. Evidencia de respaldos y restauraciones

Se generaron respaldos de PostgreSQL y MongoDB y se copiaron a la carpeta de evidencias.

- PostgreSQL: respaldo_bdventas.dump.
- MongoDB: respaldo_BDventas.archive.

Se realizaron restauraciones en bases de prueba independientes:

- PostgreSQL: bdventas_prueba, con 50,000 registros en la tabla ventas.
- MongoDB: BDventas_prueba, con 50,000 documentos en Ventas y 1 documento en PruebaContador.

Las restauraciones finalizaron sin errores y se verificó la recuperación de los datos.

## 6. Registro de ejecución de respaldos

| Motor | Fecha de ejecución | Duración | Código de salida | Tamaño | Ubicación |
|---|---|---|---|---:|---|
| PostgreSQL | No registrada | No registrada | No registrado | 652,844 bytes | 03_Evidencias/07_Respaldos/respaldo_bdventas.dump |
| MongoDB | No registrada | No registrada | No registrado | 6,244,195 bytes | 03_Evidencias/07_Respaldos/respaldo_BDventas.archive |

Nota: la fecha, duración y código de salida no quedaron registrados durante la ejecución original de los respaldos.
