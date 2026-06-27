-- TABLA: usuario
CREATE TABLE usuario (
    id_usuario      INT IDENTITY(1,1) PRIMARY KEY,
    nombre_completo VARCHAR(100) NOT NULL,
    username        VARCHAR(50) UNIQUE NOT NULL,
    password_hash   VARCHAR(255) NOT NULL,
    email           VARCHAR(100),
    rol             VARCHAR(20) DEFAULT 'bodeguero',
    estado          BIT DEFAULT 1,
    fecha_creacion  DATETIME DEFAULT GETDATE()
);
INSERT INTO usuario (nombre_completo, username, password_hash, email, rol) VALUES
('Administrador Sistema', 'admin',    'admin123',   'admin@tallersena.edu.co',    'administrador'),
('Juan Soldador',         'jsoldador','juan123',    'juan@tallersena.edu.co',     'bodeguero'),
('Maria Inventarios',     'minv',     'maria123',   'maria@tallersena.edu.co',    'inventario');
