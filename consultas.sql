USE InmobiliariaDB;
-- Consulta 1:
-- Mostrar el precio promedio, máximo y mínimo de las propiedades agrupadas por ciudad 
SELECT ciudad,
    ROUND(AVG(precio_base), 2) AS precio_promedio,
    MAX(precio_base)           AS precio_maximo,
    MIN(precio_base)           AS precio_minimo,
    COUNT(*)                   AS total_propiedades
FROM Propiedades
GROUP BY ciudad
ORDER BY precio_promedio DESC;

-- Consulta 2: 
-- Listar las propiedades disponibles para arriendo cuyo precio esté entre 800000 y 2000000
SELECT p.direccion, p.ciudad, p.precio_base, t.nombre_tipo
FROM Propiedades p
JOIN Tipos_Propiedad t ON p.id_tipo = t.id_tipo
JOIN Estados_Propiedad e ON p.id_estado = e.id_estado
WHERE e.nombre_estado = 'Disponible'
  AND p.precio_base BETWEEN 800000 AND 2000000;


-- Consulta 3: 
-- Mostrar las propiedades que incluyen la palabra “Parque” en su dirección
SELECT p.direccion, p.ciudad, p.precio_base, e.nombre_estado, t.nombre_tipo
FROM Propiedades p
JOIN Estados_Propiedad e ON p.id_estado = e.id_estado
JOIN Tipos_Propiedad t ON p.id_tipo = t.id_tipo
WHERE p.direccion LIKE '%Parque%';


-- Consulta 4:
-- Listar el nombre del agente inmobiliario, la cantidad de propiedades que administra y 
-- la ciudad principal donde las tiene
SELECT per.nombre AS agente, COUNT(c.id_contrato) 
AS propiedades_administradas,p.ciudad AS ciudad_principal
FROM Agentes a
JOIN Personas per ON a.id_persona = per.id_persona
JOIN Contratos c ON a.id_agente = c.id_agente
JOIN Propiedades p ON c.id_propiedad = p.id_propiedad
GROUP BY a.id_agente, per.nombre, p.ciudad
ORDER BY propiedades_administradas DESC;


-- Consulta 5: 
-- Obtener las 5 propiedades más costosas y su respectivo cliente si ya fueron arrendadas
SELECT  p.direccion, p.ciudad, p.precio_base, t.nombre_tipo, per.nombre  AS cliente_arrendatario
FROM Propiedades p
JOIN Tipos_Propiedad t ON p.id_tipo = t.id_tipo
LEFT JOIN Contratos c ON p.id_propiedad = c.id_propiedad AND c.tipo_contrato = 'Arriendo'
LEFT JOIN Clientes cl ON c.id_cliente = cl.id_cliente
LEFT JOIN Personas per ON cl.id_persona = per.id_persona
ORDER BY p.precio_base DESC LIMIT 5;

-- vista 1
CREATE VIEW vista_precios_por_ciudad AS
SELECT ciudad,
    ROUND(AVG(precio_base), 2) AS precio_promedio,
    MAX(precio_base)           AS precio_maximo,
    MIN(precio_base)           AS precio_minimo,
    COUNT(*)                   AS total_propiedades
FROM Propiedades GROUP BY ciudad;
-- consulta de la vitsa
SELECT * FROM vista_precios_por_ciudad ORDER BY precio_promedio DESC;


-- vista 2
CREATE VIEW vista_propiedades_arrendadas AS
SELECT p.id_propiedad, p.direccion, p.ciudad, p.precio_base, t.nombre_tipo, per.nombre  
AS cliente_arrendatario, c.fecha_firma
FROM Propiedades p
JOIN Tipos_Propiedad t ON p.id_tipo = t.id_tipo
LEFT JOIN Contratos c ON p.id_propiedad = c.id_propiedad AND c.tipo_contrato = 'Arriendo'
LEFT JOIN Clientes cl ON c.id_cliente = cl.id_cliente
LEFT JOIN Personas per ON cl.id_persona = per.id_persona;
-- consluta vista 2
SELECT * FROM vista_propiedades_arrendadas ORDER BY precio_base DESC LIMIT 5;