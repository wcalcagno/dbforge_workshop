-- =============================================================
-- TALLER dbForge - TiendaLatam
-- Script 02: Creación de tablas (ejecutar sobre la BD tiendalatam)
-- =============================================================
-- Orden de creación: primero las tablas "maestras" (sin FK) y
-- luego las que dependen de ellas. dbForge mostrará el diagrama
-- con Database > Database Diagram.
-- Nota: los identificadores sin comillas en PostgreSQL se guardan
-- en minúsculas, pero las consultas pueden escribirse en
-- PascalCase sin problema (no distingue mayúsculas/minúsculas).
-- =============================================================

-- 1. Países
CREATE TABLE Paises (
    PaisID      INT PRIMARY KEY,
    CodigoPais  CHAR(2)      NOT NULL UNIQUE,
    NombrePais  VARCHAR(60)  NOT NULL,
    Continente  VARCHAR(40)  NOT NULL
);

-- 2. Categorías de producto
CREATE TABLE Categorias (
    CategoriaID     INT PRIMARY KEY,
    NombreCategoria VARCHAR(60)  NOT NULL,
    Descripcion     VARCHAR(200)
);

-- 3. Tipos de cliente
CREATE TABLE TiposCliente (
    TipoClienteID INT PRIMARY KEY,
    NombreTipo    VARCHAR(40)  NOT NULL,
    Descripcion   VARCHAR(200)
);

-- 4. Sucursales
CREATE TABLE Sucursales (
    SucursalID        INT PRIMARY KEY,
    NombreSucursal    VARCHAR(80)  NOT NULL,
    Ciudad            VARCHAR(60)  NOT NULL,
    PaisID            INT          NOT NULL REFERENCES Paises (PaisID),
    DireccionCompleta VARCHAR(200),
    Activo            BOOLEAN      NOT NULL DEFAULT TRUE
);

-- 5. Empleados
CREATE TABLE Empleados (
    EmpleadoID   INT PRIMARY KEY,
    Nombre       VARCHAR(50)  NOT NULL,
    Apellido     VARCHAR(50)  NOT NULL,
    Email        VARCHAR(120) NOT NULL UNIQUE,
    SucursalID   INT          NOT NULL REFERENCES Sucursales (SucursalID),
    FechaIngreso DATE         NOT NULL,
    Cargo        VARCHAR(60)  NOT NULL,
    Activo       BOOLEAN      NOT NULL DEFAULT TRUE
);

-- 6. Clientes
CREATE TABLE Clientes (
    ClienteID     INT PRIMARY KEY,
    Nombre        VARCHAR(50)  NOT NULL,
    Apellido      VARCHAR(50)  NOT NULL,
    Email         VARCHAR(120) NOT NULL UNIQUE,
    Telefono      VARCHAR(30),
    PaisID        INT          NOT NULL REFERENCES Paises (PaisID),
    Ciudad        VARCHAR(60),
    TipoClienteID INT          NOT NULL REFERENCES TiposCliente (TipoClienteID),
    FechaRegistro DATE         NOT NULL,
    Activo        BOOLEAN      NOT NULL DEFAULT TRUE
);

-- 7. Productos
CREATE TABLE Productos (
    ProductoID     INT PRIMARY KEY,
    CodigoProducto VARCHAR(20)   NOT NULL UNIQUE,
    NombreProducto VARCHAR(100)  NOT NULL,
    CategoriaID    INT           NOT NULL REFERENCES Categorias (CategoriaID),
    Precio         NUMERIC(10,2) NOT NULL CHECK (Precio >= 0),
    Stock          INT           NOT NULL DEFAULT 0 CHECK (Stock >= 0),
    Descripcion    VARCHAR(300),
    Activo         BOOLEAN       NOT NULL DEFAULT TRUE
);

-- 8. Pedidos (cabecera)
CREATE TABLE Pedidos (
    PedidoID    INT PRIMARY KEY,
    ClienteID   INT           NOT NULL REFERENCES Clientes (ClienteID),
    SucursalID  INT           NOT NULL REFERENCES Sucursales (SucursalID),
    EmpleadoID  INT           NOT NULL REFERENCES Empleados (EmpleadoID),
    FechaPedido TIMESTAMP     NOT NULL,
    Estado      VARCHAR(20)   NOT NULL
        CHECK (Estado IN ('Completado', 'Enviado', 'En proceso', 'Cancelado')),
    Total       NUMERIC(12,2) NOT NULL CHECK (Total >= 0),
    Notas       VARCHAR(300)
);

-- 9. Detalle de pedidos (líneas)
CREATE TABLE DetallePedidos (
    DetalleID      INT PRIMARY KEY,
    PedidoID       INT           NOT NULL REFERENCES Pedidos (PedidoID),
    ProductoID     INT           NOT NULL REFERENCES Productos (ProductoID),
    Cantidad       INT           NOT NULL CHECK (Cantidad > 0),
    PrecioUnitario NUMERIC(10,2) NOT NULL CHECK (PrecioUnitario >= 0)
);

-- Índices sobre las claves foráneas más consultadas
CREATE INDEX IX_Pedidos_Cliente        ON Pedidos (ClienteID);
CREATE INDEX IX_Pedidos_Fecha          ON Pedidos (FechaPedido);
CREATE INDEX IX_DetallePedidos_Pedido  ON DetallePedidos (PedidoID);
CREATE INDEX IX_DetallePedidos_Producto ON DetallePedidos (ProductoID);

-- Verificación: listar las tablas creadas
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;
