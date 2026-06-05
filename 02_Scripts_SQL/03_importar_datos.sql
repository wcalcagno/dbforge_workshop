-- =============================================================
-- TALLER dbForge - TiendaLatam
-- Script 03: Importación de los archivos CSV
-- =============================================================
-- OPCIÓN A (la del taller): Data Import de dbForge
-- -------------------------------------------------------------
-- 1. Clic derecho sobre la tabla destino > Import Data...
-- 2. Formato: CSV | Encoding: UTF-8 | Delimitador: coma (,)
-- 3. Marcar "First row contains column names" (encabezados).
-- 4. Verificar el mapeo de columnas (dbForge mapea automático
--    por nombre, sin distinguir mayúsculas).
-- 5. Modo: Append. Finish.
--
-- ORDEN DE IMPORTACIÓN (respetar por las claves foráneas):
--   1) 01_Paises.csv        -> Paises
--   2) 02_Categorias.csv    -> Categorias
--   3) 03_TiposCliente.csv  -> TiposCliente
--   4) 04_Sucursales.csv    -> Sucursales
--   5) 05_Empleados.csv     -> Empleados
--   6) 06_Clientes.csv      -> Clientes
--   7) 07_Productos.csv     -> Productos
--   8) 08_Pedidos.csv       -> Pedidos
--   9) 09_DetallePedidos.csv-> DetallePedidos
--
-- TIP: en la columna Activo (1/0) PostgreSQL acepta 1/0 como
-- booleano. FechaPedido viene como 'YYYY-MM-DD HH24:MI:SS'.
-- =============================================================

-- OPCIÓN B (alternativa por script): comando \copy de psql o
-- COPY si los archivos están en el servidor. Ajustar la ruta.
-- COPY Paises         FROM 'C:\Taller\01_Paises.csv'         WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
-- COPY Categorias     FROM 'C:\Taller\02_Categorias.csv'     WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
-- COPY TiposCliente   FROM 'C:\Taller\03_TiposCliente.csv'   WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
-- COPY Sucursales     FROM 'C:\Taller\04_Sucursales.csv'     WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
-- COPY Empleados      FROM 'C:\Taller\05_Empleados.csv'      WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
-- COPY Clientes       FROM 'C:\Taller\06_Clientes.csv'       WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
-- COPY Productos      FROM 'C:\Taller\07_Productos.csv'      WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
-- COPY Pedidos        FROM 'C:\Taller\08_Pedidos.csv'        WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
-- COPY DetallePedidos FROM 'C:\Taller\09_DetallePedidos.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

-- =============================================================
-- VERIFICACIÓN POST-IMPORTACIÓN: los conteos deben coincidir
-- =============================================================
SELECT 'Paises'         AS Tabla, COUNT(*) AS Filas, 12  AS Esperado FROM Paises
UNION ALL SELECT 'Categorias',     COUNT(*), 8   FROM Categorias
UNION ALL SELECT 'TiposCliente',   COUNT(*), 4   FROM TiposCliente
UNION ALL SELECT 'Sucursales',     COUNT(*), 20  FROM Sucursales
UNION ALL SELECT 'Empleados',      COUNT(*), 40  FROM Empleados
UNION ALL SELECT 'Clientes',       COUNT(*), 100 FROM Clientes
UNION ALL SELECT 'Productos',      COUNT(*), 39  FROM Productos
UNION ALL SELECT 'Pedidos',        COUNT(*), 200 FROM Pedidos
UNION ALL SELECT 'DetallePedidos', COUNT(*), 597 FROM DetallePedidos
ORDER BY Tabla;

-- Verificación de integridad referencial (deben devolver 0 filas)
SELECT p.PedidoID FROM Pedidos p LEFT JOIN Clientes c ON c.ClienteID = p.ClienteID WHERE c.ClienteID IS NULL;
SELECT d.DetalleID FROM DetallePedidos d LEFT JOIN Productos pr ON pr.ProductoID = d.ProductoID WHERE pr.ProductoID IS NULL;
