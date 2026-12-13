# AI_LOG · Team Challenge SQL (Murder Mystery y Shoppy)

Este registro no cuenta para la nota. Sirve para ver dónde vais solos y dónde os apoyáis. Si no habéis usado IA en una parte, dejad el nivel en 0: también es un dato útil.

**Grupo (individual):** (Andrea)

**Herramientas usadas:** (ChatGPT)

> El repositorio es público: no pongáis datos personales, IDs de proyecto ni contraseñas en los prompts que copiéis aquí.

## Resumen por parte

Niveles: **0** sin IA · **1** consulta puntual, el trabajo es nuestro · **2** la IA escribe partes y las adaptamos · **3** casi todo lo escribe la IA

| Parte | Quién la ha llevado | Nivel de IA (0-3) | Nº de prompts | ¿Lo podrías repetir sin IA? |
|---|---|---|---|---|
| I · Murder Mystery | Andrea | 2 | No contabilizado | En parte |
| II · Diseño del modelo | Andrea | 2 | No contabilizado | En parte |
| II · Esquema SQL | Andrea | 2 | No contabilizado | En parte |
| II · Datos sintéticos y tests | Andrea | 2 | No contabilizado | En parte |
| III · BigQuery | Andrea | 2 | No contabilizado | En parte |
El número exacto de prompts no se ha contabilizado, debido a que la asistencia se ha desarrollado mediante una conversación continuada, incluyendo consultas, capturas de pantalla, explicaciones y resolución de errores.

## Registro de prompts

### Parte I · Murder Mystery

- **Objetivo:** Resolver el caso de Murder Mystery mediante SQL, aplicando los conocimientos adquiridos durante el curso.

- **Uso de IA:** He utilizado ChatGPT como herramienta de apoyo para estructurar la investigación, desarrollar las consultas SQL y comprender el funcionamiento de determinadas instrucciones.

- **Trabajo personal:** Organización del proyecto, gestión del repositorio, implementación de las consultas en el notebook, ejecución y revisión de los resultados.

- **Comprobación:** Ejecución de las consultas y validación de los dos culpables mediante la función proporcionada por el profesor.

- **Decisión propia:** Completar tanto los ejercicios obligatorios como los voluntarios para ampliar mis conocimientos de SQL.

### Parte X · Prompt 1

- **Objetivo:** qué queríais resolver.
- **Prompt:** copiadlo tal cual.
- **Respuesta relevante:** la parte que usasteis, resumida.
- **Cambios:** qué modificasteis y por qué.
- **Comprobación:** cómo verificasteis que funcionaba (un test de calidad, un cálculo a mano, el coste en BigQuery…).
- **Decisión propia:** qué decidisteis vosotros.

### Parte II · Diseño del modelo

- **Objetivo:** Diseñar una base de datos relacional para gestionar los suministros de Shoppy.
- **Uso de IA:** Apoyo en la estructura del modelo, la normalización y la definición de las relaciones entre las entidades.
- **Trabajo personal:** Creación del diagrama mediante dbdiagram.io e incorporación al notebook.
- **Comprobación:** Revisión de las entidades, claves primarias, claves foráneas y cardinalidades.

### Parte II · Esquema SQL

- **Objetivo:** Construir las tablas de la base de datos mediante SQLite.
- **Uso de IA:** Apoyo en la elaboración del código SQL y en la comprensión de las restricciones de integridad.
- **Trabajo personal:** Creación de los archivos, implementación del esquema y ejecución desde Visual Studio Code.
- **Comprobación:** Generación de la base de datos y ejecución de las consultas.

### Parte II · Datos sintéticos y tests de calidad

- **Objetivo:** Generar datos ficticios coherentes y comprobar su calidad.
- **Uso de IA:** Apoyo en la elaboración del script de Python con Faker, las consultas SQL y los tests de calidad.
- **Trabajo personal:** Implementación y ejecución del código, revisión de resultados y corrección de los problemas detectados.
- **Comprobación:** Los doce tests de calidad devuelven cero errores. También se ha comprobado el funcionamiento de los índices.
- **Decisión propia:** Completar los ejercicios voluntarios para ampliar los conocimientos sobre bases de datos.
### Parte III · Configuración de BigQuery

- **Objetivo:** Configurar un entorno de análisis de datos en Google BigQuery.
- **Uso de IA:** Orientación paso a paso para crear el proyecto, configurar el dataset, instalar las dependencias y establecer la conexión desde Python.
- **Trabajo personal:** Configuración del proyecto, autenticación y ejecución del notebook.
- **Comprobación:** Conexión correcta con BigQuery en la región EU.

### Parte III · Tablas, vistas y consultas

- **Objetivo:** Trasladar la base de datos de Shoppy a BigQuery y desarrollar consultas de negocio.
- **Uso de IA:** Generación de gran parte del código SQL y Python, explicación de las consultas y ayuda en la interpretación de resultados.
- **Trabajo personal:** Creación de los archivos, implementación del código, ejecución de las consultas y comprobación de los resultados.
- **Comprobación:** Cuatro tablas, tres vistas, cinco consultas de negocio y once tests de calidad sin incidencias.

### Parte III · Ejercicios voluntarios

- **Objetivo:** Ampliar el trabajo mediante Murder Mystery en BigQuery y técnicas de optimización.
- **Uso de IA:** Generación de consultas SQL, explicación del particionado y clustering y apoyo en la comparación de costes.
- **Trabajo personal:** Implementación y ejecución de los ejercicios y revisión de las salidas obtenidas.
- **Comprobación:** Identificación de los responsables del caso ficticio y reducción estimada del 93,75 % de los datos procesados en la consulta sobre la tabla particionada.

### Documentación y gestión del proyecto

- **Uso de IA:** Apoyo en la redacción del README, organización del repositorio, gestión de ramas, commits, Pull Requests y resolución de problemas técnicos.
- **Trabajo personal:** Ejecución de los comandos y gestión de los archivos y del repositorio.

### Balance del uso de inteligencia artificial

Se ha utilizado ChatGPT como herramienta de aprendizaje y asistencia durante las tres partes del proyecto, incluyendo la generación de código y la resolución de problemas técnicos.

La asistencia ha sido amplia, especialmente en la elaboración del código SQL y Python. El trabajo de implementación, configuración y ejecución se ha realizado desde el entorno de desarrollo local, comprobando los resultados obtenidos.

El uso de IA ha permitido avanzar en la comprensión de las bases de datos relacionales, las consultas SQL, los controles de calidad y los entornos de análisis en la nube.
