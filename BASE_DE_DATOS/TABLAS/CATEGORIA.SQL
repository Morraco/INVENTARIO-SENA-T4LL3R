-- TABLA: categoria
CREATE TABLE categoria (
    id_categoria   INT IDENTITY(1,1) PRIMARY KEY,
    nombre         VARCHAR(50) NOT NULL,
    descripcion    VARCHAR(MAX),
    estado         BIT DEFAULT 1,
    fecha_creacion DATETIME DEFAULT GETDATE()
);
INSERT INTO categoria (nombre, descripcion) VALUES
('Proteccion Personal',    'Cascos, mascaras, guantes, botas y ropa de soldador'),
('Maquinas de Soldar',     'Equipos de soldadura MIG, TIG, Electrodo, Oxicorte'),
('Equipo MIG/MAG',         'Accesorios y repuestos para soldadura MIG/MAG'),
('Equipo TIG',             'Accesorios y repuestos para soldadura TIG'),
('Equipo Arco Sumergido',  'Accesorios para soldadura SAW'),
('Oxicorte',               'Sopletes, boquillas, mangueras y reguladores'),
('Consumibles',            'Electrodos, alambre, varillas de aporte y flux'),
('Herramientas',           'Esmeril, piqueta, cepillo de acero y accesorios');
