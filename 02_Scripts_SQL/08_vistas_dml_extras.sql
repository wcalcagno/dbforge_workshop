-- =============================================================
-- TALLER dbForge - TiendaLatam
-- Script 08: Vistas, DML y herramientas de dbForge
-- Bloque 5/cierre del taller
-- =============================================================

-- Q45. Crear una vista reutilizable de ventas detalladas
CREATE OR REPLACE VIEW vw_VentasDetalladas AS
SELECT pe.PedidoID,
       pe.FechaPedido,
       pe.Estado,
       cl.Nombre || ' ' || cl.Apellido AS Cliente,
       tc.NombreTipo                   AS TipoCliente,
       pa.NombrePais                   AS PaisCliente,
       s.NombreSucursal,
       e.Nombre || ' ' || e.Apellido   AS Empleado,
       pr.NombreProducto,
       cat.NombreCategoria,
       d.Cantidad,
       d.PrecioUnitario,
       d.Cantidad * d.PrecioUnitario   AS Subtotal
FROM Pedidos pe
INNER JOIN Clientes cl       ON cl.ClienteID = pe.ClienteID
INNER JOIN TiposCliente tc   ON tc.TipoClienteID = cl.TipoClienteID
INNER JOIN Paises pa         ON pa.PaisID = cl.PaisID
INNER JOIN Sucursales s      ON s.SucursalID = pe.SucursalID
INNER JOIN Empleados e       ON e.EmpleadoID = pe.EmpleadoID
INNER JOIN DetallePedidos d  ON d.PedidoID = pe.PedidoID
INNER JOIN Productos pr      ON pr.ProductoID = d.ProductoID
INNER JOIN Categorias cat    ON cat.CategoriaID = pr.CategoriaID;

-- Q46. Usar la vista: ahora las consultas complejas son simples
SELECT NombreCategoria,
       PaisCliente,
       ROUND(SUM(Subtotal),2) AS Ventas
FROM vw_VentasDetalladas
WHERE Estado = 'Completado'
GROUP BY NombreCategoria, PaisCliente
ORDER BY Ventas DESC
LIMIT 15;

-- =============================================================
-- DML: INSERT, UPDATE, DELETE (con transacción para practicar
-- sin miedo: ROLLBACK deshace todo)
-- =============================================================

BEGIN;

-- Q47. INSERT: nuevo producto
INSERT INTO Productos (ProductoID, CodigoProducto, NombreProducto,
                       CategoriaID, Precio, Stock, Descripcion, Activo)
VALUES (100, 'ELEC-100', 'Auriculares Bluetooth Pro',
        1, 149.99, 50, 'Auriculares inalámbricos con cancelación de ruido', TRUE);

-- Q48. UPDATE: aumentar 10% el precio de la categoría Libros
UPDATE Productos
SET Precio = ROUND(Precio * 1.10, 2)
WHERE CategoriaID = 6;

-- Q49. Verificar los cambios dentro de la transacción
SELECT ProductoID, NombreProducto, Precio
FROM Productos
WHERE CategoriaID IN (1, 6)
ORDER BY ProductoID DESC;

-- Q50. DELETE: borrar el producto de prueba
DELETE FROM Productos WHERE ProductoID = 100;

-- Deshacer TODO lo anterior (los alumnos ven que nada cambió)
ROLLBACK;

-- =============================================================
-- EXTRAS dbForge para mostrar en el cierre
-- =============================================================

-- Q51. EXPLAIN: ver el plan de ejecución (en dbForge: Query Profiler)
EXPLAIN ANALYZE
SELECT pa.NombrePais, SUM(pe.Total)
FROM Pedidos pe
INNER JOIN Sucursales s ON s.SucursalID = pe.SucursalID
INNER JOIN Paises pa    ON pa.PaisID = s.PaisID
GROUP BY pa.NombrePais;

-- =============================================================
-- EJERCICIOS PROPUESTOS (para resolver con o sin AI Assistant)
-- =============================================================
-- E1. ¿Cuál es el ticket promedio por tipo de cliente?
-- E2. ¿Qué sucursal tuvo más pedidos cancelados?
-- E3. Listar los 5 clientes VIP que más gastaron en 2024.
-- E4. ¿Qué productos tienen stock menor a 20 y se vendieron
--     más de 30 unidades? (candidatos a reposición urgente)
-- E5. Ventas promedio por día de la semana.
--
-- PROMPTS SUGERIDOS PARA EL AI ASSISTANT DE dbFORGE:
-- · "Muéstrame los clientes que gastaron más de 3000 en total"
-- · "¿Cuál fue el mejor mes de ventas de 2024?"
-- · "Explícame qué hace la vista vw_VentasDetalladas"
-- · "Optimiza esta consulta" (pegar Q30)
-- =============================================================

-- SOLUCIONES (no mostrar de entrada)

-- E1.
-- SELECT tc.NombreTipo, ROUND(AVG(pe.Total),2) AS TicketPromedio
-- FROM Pedidos pe
-- JOIN Clientes cl ON cl.ClienteID = pe.ClienteID
-- JOIN TiposCliente tc ON tc.TipoClienteID = cl.TipoClienteID
-- GROUP BY tc.NombreTipo ORDER BY TicketPromedio DESC;

-- E2.
-- SELECT s.NombreSucursal, COUNT(*) AS Cancelados
-- FROM Pedidos pe JOIN Sucursales s ON s.SucursalID = pe.SucursalID
-- WHERE pe.Estado = 'Cancelado'
-- GROUP BY s.NombreSucursal ORDER BY Cancelados DESC LIMIT 1;

-- E3.
-- SELECT cl.Nombre || ' ' || cl.Apellido AS Cliente, ROUND(SUM(pe.Total),2) AS Gasto
-- FROM Pedidos pe
-- JOIN Clientes cl ON cl.ClienteID = pe.ClienteID
-- JOIN TiposCliente tc ON tc.TipoClienteID = cl.TipoClienteID
-- WHERE tc.NombreTipo = 'VIP' AND EXTRACT(YEAR FROM pe.FechaPedido) = 2024
-- GROUP BY cl.ClienteID, cl.Nombre, cl.Apellido ORDER BY Gasto DESC LIMIT 5;

-- E4.
-- SELECT pr.NombreProducto, pr.Stock, SUM(d.Cantidad) AS Vendidas
-- FROM Productos pr JOIN DetallePedidos d ON d.ProductoID = pr.ProductoID
-- GROUP BY pr.ProductoID, pr.NombreProducto, pr.Stock
-- HAVING pr.Stock < 20 AND SUM(d.Cantidad) > 30;

-- E5.
-- SELECT TO_CHAR(FechaPedido, 'Day') AS Dia, ROUND(AVG(Total),2) AS VentaPromedio
-- FROM Pedidos
-- GROUP BY TO_CHAR(FechaPedido, 'Day'), EXTRACT(DOW FROM FechaPedido)
-- ORDER BY EXTRACT(DOW FROM FechaPedido);
