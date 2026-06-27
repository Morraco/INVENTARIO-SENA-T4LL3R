-- TABLA: proveedor
CREATE TABLE proveedor (
    id_proveedor    INT IDENTITY(1,1) PRIMARY KEY,
    nombre_empresa  VARCHAR(100) NOT NULL,
    nombre_contacto VARCHAR(100),
    telefono        VARCHAR(20),
    email           VARCHAR(100),
    direccion       VARCHAR(200),
    estado          BIT DEFAULT 1,
    fecha_creacion  DATETIME DEFAULT GETDATE()
);
INSERT INTO proveedor (nombre_empresa, nombre_contacto, telefono, email, direccion) VALUES
('Lincoln Electric Colombia', 'Carlos Mendez',   '3001234567', 'ventas@lincoln.com.co',  'Bogota, Zona Industrial'),
('ESAB Colombia',             'Ana Torres',      '3109876543', 'info@esab.com.co',        'Medellin, Centro'),
('Miller Soldaduras',         'Pedro Ramirez',   '3205551234', 'pedidos@miller.com.co',   'Cali, Norte'),
('Soldaduras Indura',         'Maria Gonzalez',  '3154445678', 'indura@soldaduras.com.co','Bogota, Kennedy');
