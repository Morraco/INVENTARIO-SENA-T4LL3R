-- TABLA: parametro_sistema
CREATE TABLE parametro_sistema (
    id_parametro        INT IDENTITY(1,1) PRIMARY KEY,
    clave               VARCHAR(50) UNIQUE NOT NULL,
    valor               VARCHAR(200) NOT NULL,
    descripcion         VARCHAR(MAX),
    fecha_actualizacion DATETIME DEFAULT GETDATE()
);
INSERT INTO parametro_sistema (clave, valor, descripcion) VALUES
('nombre_empresa',   'Taller de Soldadura SENA', 'Nombre del taller'),
('nit',             '900123456-1',               'NIT de la empresa'),
('telefono',        '6012345678',                'Telefono principal'),
('ciudad',          'Bogota',                    'Ciudad de operacion');
