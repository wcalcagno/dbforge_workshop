-- =============================================================
-- TALLER dbForge Edge / dbForge Studio for PostgreSQL
-- Base de datos: TiendaLatam
-- Script 01: Creación de la base de datos
-- =============================================================
-- En dbForge: conectarse al servidor PostgreSQL y ejecutar este
-- script desde un SQL Editor (Ctrl+N), o crear la base desde la
-- interfaz: clic derecho sobre la conexión > New Database.
-- =============================================================

CREATE DATABASE tiendalatam
    WITH ENCODING = 'UTF8'
    TEMPLATE = template0;

-- IMPORTANTE: luego de crear la base, cambiar la conexión activa
-- a "tiendalatam" (selector de base de datos en la barra superior
-- de dbForge) antes de ejecutar el script 02.
