-- Creacion de la tabla particionada y agrupada

CREATE OR REPLACE TABLE shoppy.suministros_part
PARTITION BY fecha
CLUSTER BY id_proveedor AS

SELECT
    id_suministro,
    id_proveedor,
    id_pieza,
    cantidad,
    fecha
FROM shoppy.suministros;


-- Consulta sobre la tabla original

SELECT
    COUNT(*) AS lotes,
    SUM(cantidad) AS unidades
FROM shoppy.suministros
WHERE fecha >= DATE '2026-11-01'
    AND fecha < DATE '2026-12-01';


-- Consulta sobre la tabla particionada

SELECT
    COUNT(*) AS lotes,
    SUM(cantidad) AS unidades
FROM shoppy.suministros_part
WHERE fecha >= DATE '2026-11-01'
    AND fecha < DATE '2026-12-01';
    