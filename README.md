# Team Challenge 02 — SQL Murder Mystery y Shoppy

**Data Science con IA | The Bridge | Sprint 06**

## 1. Descripción del proyecto

Este proyecto tiene como objetivo aplicar los conocimientos adquiridos sobre bases de datos relacionales, consultas SQL, modelado de datos y análisis de información mediante SQLite y Google BigQuery.

El trabajo se ha desarrollado individualmente y se divide en tres partes principales.

## 2. Objetivos

- Aplicar consultas SQL para resolver problemas.
- Diseñar una base de datos relacional normalizada.
- Generar datos sintéticos mediante Python y Faker.
- Implementar controles de calidad e integridad.
- Construir un entorno de análisis en BigQuery.
- Analizar información mediante vistas y consultas de negocio.
- Optimizar el procesamiento de datos.
- Utilizar Git y GitHub para gestionar el desarrollo.

## 3. Desarrollo del proyecto

### Parte I. SQL Murder Mystery

Resolución de un caso ficticio mediante la investigación de una base de datos SQLite.

Se han utilizado filtros, relaciones entre tablas, JOINs, subconsultas y funciones de agregación para identificar a los responsables del crimen.

Archivo: `01_Murder_Mystery.ipynb`.

### Parte II. Modelo de datos de Shoppy

Diseño e implementación de una base de datos relacional para gestionar los proveedores, las piezas, las categorías y los suministros de una empresa ficticia.

Se ha desarrollado:

- Diagrama entidad-relación.
- Esquema SQL con claves primarias y foráneas.
- Generación de datos sintéticos reproducibles.
- Normalización de la base de datos.
- Tests de calidad.
- Consultas de análisis.
- Creación y análisis de índices.

![Modelo entidad-relación de Shoppy](docs/modelo_shoppy.png)

Archivo: `02_Modelo_Shoppy.ipynb`.

### Parte III. Shoppy en BigQuery

Implementación de un data warehouse en Google BigQuery a partir de la base de datos de Shoppy.

Se han creado cuatro tablas, tres vistas de negocio y cinco consultas de análisis, además de realizar controles de calidad y estimaciones de los datos procesados.

También se han realizado los dos ejercicios voluntarios:

- Resolución de Murder Mystery en BigQuery.
- Optimización mediante particionado y clustering.

Archivo: `03_Shoppy_BigQuery.ipynb`.

## 4. Tecnologías utilizadas

- Python 3.13
- SQL
- SQLite
- Google BigQuery
- Pandas
- Faker
- Jupyter Notebook
- Visual Studio Code
- Git y GitHub
- uv

## 5. Estructura del repositorio

```text
tc-sql-shoppy/
├── data/
│   ├── shoppy.db
│   └── sql-murder-mystery.db
├── docs/
│   ├── modelo_shoppy.png
│   └── bigquery_accesos.md
├── img/
├── sql/
│   ├── 01_esquema.sql
│   ├── 02_tests_calidad.sql
│   └── bigquery/
│       ├── 01_tablas.sql
│       ├── 02_vistas.sql
│       ├── 03_consultas.sql
│       ├── 04_tests_calidad.sql
│       ├── 05_murder_mystery.sql
│       └── 06_particionado.sql
├── 01_Murder_Mystery.ipynb
├── 02_Modelo_Shoppy.ipynb
├── 03_Shoppy_BigQuery.ipynb
├── generar_datos.py
├── guia_tc_sql.html
├── AI_LOG.md
├── README.md
├── pyproject.toml
└── uv.lock
```

## 6. Instalación y reproducción

Es necesario disponer de Git y uv.

Clonar el repositorio:

```bash
git clone https://github.com/200220002andrea-collab/tc-sql-shoppy.git
cd tc-sql-shoppy
```

Instalar las dependencias:

```bash
uv sync --python 3.13
```

Generar la base de datos de Shoppy:

```bash
uv run python generar_datos.py
```

Abrir el proyecto en Visual Studio Code y seleccionar el entorno virtual `.venv` como kernel de Python.

Ejecutar los notebooks en el siguiente orden:

1. `01_Murder_Mystery.ipynb`
2. `02_Modelo_Shoppy.ipynb`
3. `03_Shoppy_BigQuery.ipynb`

Para reproducir la Parte III desde cero, es necesario disponer de un proyecto propio de BigQuery, crear previamente el dataset shoppy en la región EU y modificar la variable PROYECTO del notebook.

La ejecución completa recrea tablas y carga datos, por lo que requiere permisos de escritura. Para revisar el proyecto original mediante consultas de lectura no es necesario recrear las tablas.

## 7. Configuración de BigQuery

| Parámetro | Configuración |
|---|---|
| ID del proyecto | shoppy-tc-andrea |
| Dataset principal | shoppy |
| Ubicación | EU |
| Modalidad | BigQuery Sandbox |
| Autenticación | Cuenta de usuario de Google |

Los permisos del profesorado se han concedido correctamente el 14 de diciembre de 2026 mediante los roles BigQuery Data Viewer y BigQuery Job User.

Las credenciales de autenticación no se incluyen en el repositorio.

## 8. Resultados obtenidos

### Base de datos de Shoppy

| Tabla | Número de registros |
|---|---:|
| Categorías | 6 |
| Proveedores | 30 |
| Piezas | 100 |
| Suministros | 3000 |
| TOTAL | 3136 |

### Controles de calidad

- SQLite: 12 tests superados.
- BigQuery: 11 tests superados.
- Errores de calidad detectados: 0.
- Diferencias en el número de registros: 0.
- Total de unidades suministradas: 767665.

### Vistas de negocio

| Vista | Registros |
|---|---:|
| Detalle de suministros | 3000 |
| Resumen mensual por proveedor | 671 |
| Riesgo de proveedor único | 20 |

### Optimización de consultas

| Tabla | MB procesados estimados |
|---|---:|
| Original | 0,048 |
| Particionada | 0,003 |

La consulta sobre la tabla particionada presenta una reducción estimada del 93,75 % en los datos procesados, manteniendo los mismos resultados que la consulta original.

## 9. Gestión del proyecto

El desarrollo se ha organizado mediante GitHub utilizando:

- Issues.
- Ramas de desarrollo.
- Commits descriptivos.
- Pull Requests.
- Tablero Kanban.
- Milestone de entrega.

Tablero del proyecto:

https://github.com/users/200220002andrea-collab/projects/1/views/1

Al tratarse de un desarrollo individual, la revisión entre integrantes no se ha podido realizar. La adaptación del procedimiento de trabajo en equipo queda pendiente de confirmación por el profesorado.

## 10. Uso de inteligencia artificial

Se ha utilizado ChatGPT como herramienta de apoyo para el desarrollo, la generación de código, la resolución de errores y la comprensión de conceptos.

El detalle de su utilización se recoge en el archivo [AI_LOG.md](AI_LOG.md).

## 11. Conclusiones

El proyecto permite comprender el proceso completo de trabajo con bases de datos, desde la investigación mediante consultas SQL hasta el diseño de un modelo relacional y su posterior traslado a un entorno de análisis en la nube.

La comparación entre SQLite y BigQuery permite identificar las diferencias entre una base de datos orientada a operaciones y un sistema destinado al análisis de información.

Asimismo, los controles de calidad y las técnicas de optimización muestran la importancia de garantizar la integridad de los datos y la eficiencia de las consultas.

## 12. Autora

Andrea Ortiz Álvarez

Bootcamp Data Science con IA — The Bridge
