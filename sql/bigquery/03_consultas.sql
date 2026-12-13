-- CONSULTA 1: Los cinco proveedores con mayor importe en 2025

SELECT
    id_proveedor,
    proveedor,
    SUM(importe) AS importe_total

FROM shoppy.vw_resumen_mensual_proveedor

WHERE mes >= DATE '2025-01-01'
    AND mes < DATE '2026-01-01'

GROUP BY id_proveedor, proveedor

ORDER BY importe_total DESC, id_proveedor

LIMIT 5;


-- CONSULTA 2: Unidades por categoria y anio

SELECT
    categoria,
    EXTRACT(YEAR FROM fecha) AS anio,
    SUM(cantidad) AS unidades_totales

FROM shoppy.vw_suministros_detalle

GROUP BY categoria, anio

ORDER BY anio, unidades_totales DESC;


-- CONSULTA 3: Las diez piezas de mayor riesgo

SELECT
    id_pieza,
    pieza,
    categoria,
    unico_proveedor,
    unidades_totales,
    ultimo_suministro

FROM shoppy.vw_riesgo_proveedor_unico

ORDER BY unidades_totales DESC, id_pieza

LIMIT 10;


-- CONSULTA 4: Piezas con mayor tiempo sin suministro

SELECT
    id_pieza,
    pieza,
    categoria,
    MAX(fecha) AS ultimo_suministro,

    DATE_DIFF(
        DATE '2026-11-30',
        MAX(fecha),
        DAY
    ) AS dias_sin_suministro

FROM shoppy.vw_suministros_detalle

WHERE fecha <= DATE '2026-11-30'

GROUP BY id_pieza, pieza, categoria

ORDER BY dias_sin_suministro DESC, id_pieza

LIMIT 10;


-- CONSULTA 5: Proveedor principal de cada categoria

SELECT
    categoria,
    id_proveedor,
    proveedor,
    SUM(importe) AS importe_total

FROM shoppy.vw_suministros_detalle

GROUP BY categoria, id_proveedor, proveedor

QUALIFY ROW_NUMBER() OVER (
    PARTITION BY categoria
    ORDER BY SUM(importe) DESC, id_proveedor
) = 1

ORDER BY categoria;
