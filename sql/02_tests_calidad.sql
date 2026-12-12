-- TEST 1: Claves primarias duplicadas

SELECT 'categorias' AS tabla, id_categoria AS id, COUNT(*) AS repeticiones
FROM categorias
GROUP BY id_categoria
HAVING COUNT(*) > 1

UNION ALL

SELECT 'proveedores', id_proveedor, COUNT(*)
FROM proveedores
GROUP BY id_proveedor
HAVING COUNT(*) > 1

UNION ALL

SELECT 'piezas', id_pieza, COUNT(*)
FROM piezas
GROUP BY id_pieza
HAVING COUNT(*) > 1

UNION ALL

SELECT 'suministros', id_suministro, COUNT(*)
FROM suministros
GROUP BY id_suministro
HAVING COUNT(*) > 1;


-- TEST 2: Categorias con campos vacios

SELECT *
FROM categorias
WHERE nombre IS NULL
    OR TRIM(nombre) = '';


-- TEST 3: Proveedores con campos vacios

SELECT *
FROM proveedores
WHERE nombre IS NULL OR TRIM(nombre) = ''
    OR direccion IS NULL OR TRIM(direccion) = ''
    OR ciudad IS NULL OR TRIM(ciudad) = ''
    OR provincia IS NULL OR TRIM(provincia) = '';


-- TEST 4: Piezas con campos vacios

SELECT *
FROM piezas
WHERE nombre IS NULL OR TRIM(nombre) = ''
    OR color IS NULL OR TRIM(color) = ''
    OR precio IS NULL
    OR id_categoria IS NULL;


-- TEST 5: Suministros con campos vacios

SELECT *
FROM suministros
WHERE id_proveedor IS NULL
    OR id_pieza IS NULL
    OR cantidad IS NULL
    OR fecha IS NULL
    OR TRIM(fecha) = '';


-- TEST 6: Piezas sin categoria existente

SELECT p.*
FROM piezas AS p
LEFT JOIN categorias AS c
    ON p.id_categoria = c.id_categoria
WHERE c.id_categoria IS NULL;


-- TEST 7: Suministros sin proveedor existente

SELECT s.*
FROM suministros AS s
LEFT JOIN proveedores AS p
    ON s.id_proveedor = p.id_proveedor
WHERE p.id_proveedor IS NULL;


-- TEST 8: Suministros sin pieza existente

SELECT s.*
FROM suministros AS s
LEFT JOIN piezas AS p
    ON s.id_pieza = p.id_pieza
WHERE p.id_pieza IS NULL;


-- TEST 9: Cantidades incorrectas

SELECT *
FROM suministros
WHERE cantidad <= 0
    OR TYPEOF(cantidad) <> 'integer';


-- TEST 10: Precios incorrectos

SELECT *
FROM piezas
WHERE precio < 0
    OR TYPEOF(precio) NOT IN ('integer', 'real');


-- TEST 11: Fechas incorrectas o futuras

SELECT *
FROM suministros
WHERE DATE(fecha, '+0 days') IS NULL
    OR DATE(fecha, '+0 days') <> fecha
    OR fecha > DATE('now', 'localtime');


-- TEST 12: Ciudades asociadas a distintas provincias

SELECT ciudad, COUNT(DISTINCT provincia) AS provincias
FROM proveedores
GROUP BY ciudad
HAVING COUNT(DISTINCT provincia) > 1;
