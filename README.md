# Retail Process Analytics | SQL Server

Proyecto práctico desarrollado en **SQL Server** para aplicar conocimientos de modelado de datos, consultas SQL y análisis de procesos sobre un escenario ficticio de operación retail.

El proyecto simula la gestión de pedidos desde su registro hasta el despacho, permitiendo analizar información comercial y operacional, medir indicadores de desempeño y aplicar controles de calidad de datos.

> **Nota:** Los datos utilizados son completamente ficticios y este proyecto fue desarrollado con fines de aprendizaje y portafolio profesional.

---

## 🎯 Objetivo

Diseñar una base de datos relacional que permita representar y analizar un proceso simplificado de gestión de pedidos retail, transformando datos operacionales en información útil para el seguimiento de procesos y la toma de decisiones.

---

## 🗂️ Modelo de datos

La solución utiliza cinco tablas principales:

- **Clientes:** información básica de clientes.
- **Productos:** catálogo, categoría y precio de productos.
- **CentrosDistribucion:** centros responsables del procesamiento de pedidos.
- **Pedidos:** registro, estado y fechas asociadas al ciclo del pedido.
- **DetallePedido:** productos, cantidades y precios asociados a cada pedido.

Relación general:

Clientes → Pedidos → DetallePedido → Productos  
CentrosDistribucion → Pedidos

El modelo utiliza claves primarias y foráneas para mantener la integridad referencial.

---

## 📊 Análisis realizados

A partir de los datos ficticios se desarrollaron consultas para analizar:

- Volumen total de pedidos.
- Distribución de pedidos por estado.
- Venta total y ticket promedio.
- Pedidos y venta por Centro de Distribución.
- Venta por categoría.
- Unidades vendidas por producto.
- Tiempos de procesamiento.
- Cumplimiento de fechas comprometidas.
- Porcentaje de pedidos despachados a tiempo (OTP).

### Resultados del escenario de prueba

| Indicador | Resultado |
|---|---:|
| Pedidos analizados | 6 |
| Venta total | $355.880 |
| Ticket promedio | $59.313,33 |
| Pedidos despachados | 3 |
| Pedidos despachados a tiempo | 2 |
| Cumplimiento OTP | 66,67 % |

---

## 🔎 Calidad de datos y controles

Se implementaron controles SQL orientados a detectar inconsistencias como:

- Clientes sin email.
- Productos con precios inválidos.
- Cantidades iguales o menores a cero.
- Estados de pedidos no permitidos.
- Pedidos despachados sin fecha de despacho.
- Inconsistencias entre fechas del proceso.

Además, se incorporaron restricciones `CHECK` como controles preventivos para impedir el ingreso de determinados datos que incumplen las reglas definidas.

---

## 🛠️ Conocimientos SQL aplicados

Durante el desarrollo se utilizaron:

- `CREATE DATABASE`
- `CREATE TABLE`
- `PRIMARY KEY` y `FOREIGN KEY`
- `INSERT` y `UPDATE`
- `SELECT`, `WHERE` y `ORDER BY`
- `DISTINCT`, `TOP`, `IN`, `BETWEEN` y `LIKE`
- `INNER JOIN`
- `COUNT`, `SUM` y `AVG`
- `GROUP BY`
- Subconsultas
- `CASE`
- `DATEDIFF`
- `UNION ALL`
- Restricciones `CHECK`
- Vistas (`VIEW`)
- Procedimientos almacenados parametrizados (`STORED PROCEDURE`)

---

## 📁 Estructura del proyecto

```text
database/
├── 01_create_database.sql
├── 02_create_tables.sql
├── 03_insert_data.sql
├── 04_basic_queries.sql
├── 05_join_queries.sql
├── 06_kpi_analysis.sql
├── 07_process_performance.sql
├── 08_data_quality_checks.sql
├── 09_data_constraints.sql
├── 10_views.sql
└── 11_stored_procedures.sql
