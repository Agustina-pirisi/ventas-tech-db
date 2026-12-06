USE Ventas_Tech_DB;
GO

-- Consulta 1: Ventas detalladas con cliente, región, producto y total.
-- Sirve para obtener el listado completo de ventas con su importe total calculado.

SELECT
    v.id_venta,
    v.fecha_venta,
    c.id_cliente,
    c.nombre AS cliente,
    c.region,
    p.id_producto,
    p.nombre_producto AS producto,
    v.cantidad,
    v.precio_unitario,
    (v.cantidad * v.precio_unitario) AS total_venta
FROM ventas AS v
INNER JOIN clientes AS c
    ON v.id_cliente = c.id_cliente
INNER JOIN productos AS p
    ON v.id_producto = p.id_producto;
GO

-- Consulta 2: Clientes sin ventas (LEFT JOIN)
-- Hallazgo: Todos los clientes registrados en la base tienen al menos una compra asociada

SELECT
    c.nombre,
    c.email,
    c.fecha_registro
FROM clientes AS c
LEFT JOIN ventas AS v
    ON c.id_cliente = v.id_cliente
WHERE v.id_cliente IS NULL;
GO

-- Consulta 3: Productos del catàlogo sin ninguna venta registrada.
-- Hallazgo: Aparecieron 0 productos sin ventas; para el área de Producto implica que todo el catálogo activo tuvo movimiento comercial.

SELECT
    nombre_producto, id_categoria, precio
FROM productos AS p
LEFT JOIN ventas AS v
   ON p.id_producto = v.id_producto
WHERE v.id_producto IS NULL;

-- Consulta 4: Consolidado por canal (UNION ALL + agrupacion por origen)
-- Compara el monto acumulado entre ambos orígenes definidos para ver cuál concentra mayor volumen.
-- Hallazgo: El grupo de IDs bajos acumula un total levemente superior (1928.00) frente a los IDs mayores a 5 (1893.00), por lo que el primer tramo concentra ligeramente más volumen en este corte.

SELECT
    canal,
    SUM(total_origen) AS total_por_canal
FROM (
    SELECT
        'IDs bajos' AS canal,
        SUM(precio_unitario) AS total_origen
    FROM ventas
    WHERE id_venta <= 5

    UNION ALL

    SELECT
        'IDs altos' AS canal,
        SUM(precio_unitario) AS total_origen
    FROM ventas
    WHERE id_venta > 5
) AS consolidado
GROUP BY canal;
GO