-- =============================================================
-- TALLER dbForge - TiendaLatam
-- Script 07: Consultas avanzadas (subconsultas, CTE, ventanas)
-- Bloque 5 del taller — "un paso más allá"
-- =============================================================

-- Q36. Subconsulta: productos más caros que el precio promedio
SELECT NombreProducto, Precio
FROM Productos
WHERE Precio > (SELECT AVG(Precio) FROM Productos)
ORDER BY Precio DESC;

-- Q37. Subconsulta con IN: clientes que compraron Electrónica
SELECT DISTINCT cl.Nombre, cl.Apellido
FROM Clientes cl
WHERE cl.ClienteID IN (
    SELECT pe.ClienteID
    FROM Pedidos pe
    INNER JOIN DetallePedidos d ON d.PedidoID = pe.PedidoID
    INNER JOIN Productos pr     ON pr.ProductoID = d.ProductoID
    WHERE pr.CategoriaID = 1
);

-- Q38. CTE (WITH): ventas por cliente, luego filtrar los mejores
WITH VentasPorCliente AS (
    SELECT cl.ClienteID,
           cl.Nombre || ' ' || cl.Apellido AS Cliente,
           COUNT(pe.PedidoID)              AS Pedidos,
           SUM(pe.Total)                   AS TotalComprado
    FROM Clientes cl
    INNER JOIN Pedidos pe ON pe.ClienteID = cl.ClienteID
    GROUP BY cl.ClienteID, cl.Nombre, cl.Apellido
)
SELECT Cliente,
       Pedidos,
       ROUND(TotalComprado,2) AS TotalComprado
FROM VentasPorCliente
WHERE TotalComprado > 5000
ORDER BY TotalComprado DESC;

-- Q39. Función de ventana: ranking de productos por ingresos
SELECT pr.NombreProducto,
       ROUND(SUM(d.Cantidad * d.PrecioUnitario),2)                          AS Ingresos,
       RANK() OVER (ORDER BY SUM(d.Cantidad * d.PrecioUnitario) DESC)       AS Ranking
FROM DetallePedidos d
INNER JOIN Productos pr ON pr.ProductoID = d.ProductoID
GROUP BY pr.NombreProducto
ORDER BY Ranking;

-- Q40. Ventana con PARTITION BY: el producto top de CADA categoría
WITH IngresosPorProducto AS (
    SELECT c.NombreCategoria,
           pr.NombreProducto,
           SUM(d.Cantidad * d.PrecioUnitario) AS Ingresos,
           ROW_NUMBER() OVER (
               PARTITION BY c.NombreCategoria
               ORDER BY SUM(d.Cantidad * d.PrecioUnitario) DESC
           ) AS Posicion
    FROM DetallePedidos d
    INNER JOIN Productos pr ON pr.ProductoID = d.ProductoID
    INNER JOIN Categorias c ON c.CategoriaID = pr.CategoriaID
    GROUP BY c.NombreCategoria, pr.NombreProducto
)
SELECT NombreCategoria,
       NombreProducto,
       ROUND(Ingresos,2) AS Ingresos
FROM IngresosPorProducto
WHERE Posicion = 1
ORDER BY Ingresos DESC;

-- Q41. Ventas acumuladas por mes (SUM OVER)
WITH VentasMensuales AS (
    SELECT DATE_TRUNC('month', FechaPedido)::date AS Mes,
           SUM(Total)                             AS Ventas
    FROM Pedidos
    GROUP BY DATE_TRUNC('month', FechaPedido)
)
SELECT Mes,
       ROUND(Ventas,2)                            AS Ventas,
       ROUND(SUM(Ventas) OVER (ORDER BY Mes),2)   AS VentasAcumuladas
FROM VentasMensuales
ORDER BY Mes;

-- Q42. Comparar cada pedido contra el promedio de su cliente
SELECT pe.PedidoID,
       cl.Nombre || ' ' || cl.Apellido                                  AS Cliente,
       pe.Total,
       ROUND(AVG(pe.Total) OVER (PARTITION BY pe.ClienteID),2)          AS PromedioCliente,
       ROUND(pe.Total - AVG(pe.Total) OVER (PARTITION BY pe.ClienteID),2) AS Diferencia
FROM Pedidos pe
INNER JOIN Clientes cl ON cl.ClienteID = pe.ClienteID
ORDER BY Diferencia DESC
LIMIT 20;

-- Q43. EXISTS: sucursales que vendieron en 2024
SELECT s.NombreSucursal, s.Ciudad
FROM Sucursales s
WHERE EXISTS (
    SELECT 1
    FROM Pedidos pe
    WHERE pe.SucursalID = s.SucursalID
      AND pe.FechaPedido >= '2024-01-01'
      AND pe.FechaPedido <  '2025-01-01'
);

-- Q44. Análisis RFM simplificado: recencia, frecuencia y monto
SELECT cl.ClienteID,
       cl.Nombre || ' ' || cl.Apellido        AS Cliente,
       MAX(pe.FechaPedido)::date              AS UltimaCompra,
       COUNT(pe.PedidoID)                     AS Frecuencia,
       ROUND(SUM(pe.Total),2)                 AS MontoTotal
FROM Clientes cl
INNER JOIN Pedidos pe ON pe.ClienteID = cl.ClienteID
GROUP BY cl.ClienteID, cl.Nombre, cl.Apellido
ORDER BY MontoTotal DESC
LIMIT 15;
