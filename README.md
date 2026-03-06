# InmobiliariaDB — Sistema de Gestión Inmobiliaria

Sistema de base de datos relacional desarrollado en MySQL para analizar el rendimiento y características de las propiedades que tiene en arriendo y venta.
---

## Requisitos

- MySQL 8.0 o superior
- Cliente MySQL (CLI, MySQL Workbench, DBeaver, etc.)



## Estructura del Proyecto

```
InmobiliariaDB/
├── DDL/
│   └── creacion_tablas.sql       # Creación de tablas, PKs, FKs e índices
├── DML/
│   └── datos.sql                 # Datos de prueba
├── consultas/
│   └── examen.sql   # consultas y vistas
└── README.md
```

---

## Consulta 1: 
Mostrar el precio promedio, máximo y mínimo de las propiedades agrupadas por ciudad (AVG, MAX, MIN, GROUP BY).

## Consulta 2: 
Listar las propiedades disponibles para arriendo cuyo precio esté entre 800000 y 2000000 (BETWEEN, WHERE, AND).

## Consulta 3: 
Mostrar las propiedades que incluyen la palabra “Parque” en su dirección (LIKE '%Parque%').

## Consulta 4: 
Listar el nombre del agente inmobiliario, la cantidad de propiedades que administra y la ciudad principal donde las tiene (JOIN, GROUP BY, ORDER BY).

## Consulta 5: 
Obtener las 5 propiedades más costosas y su respectivo cliente si ya fueron arrendadas (JOIN, ORDER BY DESC, LIMIT 5).# ExamenMysql2
