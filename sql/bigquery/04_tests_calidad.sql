-- TEST 1: Categorias duplicadas

SELECT id_categoria, COUNT(*) AS repeticiones
FROM shoppy.categorias
GROUP BY id_categoria
HAVING COUNT(*) > 1;


-- TEST 2: Proveedores duplicados

SELECT id_proveedor, COUNT(*) AS repeticiones
FROM shoppy.proveedores
GROUP BY id_proveedor
HAVING COUNT(*) > 1;


-- TEST 3: Piezas duplicadas

SELECT id_pieza, COUNT(*) AS repeticiones
FROM shoppy.piezas
GROUP BY id_pieza
HAVING COUNT(*) > 1;


-- TEST 4: Suministros duplicados

SELECT id_suministro, COUNT(*) AS repeticiones
FROM shoppy.suministros
GROUP BY id_suministro
HAVING COUNT(*) > 1;


-- TEST 5: Categorias inexistentes

SELECT id_categoria
FROM shoppy.piezas

EXCEPT DISTINCT

SELECT id_categoria
FROM shoppy.categorias;


-- TEST 6: Proveedores inexistentes

SELECT id_proveedor
FROM shoppy.suministros

EXCEPT DISTINCT

SELECT id_proveedor
FROM shoppy.proveedores;


-- TEST 7: Piezas inexistentes

SELECT id_pieza
FROM shoppy.suministros

EXCEPT DISTINCT

SELECT id_pieza
FROM shoppy.piezas;


-- TEST 8: Cantidades incorrectas

SELECT id_suministro, cantidad
FROM shoppy.suministros
WHERE cantidad <= 0;


-- TEST 9: Precios incorrectos

SELECT id_pieza, precio
FROM shoppy.piezas
WHERE precio < 0;


-- TEST 10: Fechas futuras

SELECT id_suministro, fecha
FROM shoppy.suministros
WHERE fecha > CURRENT_DATE();


-- TEST 11: Cuadre con los registros de SQLite

WITH recuento AS (

    SELECT
        'categorias' AS tabla,
        6 AS filas_sqlite,
        COUNT(*) AS filas_bigquery
    FROM shoppy.categorias

    UNION ALL

    SELECT 'proveedores', 30, COUNT(*)
    FROM shoppy.proveedores

    UNION ALL

    SELECT 'piezas', 100, COUNT(*)
    FROM shoppy.piezas

    UNION ALL

    SELECT 'suministros', 3000, COUNT(*)
    FROM shoppy.suministros

)

SELECT *
FROM recuento
WHERE filas_sqlite <> filas_bigquery;
