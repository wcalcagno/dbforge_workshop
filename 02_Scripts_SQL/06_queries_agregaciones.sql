-- =============================================================
-- TALLER dbForge - TiendaLatam
-- Script 06: Agregaciones (GROUP BY, HAVING)
-- Bloque 4 del taller
-- =============================================================

-- Q26. Funciones de agregación básicas sobre Pedidos
SELECT COUNT(*)   AS CantidadPedidos,
       SUM(Total) AS VentasTotales,
       AVG(Total) AS TicketPromedio,
       MIN(Total) AS PedidoMinimo,
       MAX(Total) AS PedidoMaximo
FROM Pedidos
WHERE Estado = 'Completado';

-- Q27. GROUP BY: pedidos por estado
SELECT Estado,
       COUNT(*)            AS Cantidad,
       ROUND(SUM(Total),2) AS MontoTotal
FROM Pedidos
GROUP BY Estado
ORDER BY Cantidad DESC;

-- Q28. Clientes por país (GROUP BY con JOIN)
SELECT pa.NombrePais,
       COUNT(*) AS CantidadClientes
FROM Clientes cl
INNER JOIN Paises pa ON pa.PaisID = cl.PaisID
GROUP BY pa.NombrePais
ORDER BY CantidadClientes DESC;

-- Q29. Ventas por país de la sucursal
SELECT pa.NombrePais,
       COUNT(pe.PedidoID)     AS Pedidos,
       ROUND(SUM(pe.Total),2) AS Ventas
FROM Pedidos pe
INNER JOIN Sucursales s ON s.SucursalID = pe.SucursalID
INNER JOIN Paises pa    ON pa.PaisID = s.PaisID
GROUP BY pa.NombrePais
ORDER BY Ventas DESC;

-- Q30. Ventas por categoría de producto
SELECT c.NombreCategoria,
       SUM(d.Cantidad)                             AS UnidadesVendidas,
       ROUND(SUM(d.Cantidad * d.PrecioUnitario),2) AS Ingresos
FROM DetallePedidos d
INNER JOIN Productos pr  ON pr.ProductoID = d.ProductoID
INNER JOIN Categorias c  ON c.CategoriaID = pr.CategoriaID
GROUP BY c.NombreCategoria
ORDER BY Ingresos DESC;

-- Q31. Top 10 productos más vendidos (por unidades)
SELECT pr.NombreProducto,
       SUM(d.Cantidad) AS UnidadesVendidas
FROM DetallePedidos d
INNER JOIN Productos pr ON pr.ProductoID = d.ProductoID
GROUP BY pr.NombreProducto
ORDER BY UnidadesVendidas DESC
LIMIT 10;

-- Q32. HAVING: categorías con ingresos mayores a 20.000
SELECT c.NombreCategoria,
       ROUND(SUM(d.Cantidad * d.PrecioUnitario),2) AS Ingresos
FROM DetallePedidos d
INNER JOIN Productos pr ON pr.ProductoID = d.ProductoID
INNER JOIN Categorias c ON c.CategoriaID = pr.CategoriaID
GROUP BY c.NombreCategoria
HAVING SUM(d.Cantidad * d.PrecioUnitario) > 20000
ORDER BY Ingresos DESC;

-- Q33. Ventas por mes (DATE_TRUNC)
SELECT DATE_TRUNC('month', FechaPedido)::date AS Mes,
       COUNT(*)                               AS Pedidos,
       ROUND(SUM(Total),2)                    AS Ventas
FROM Pedidos
GROUP BY DATE_TRUNC('month', FechaPedido)
ORDER BY Mes;

-- Q34. Ventas por año y tipo de cliente (GROUP BY múltiple)
SELECT EXTRACT(YEAR FROM pe.FechaPedido) AS Anio,
       tc.NombreTipo                     AS TipoCliente,
       COUNT(*)                          AS Pedidos,
       ROUND(SUM(pe.Total),2)            AS Ventas
FROM Pedidos pe
INNER JOIN Clientes cl     ON cl.ClienteID = pe.ClienteID
INNER JOIN TiposCliente tc ON tc.TipoClienteID = cl.TipoClienteID
GROUP BY EXTRACT(YEAR FROM pe.FechaPedido), tc.NombreTipo
ORDER BY Anio, Ventas DESC;

-- Q35. Desempeño de empleados: top 5 vendedores
SELECT e.Nombre || ' ' || e.Apellido AS Empleado,
       e.Cargo,
       COUNT(pe.PedidoID)            AS PedidosAtendidos,
       ROUND(SUM(pe.Total),2)        AS VentasGeneradas
FROM Pedidos pe
INNER JOIN Empleados e ON e.EmpleadoID = pe.EmpleadoID
GROUP BY e.EmpleadoID, e.Nombre, e.Apellido, e.Cargo
ORDER BY VentasGeneradas DESC
LIMIT 5;
