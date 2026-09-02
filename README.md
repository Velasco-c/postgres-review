# postgres-review

Repositorio de práctica orientado al repaso y consolidación de conocimientos en PostgreSQL mediante ejercicios de definición de estructuras, manipulación de datos y consultas.

El contenido está organizado de acuerdo con las principales categorías del lenguaje SQL utilizadas durante el desarrollo de los ejercicios:

* DDL (Data Definition Language): definición y modificación de estructuras.
* DML (Data Manipulation Language): inserción y manipulación de información.
* DQL (Data Query Language): consulta, filtrado, agrupación y análisis de información.

El repositorio está planteado como un espacio de práctica ejecutable. Los scripts contienen directamente las implementaciones realizadas y mantienen una organización progresiva por categoría.

Para ampliar conceptos teóricos y consultar apuntes de referencia sobre PostgreSQL, puede consultarse la documentación de PostgreSQL en Apuntes-personal.

---

## Estructura

```text
postgres-review/
├── database/
│   ├── DDL/
│   │   ├── 01-review.sql
│   │   ├── 02-review.sql
│   │   ├── 03-review.sql
│   │   └── 04-review.sql
│   │
│   ├── DML/
│   │   ├── 01-review.sql
│   │   ├── 02-review.sql
│   │   ├── 03-review.sql
│   │   └── 04-review.sql
│   │
│   └── DQL/
│       ├── 01-review.sql
│       ├── 02-review.sql
│       ├── 03-review.sql
│       └── 04-review.sql
│
└── README.md
```

La estructura mantiene una separación directa entre definición, manipulación y consulta de datos. Cada categoría contiene ejercicios independientes, lo que permite incorporar nuevas prácticas sin modificar la organización existente.

---

## Organización de los ejercicios

### DDL

Los ejercicios de `database/DDL/` están orientados a la construcción y definición de estructuras de PostgreSQL.

| Ejercicio | Archivo         | Enfoque                                                |
| --------- | --------------- | ------------------------------------------------------ |
| DDL 01    | `01-review.sql` | Definición de estructuras y tipos de datos             |
| DDL 02    | `02-review.sql` | Modelado de entidades y restricciones                  |
| DDL 03    | `03-review.sql` | Definición de estructuras orientadas a datos de ventas |
| DDL 04    | `04-review.sql` | Definición y modificación de estructuras               |

### DML

Los ejercicios de `database/DML/` contienen datos utilizados como base para las prácticas posteriores.

| Ejercicio | Archivo         | Enfoque                                    |
| --------- | --------------- | ------------------------------------------ |
| DML 01    | `01-review.sql` | Población de datos de estudiantes          |
| DML 02    | `02-review.sql` | Población de autores y libros              |
| DML 03    | `03-review.sql` | Población de datos relacionados con ventas |
| DML 04    | `04-review.sql` | Manipulación y actualización de datos      |

Los datos de prueba permiten trabajar posteriormente sobre escenarios con suficiente volumen y variedad para aplicar filtros, agrupaciones, relaciones y operaciones de consulta.

### DQL

Los ejercicios de `database/DQL/` concentran la mayor variedad de operaciones de consulta del repositorio.

| Ejercicio | Archivo         | Enfoque                                                               |
| --------- | --------------- | --------------------------------------------------------------------- |
| DQL 01    | `01-review.sql` | Consultas, filtros, funciones, operaciones sobre datos y subconsultas |
| DQL 02    | `02-review.sql` | Relaciones entre tablas, agregaciones y agrupaciones                  |
| DQL 03    | `03-review.sql` | Funciones de ventana, particiones y CTE                               |
| DQL 04    | `04-review.sql` | Vistas, procedimientos almacenados y funciones                        |

El conjunto permite trabajar desde consultas básicas hasta operaciones de análisis relacional, procesamiento de resultados mediante funciones de ventana y CTE, y creación de objetos programables de PostgreSQL.

---

## Cobertura técnica

El repositorio reúne prácticas relacionadas con:

```text
PostgreSQL
│
├── Data Definition
│   ├── Tables
│   ├── Data Types
│   ├── Primary Keys
│   ├── Constraints
│   └── Relationships
│
├── Data Manipulation
│   ├── INSERT
│   ├── UPDATE
│   └── DELETE
│
└── Data Query
    ├── SELECT
    ├── WHERE
    ├── AND / OR
    ├── BETWEEN
    ├── ORDER BY
    ├── LIMIT
    ├── Aggregations
    ├── GROUP BY
    ├── HAVING
    ├── JOIN
    ├── Subqueries
    ├── String functions
    ├── Date / time operations
    ├── Window functions
    ├── CTE
    ├── Views
    ├── Stored procedures
    └── Functions
```

