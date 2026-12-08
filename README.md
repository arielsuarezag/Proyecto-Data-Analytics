# RetailPro — Proyecto Integrador de Data Analytics

## 1. Descripción del proyecto

RetailPro es un proyecto de análisis de datos orientado al estudio de las ventas de una empresa comercializadora de productos tecnológicos.

El objetivo es organizar, consultar y analizar información comercial para obtener indicadores que permitan comprender el comportamiento de las ventas, los productos y los clientes, y facilitar la toma de decisiones.

## 2. Estructura de la base de datos

El proyecto utiliza SQL Server y trabaja con la base de datos `Ventas_Tech_DB`.

Está compuesta por cuatro tablas principales:

- **ventas:** registra las operaciones comerciales, fechas, cantidades y precios.
- **clientes:** contiene los datos de los clientes.
- **productos:** almacena los artículos comercializados y sus características.
- **categorias:** permite clasificar los productos.

Las tablas se relacionan mediante identificadores y claves foráneas.

## 3. Herramientas utilizadas

- **Microsoft SQL Server:** motor de base de datos.
- **SQL Server Management Studio (SSMS):** entorno para ejecutar y administrar consultas SQL.
- **Microsoft Excel:** archivo de datos de RetailPro.
- **GitHub:** almacenamiento y documentación del proyecto.
- **Power BI:** herramienta destinada a la visualización y análisis de indicadores.

## 4. Consultas SQL desarrolladas

El proyecto incluye consultas orientadas al análisis comercial:

- Resumen ejecutivo mensual: calcula facturación, cantidad de pedidos y ticket promedio.
- Ranking de productos: identifica los productos con mayor facturación y unidades vendidas.
- Clientes recurrentes: analiza la frecuencia de compra y el gasto de los clientes.
- Comparación de facturación: identifica productos por encima o por debajo del promedio.
- Consultas con JOIN: integran información de ventas, clientes, productos y categorías.
- Análisis con LEFT JOIN: permite identificar clientes o productos sin ventas.

## 5. Cómo ejecutar los scripts SQL

1. Instalar Microsoft SQL Server y SQL Server Management Studio.
2. Abrir SSMS y conectarse a la instancia de SQL Server.
3. Abrir el script de creación de la base de datos.
4. Ejecutar el script para crear `Ventas_Tech_DB`, sus tablas y los registros iniciales.
5. Abrir los scripts de consultas SQL.
6. Ejecutar las consultas para obtener los resultados del análisis comercial.

**Importante:** el script de creación elimina las tablas existentes antes de recrearlas. Ejecutarlo puede provocar la pérdida de datos previamente almacenados. Se recomienda realizar una copia de seguridad antes de utilizarlo sobre una base de datos con información que se quiera conservar.

## 6. Objetivo final

El propósito de RetailPro es transformar los datos comerciales en información útil para identificar tendencias, evaluar el desempeño de los productos y clientes, y generar indicadores que respalden las decisiones del negocio.

## 7. Repositorio

Proyecto disponible públicamente en GitHub:

https://github.com/arielsuarezag/Proyecto-Data-Analytics

