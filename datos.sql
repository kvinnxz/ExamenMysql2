USE InmobiliariaDB;

INSERT INTO Tipos_Propiedad (nombre_tipo) VALUES 
('Casa'), 
('Apartamento'), 
('Local Comercial'),
('Bodega');

INSERT INTO Estados_Propiedad (nombre_estado) VALUES 
('Disponible'), 
('Arrendada'), 
('Vendida'),
('En Mantenimiento');

INSERT INTO Personas (nombre, identificacion, telefono, email, direccion) VALUES
('Juan Pérez',          '10203040', '555-0101', 'juan.perez@email.com',      'Calle 10 #45-12'),
('María García',        '50607080', '555-0202', 'maria.g@email.com',         'Av. Siempre Viva 123'),
('Carlos Ruiz',         '90102030', '555-0303', 'c.ruiz@email.com',          'Carrera 7 #100-20'),
('Agente Espectacular', '888888',   '555-0401', 'agente1@inmobiliaria.com',  'Oficina Central'),
('Agente Eficiente',    '999999',   '555-0402', 'agente2@inmobiliaria.com',  'Oficina Central');

INSERT INTO Clientes (id_persona) VALUES (1), (2), (3);

INSERT INTO Agentes (id_persona, porcentaje_comision) VALUES
(4, 3.50),
(5, 4.00);

INSERT INTO Propiedades (direccion, ciudad, descripcion, precio_base, id_tipo, id_estado) VALUES
('Calle 50 #10-20',          'Bogotá',      'Casa de 3 pisos con piscina',   500000000.00, 1, 1),
('Carrera 15 #80-10',        'Medellín',    'Apto moderno vista al norte',   350000000.00, 2, 1),
('Centro Comercial Local 5', 'Bogotá',      'Local comercial remodelado',    120000000.00, 3, 1),
('Zona Industrial Bodega 1', 'Cali',        'Bodega de alto impacto',        800000000.00, 4, 1),
('Av. El Parque #22-10',     'Bogotá',      'Apto cerca al parque principal', 950000.00,  2, 1),
('Calle Parque Norte #5-8',  'Medellín',    'Casa frente al parque',        1800000.00,   1, 1),
('Carrera 30 #45-60',        'Cali',        'Apto económico zona norte',    1200000.00,   2, 1),
('Calle 100 #15-20',         'Bogotá',      'Apto de lujo con vista',       2500000.00,   2, 2);

INSERT INTO Contratos (id_propiedad, id_cliente, id_agente, tipo_contrato, fecha_firma, monto_total_acordado) VALUES
(1, 1, 1, 'Venta',   '2023-12-01', 480000000.00),
(3, 2, 2, 'Arriendo','2023-12-15',   2500000.00);

INSERT INTO Pagos (id_contrato, monto_pagado, concepto) VALUES
(1, 100000000.00, 'Cuota inicial de venta'),
(2,   1000000.00, 'Abono primer mes de arriendo');