Entre las operaciones practicadas se encuentran también `EXTRACT`, `ILIKE`, `INTERVAL`, `CONCAT`, `ROW_NUMBER()`, `SUM() OVER()`, `PARTITION BY`, `WITH`, `CREATE VIEW`, `CREATE PROCEDURE` y `CREATE FUNCTION`.

---

## Metodología

Los ejercicios siguen una separación por responsabilidad:

```mermaid
flowchart TD
    A[DDL] --> B[Estructura de datos]
    B --> C[DML]
    C --> D[Datos de prueba]
    D --> E[DQL]
    E --> F[Consultas y análisis]
    F --> G[Vistas, funciones y procedimientos]
```

Esta organización permite construir primero la estructura necesaria, posteriormente disponer de datos sobre los cuales trabajar y finalmente realizar operaciones de consulta y análisis.

Cada archivo representa una unidad de práctica independiente y puede revisarse o ejecutarse sin necesidad de recorrer todo el repositorio.

---

## Resultados observados

Como resultado de la práctica se consolidaron diferentes niveles de trabajo sobre PostgreSQL:

* Construcción de tablas utilizando distintos tipos de datos.
* Definición de restricciones y relaciones.
* Preparación de conjuntos de datos para pruebas.
* Manipulación de registros mediante operaciones DML.
* Construcción de consultas con diferentes niveles de complejidad.
* Filtrado y ordenamiento de resultados.
* Agrupación y utilización de funciones agregadas.
* Consulta de información relacionada mediante `JOIN`.
* Resolución de consultas mediante subconsultas.
* Manipulación de información temporal.
* Uso de funciones de ventana para análisis sobre conjuntos de resultados.
* Utilización de `PARTITION BY` para segmentar resultados.
* Uso de CTE mediante `WITH` para estructurar consultas complejas.
* Creación de vistas para encapsular consultas reutilizables.
* Creación de procedimientos almacenados para ejecutar operaciones sobre datos.
* Creación de funciones para procesar y retornar resultados.

La progresión de los ejercicios permite pasar de operaciones fundamentales a consultas y objetos de base de datos con mayor capacidad de composición, reutilización y análisis.

---

## Ejecución

### Requisitos

* PostgreSQL instalado.
* Cliente `psql` o una herramienta compatible con PostgreSQL.
* Acceso a una instancia local o remota de PostgreSQL.

### Clonación

```bash
git clone https://github.com/Velasco-c/postgres-review.git
cd postgres-review
```

### Ejecución

Los scripts se encuentran organizados dentro de `database/`.

Se recomienda ejecutarlos respetando el orden conceptual:

```text
DDL → DML → DQL
```

Primero se crean las estructuras necesarias, después se cargan los datos y finalmente se ejecutan las consultas correspondientes.

La ejecución individual de cada archivo permite revisar los ejercicios de forma aislada.

---

## Criterio de organización

La estructura actual prioriza:

* Separación clara de responsabilidades.
* Facilidad de navegación.
* Bajo acoplamiento entre ejercicios.
* Incorporación sencilla de nuevas prácticas.
* Acceso directo a cada categoría.
* Mantenimiento reducido.

No se incorporan capas adicionales de documentación o recursos mientras no sean necesarias para el propósito actual del repositorio.

---

## Alcance actual

Actualmente el repositorio contiene:

| Métrica             | Valor |
| ------------------- | ----: |
| Categorías SQL      |     3 |
| Ejercicios DDL      |     4 |
| Ejercicios DML      |     4 |
| Ejercicios DQL      |     4 |
| Ejercicios totales  |    12 |
| Archivos SQL        |    12 |
| Repositorio público |    Sí |

El contenido está orientado exclusivamente a la práctica y revisión de PostgreSQL. La incorporación de nuevos ejercicios puede realizarse manteniendo la misma convención de organización.

---

## Relación con documentación de referencia

Los ejercicios se mantienen enfocados en la implementación práctica. Para conceptos, definiciones y material de referencia sobre PostgreSQL, puede consultarse la carpeta correspondiente:

**Apuntes de PostgreSQL — Apuntes-personal**

---

## Autor

Carlos Velasco

Repositorio público de práctica y revisión de PostgreSQL.
