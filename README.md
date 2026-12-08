# RetailPro — Módulo 4: Consultas SQL de Negocio (`Ventas_Tech_DB`)

## Descripción del proyecto
Este entregable corresponde a la **Pre-entrega 4 (Módulo 4)** de Data Analytics para **RetailPro**. Incluye el script `m4_consultas_negocio.sql` con consultas analíticas sobre la base de datos **`Ventas_Tech_DB`** (tabla `ventas`) para responder preguntas comerciales sobre facturación mensual, ranking de productos, clientes recurrentes y comparativa frente al promedio de facturación por producto, cerrando con 3 hallazgos clave de negocio.

## Estructura del repositorio
- `RetailPro/m4_consultas_negocio.sql`: script con las 4 consultas SQL solicitadas y el bloque final de 3 hallazgos de negocio.
- `RetailPro/README.md`: documentación general, instrucciones de ejecución y trazabilidad de evidencias.
- `RetailPro/evidencias/`: capturas de pantalla y/o resultados de ejecución de las consultas en SQL.

## Instrucciones de ejecución
1. Abrí **SQL Server Management Studio (SSMS)** (o tu cliente SQL compatible con T-SQL) y conectate a tu instancia local (`SQLEXPRESS` / servidor configurado).
2. Verificá que exista la base de datos **`Ventas_Tech_DB`** creada en el Módulo 3 y que contenga la tabla `ventas` con los campos `id_cliente`, `id_producto`, `cantidad`, `precio_unitario` y `fecha_venta`.
3. Abrí el archivo `RetailPro/m4_consultas_negocio.sql`.
4. Ejecutá el script completo (o seleccioná y ejecutá cada consulta por separado) y revisá los resultados devueltos en la grilla de salida.

## Evidencias y trazabilidad por criterio de rúbrica
- **Consulta 1 — Resumen ejecutivo mensual:** calcula `mes` (`MONTH(fecha_venta)`), `total_facturado`, `cantidad_pedidos` y `ticket_promedio` sobre `ventas`. *(Evidencia: `evidencias/consulta_1.png`)*
- **Consulta 2 — Ranking de productos (Top 5):** obtiene los 5 `id_producto` con mayor `total_facturado` junto con `unidades_vendidas`, usando `TOP 5`, `GROUP BY id_producto` y `ORDER BY total_facturado DESC`. *(Evidencia: `evidencias/consulta_2.png`)*
- **Consulta 3 — Clientes recurrentes:** identifica clientes con más de un pedido (`HAVING COUNT(*) > 1`) y muestra `cantidad_pedidos` y `total_gastado`. *(Evidencia: `evidencias/consulta_3.png`)*
- **Consulta 4 — Productos por encima/por debajo del promedio:** calcula la facturación total por producto mediante `WITH` y subconsulta con `AVG(...)`, etiquetando con `CASE WHEN` (`'Por encima'` / `'Por debajo'`). *(Evidencia: `evidencias/consulta_4.png`)*
- **Bloque final de hallazgos:** al cierre de `m4_consultas_negocio.sql` se documentan 3 hallazgos concretos derivados de los resultados obtenidos sobre `Ventas_Tech_DB`.
