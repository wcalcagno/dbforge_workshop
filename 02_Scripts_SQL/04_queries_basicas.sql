-- =============================================================
-- TALLER dbForge - TiendaLatam
-- Script 04: Consultas básicas (SELECT, WHERE, ORDER BY)
-- Bloque 3 del taller — ejecutar cada consulta con Ctrl+Enter
-- =============================================================

-- Q01. Mi primera consulta: todos los países
SELECT * FROM Paises;

-- Q02. Elegir columnas: nombre y código de país
SELECT NombrePais, CodigoPais
FROM Paises;

-- Q03. Alias de columnas (AS)
SELECT NombrePais  AS Pais,
       Continente  AS Region
FROM Paises;

-- Q04. Filtrar con WHERE: productos de más de 500
SELECT NombreProducto, Precio
FROM Productos
WHERE Precio > 500;

-- Q05. Ordenar: productos del más caro al más barato
SELECT NombreProducto, Precio
FROM Productos
ORDER BY Precio DESC;

-- Q06. LIMIT: top 10 productos más caros
SELECT NombreProducto, Precio
FROM Productos
ORDER BY Precio DESC
LIMIT 10;

-- Q07. Condiciones combinadas (AND): electrónica con poco stock
SELECT NombreProducto, Precio, Stock
FROM Productos
WHERE CategoriaID = 1
  AND Stock < 50;

-- Q08. Búsqueda por texto (LIKE / ILIKE): clientes llamados María
--      ILIKE no distingue mayúsculas/minúsculas (PostgreSQL)
SELECT Nombre, Apellido, Email
FROM Clientes
WHERE Nombre ILIKE 'mar%';

-- Q09. Listas de valores (IN): pedidos enviados o en proceso
SELECT PedidoID, FechaPedido, Estado, Total
FROM Pedidos
WHERE Estado IN ('Enviado', 'En proceso');

-- Q10. Rangos (BETWEEN): pedidos de diciembre 2024
SELECT PedidoID, FechaPedido, Total
FROM Pedidos
WHERE FechaPedido BETWEEN '2024-12-01' AND '2024-12-31 23:59:59'
ORDER BY FechaPedido;

-- Q11. Valores nulos (IS NULL): pedidos sin notas
SELECT COUNT(*) AS PedidosSinNotas
FROM Pedidos
WHERE Notas IS NULL;

-- Q12. Valores únicos (DISTINCT): ciudades donde hay clientes
SELECT DISTINCT Ciudad
FROM Clientes
ORDER BY Ciudad;

-- Q13. Columnas calculadas: valor del inventario por producto
SELECT NombreProducto,
       Precio,
       Stock,
       Precio * Stock AS ValorInventario
FROM Productos
ORDER BY ValorInventario DESC;

-- Q14. CASE: clasificar productos por rango de precio
SELECT NombreProducto,
       Precio,
       CASE
           WHEN Precio >= 1000 THEN 'Premium'
           WHEN Precio >= 200  THEN 'Medio'
           ELSE 'Económico'
       END AS RangoPrecio
FROM Productos
ORDER BY Precio DESC;

-- Q15. Funciones de texto: nombre completo y email en mayúsculas
SELECT Nombre || ' ' || Apellido AS NombreCompleto,
       UPPER(Email)              AS EmailMayusculas
FROM Empleados;

-- Q16. Funciones de fecha: antigüedad de los empleados en años
SELECT Nombre,
       Apellido,
       FechaIngreso,
       EXTRACT(YEAR FROM AGE(CURRENT_DATE, FechaIngreso)) AS AniosAntiguedad
FROM Empleados
ORDER BY FechaIngreso;
