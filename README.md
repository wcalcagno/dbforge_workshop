# Taller dbForge Edge — TiendaLatam 🛠️

Material completo del taller práctico de **3 horas**: creamos una base de datos PostgreSQL desde cero con **dbForge Edge**, importamos datos reales desde CSV y aprendemos SQL con más de 50 consultas progresivas.

## 📋 Qué vas a aprender

- Conectarte a PostgreSQL desde dbForge Studio for PostgreSQL
- Crear una base de datos con 9 tablas relacionadas (PK, FK, CHECK)
- Importar archivos CSV con el asistente visual **Data Import**
- Escribir consultas SQL: de `SELECT` básico a JOINs, `GROUP BY`, CTEs y funciones de ventana
- Usar el **AI Assistant** y el **Query Builder** de dbForge

## 📂 Contenido del repositorio

| Carpeta / archivo | Descripción |
|---|---|
| `01_Datos_CSV/` | Los 9 archivos CSV de TiendaLatam (importar en orden 01→09) |
| `02_Scripts_SQL/` | 8 scripts numerados: creación, importación y consultas |
| `Manual_Alumno_Taller_dbForge.docx` | Guía paso a paso para participantes |
| `Guia_Instructor_Taller_dbForge.docx` | Agenda minuto a minuto y guion del instructor |
| `Taller_dbForge_TiendaLatam.pptx` | Presentación del taller |

## 🗄️ El caso: TiendaLatam

Cadena de retail ficticia con **20 sucursales en 12 países** de América Latina. El dataset incluye 100 clientes, 39 productos en 8 categorías y **200 pedidos (597 líneas de detalle)** de 2023 y 2024.

```text
Paises ──< Sucursales ──< Empleados
   │            │             │
   └──< Clientes ──────< Pedidos >── DetallePedidos >── Productos >── Categorias
TiposCliente ──┘
```

## 🚀 Antes del taller

1. Instalar [dbForge Edge](https://www.devart.com/dbforge/edge/download.html) (trial gratuito de 30 días)
2. Instalar [PostgreSQL 14+](https://www.postgresql.org/download/) o usar el servidor del instructor
3. Descargar este repositorio (botón **Code → Download ZIP**)

## ▶️ Orden de ejecución

1. `01_crear_base_datos.sql` — crear la base `tiendalatam`
2. `02_crear_tablas.sql` — crear las 9 tablas (¡con la base `tiendalatam` activa!)
3. Importar los CSV en orden 01→09 con Data Import (`03_importar_datos.sql` tiene la verificación)
4. `04` a `08` — las consultas del taller, en orden de dificultad

## 📚 Recursos

- [Devart Academy](https://www.devart.com/academy/) — cursos y tutoriales gratuitos
- [Documentación dbForge Edge](https://www.devart.com/dbforge/edge/)
- [Tutorial oficial de PostgreSQL](https://www.postgresql.org/docs/current/tutorial.html)

---
*Taller dictado por Walter Calcagno — Microsoft MVP Data Platform, autor de "Arquitectura e Ingeniería de Datos".*
