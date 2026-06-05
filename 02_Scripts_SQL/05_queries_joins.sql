-- =============================================================
-- TALLER dbForge - TiendaLatam
-- Script 05: Combinando tablas (JOIN)
-- Bloque 4 del taller
-- TIP dbForge: probar el Query Builder visual (clic derecho
-- sobre la BD > Query Builder) para armar el primer JOIN.
-- =============================================================

-- Q17. INNER JOIN simple: sucursales con su país
SELECT s.NombreSucursal,
       s.Ciudad,
       p.NombrePais
FROM Sucursales s
INNER JOIN Paises p ON p.PaisID = s.PaisID
ORDER BY p.NombrePais, s.Ciudad;

-- Q18. JOIN de 2 tablas: productos con su categoría
SELECT pr.NombreProducto,
       c.NombreCategoria,
       pr.Precio
FROM Productos pr
INNER JOIN Categorias c ON c.CategoriaID = pr.CategoriaID
ORDER BY c.NombreCategoria, pr.Precio DESC;

-- Q19. JOIN de 3 tablas: clientes con su país y tipo
SELECT cl.Nombre,
       cl.Apellido,
       pa.NombrePais,
       tc.NombreTipo AS TipoCliente
FROM Clientes cl
INNER JOIN Paises pa       ON pa.PaisID = cl.PaisID
INNER JOIN TiposCliente tc ON tc.TipoClienteID = cl.TipoClienteID
ORDER BY pa.NombrePais, cl.Apellido;

-- Q20. JOIN de 4 tablas: detalle completo de un pedido
SELECT pe.PedidoID,
       pe.FechaPedido,
       cl.Nombre || ' ' || cl.Apellido AS Cliente,
       pr.NombreProducto,
       d.Cantidad,
       d.PrecioUnitario,
       d.Cantidad * d.PrecioUnitario AS Subtotal
FROM Pedidos pe
INNER JOIN Clientes cl       ON cl.ClienteID = pe.ClienteID
INNER JOIN DetallePedidos d  ON d.PedidoID = pe.PedidoID
INNER JOIN Productos pr      ON pr.ProductoID = d.ProductoID
WHERE pe.PedidoID = 1;

-- Q21. LEFT JOIN: TODOS los productos, se hayan vendido o no
SELECT pr.NombreProducto,
       d.DetalleID
FROM Productos pr
LEFT JOIN DetallePedidos d ON d.ProductoID = pr.ProductoID
ORDER BY pr.NombreProducto;

-- Q22. Anti-join: clientes que NUNCA hicieron un pedido
SELECT cl.ClienteID,
       cl.Nombre,
       cl.Apellido,
       cl.Email
FROM Clientes cl
LEFT JOIN Pedidos pe ON pe.ClienteID = cl.ClienteID
WHERE pe.PedidoID IS NULL;

-- Q23. JOIN con filtro: pedidos completados atendidos en Argentina
SELECT pe.PedidoID,
       pe.FechaPedido,
       pe.Total,
       s.NombreSucursal,
       pa.NombrePais
FROM Pedidos pe
INNER JOIN Sucursales s ON s.SucursalID = pe.SucursalID
INNER JOIN Paises pa    ON pa.PaisID = s.PaisID
WHERE pa.NombrePais = 'Argentina'
  AND pe.Estado = 'Completado'
ORDER BY pe.Total DESC;

-- Q24. Empleados y la sucursal donde trabajan, con país
SELECT e.Nombre || ' ' || e.Apellido AS Empleado,
       e.Cargo,
       s.NombreSucursal,
       pa.NombrePais
FROM Empleados e
INNER JOIN Sucursales s ON s.SucursalID = e.SucursalID
INNER JOIN Paises pa    ON pa.PaisID = s.PaisID
ORDER BY pa.NombrePais, s.NombreSucursal;

-- Q25. Self-service: ¿el Total de la cabecera coincide con la
--      suma del detalle? (validación de datos con JOIN)
SELECT pe.PedidoID,
       pe.Total                                   AS TotalCabecera,
       SUM(d.Cantidad * d.PrecioUnitario)         AS TotalCalculado
FROM Pedidos pe
INNER JOIN DetallePedidos d ON d.PedidoID = pe.PedidoID
GROUP BY pe.PedidoID, pe.Total
HAVING pe.Total <> SUM(d.Cantidad * d.PrecioUnitario)
ORDER BY pe.PedidoID;
