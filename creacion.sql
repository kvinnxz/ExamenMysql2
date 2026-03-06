CREATE DATABASE InmobiliariaDB;
USE InmobiliariaDB;

CREATE TABLE Tipos_Propiedad (
    id_tipo INT AUTO_INCREMENT PRIMARY KEY,
    nombre_tipo VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Estados_Propiedad (
    id_estado INT AUTO_INCREMENT PRIMARY KEY,
    nombre_estado VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Personas (
    id_persona INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    identificacion VARCHAR(20) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    email VARCHAR(100),
    direccion VARCHAR(255),
    INDEX idx_persona_nombre (nombre),
    INDEX idx_persona_email (email),
    INDEX idx_persona_identificacion (identificacion)
);


CREATE TABLE Clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL UNIQUE,
    FOREIGN KEY (id_persona) REFERENCES Personas(id_persona)
);


CREATE TABLE Agentes (
    id_agente INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL UNIQUE,
    porcentaje_comision DECIMAL(5,2) DEFAULT 3.00,
    FOREIGN KEY (id_persona) REFERENCES Personas(id_persona)
);

CREATE TABLE Propiedades (
    id_propiedad INT AUTO_INCREMENT PRIMARY KEY,
    direccion VARCHAR(255) NOT NULL,
    ciudad VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio_base DECIMAL(15,2) NOT NULL,
    id_tipo INT,
    id_estado INT,
    FOREIGN KEY (id_tipo) REFERENCES Tipos_Propiedad(id_tipo),
    FOREIGN KEY (id_estado) REFERENCES Estados_Propiedad(id_estado),
    INDEX idx_estado (id_estado),
    INDEX idx_tipo (id_tipo),
    INDEX idx_precio (precio_base),
    INDEX idx_ciudad_precio (ciudad, precio_base),
    INDEX idx_estado_tipo (id_estado, id_tipo)
);

CREATE TABLE Contratos (
    id_contrato INT AUTO_INCREMENT PRIMARY KEY,
    id_propiedad INT,
    id_cliente INT,
    id_agente INT,
    tipo_contrato ENUM('Venta', 'Arriendo') NOT NULL,
    fecha_firma DATE NOT NULL,
    monto_total_acordado DECIMAL(15,2) NOT NULL,
    FOREIGN KEY (id_propiedad) REFERENCES Propiedades(id_propiedad),
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente),
    FOREIGN KEY (id_agente) REFERENCES Agentes(id_agente),
    INDEX idx_tipo_contrato (tipo_contrato),
    INDEX idx_cliente_contrato (id_cliente),
    INDEX idx_agente_contrato (id_agente),
    INDEX idx_fecha_firma (fecha_firma)
);

CREATE TABLE Pagos (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_contrato INT,
    fecha_pago DATETIME DEFAULT CURRENT_TIMESTAMP,
    monto_pagado DECIMAL(15,2) NOT NULL,
    concepto VARCHAR(100),
    FOREIGN KEY (id_contrato) REFERENCES Contratos(id_contrato),
    INDEX idx_pago_contrato (id_contrato),
    INDEX idx_fecha_pago (fecha_pago)
);

CREATE TABLE Auditoria_Propiedades (
    id_audit INT AUTO_INCREMENT PRIMARY KEY,
    id_propiedad INT,
    estado_anterior VARCHAR(50),
    estado_nuevo VARCHAR(50),
    fecha_cambio DATETIME DEFAULT CURRENT_TIMESTAMP,
    usuario_que_cambio VARCHAR(50),
    INDEX idx_auditoria_propiedad (id_propiedad),
    INDEX idx_auditoria_fecha (fecha_cambio)
);

CREATE TABLE Reportes_Pendientes (
    id_reporte INT AUTO_INCREMENT PRIMARY KEY,
    mes_año VARCHAR(20),
    id_contrato INT,
    monto_deuda DECIMAL(15,2),
    fecha_generacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_reporte_mes (mes_año),
    INDEX idx_reporte_contrato (id_contrato)
);