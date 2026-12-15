# Agregaciones y modelado de documentos en MongoDB

## 1. Agregación por cliente

Se ejecutó una agregación sobre la colección Ventas para identificar los 10 clientes con mayor importe acumulado.

Se utilizaron las etapas:
- `$group`: agrupar las ventas por identificador de cliente.
- `$sum`: calcular el número de ventas y el importe total.
- `$avg`: calcular el importe promedio.
- `$sort`: ordenar por importe total descendente.
- `$limit`: mostrar los primeros 10 clientes.

### Resultados obtenidos

| Cliente | Total de ventas | Importe total | Importe promedio |
|---:|---:|---:|---:|
| 1624 | 40 | 360496.41 | 9012.41 |
| 1376 | 37 | 338881.02 | 9158.95 |
| 1882 | 41 | 333580.04 | 8136.10 |
| 1191 | 37 | 332805.59 | 8994.75 |
| 1015 | 39 | 332261.43 | 8519.52 |
| 189 | 35 | 312684.73 | 8933.85 |
| 1358 | 38 | 311151.12 | 8188.19 |
| 195 | 37 | 309471.90 | 8364.11 |
| 1328 | 37 | 309463.03 | 8363.87 |
| 35 | 34 | 308420.57 | 9071.19 |

## 2. Estructura del documento actual

La colección Ventas utiliza un modelo referenciado mediante el campo `idcliente`.

Ejemplo real obtenido:

- id: 1754
- idcliente: 1624
- fecha_venta: 2026-07-17
- importe: 13639.74
- estado: Pagada
- ciudad: Guasave

Los datos personales del cliente no están incluidos en este documento.

## 3. Prueba del modelo referenciado

Se ejecutó una operación `$lookup` para relacionar la colección Ventas con Clientes, utilizando `idcliente` como campo local y externo.

Resultado observado:

`datosCliente: []`

La consulta devolvió tres ventas del cliente 1624, pero no encontró documentos coincidentes en la colección relacionada. Por ello, el arreglo datosCliente quedó vacío.

Esta prueba demuestra el funcionamiento de `$lookup` y la necesidad de contar con documentos relacionados para recuperar información del cliente.

## 4. Modelo desnormalizado propuesto

En un modelo desnormalizado, los datos del cliente se incorporarían directamente al documento de venta.

Ejemplo ilustrativo:

{
    id: 1754,
    cliente: {
        idcliente: 1624,
        nombre: "Cliente de ejemplo",
        correo: "cliente@ejemplo.com"
    },
    fecha_venta: "2026-07-17",
    importe: 13639.74,
    estado: "Pagada",
    ciudad: "Guasave"
}

Los datos personales del ejemplo son ficticios y no corresponden a información recuperada de la base de datos.

## 5. Comparación de modelos

### Modelo referenciado
- Evita repetir los datos del cliente en cada venta.
- Facilita mantener la información del cliente en un solo lugar.
- Requiere `$lookup` cuando se necesita consultar información de ambas colecciones.
- Puede implicar operaciones adicionales de consulta.

### Modelo desnormalizado
- Permite recuperar la información de la venta y del cliente en un mismo documento.
- Puede mejorar la lectura cuando los datos embebidos se consultan frecuentemente.
- Duplica información cuando un cliente tiene varias ventas.
- Puede generar inconsistencias si los datos del cliente cambian y no se actualizan todas las copias.

## 6. Conclusión

El modelo referenciado resulta conveniente cuando se busca evitar duplicidad y mantener centralizados los datos de los clientes. El modelo desnormalizado puede ser conveniente cuando se prioriza la lectura rápida y se requiere consultar frecuentemente información relacionada en un solo documento.

La elección depende de las consultas más frecuentes, la actualización de los datos y el equilibrio entre rendimiento y consistencia.
