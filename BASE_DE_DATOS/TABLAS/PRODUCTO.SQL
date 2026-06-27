-- TABLA: producto
CREATE TABLE producto (
    id_producto         INT IDENTITY(1,1) PRIMARY KEY,
    id_categoria        INT,
    codigo_barras       VARCHAR(50) UNIQUE NOT NULL,
    nombre              VARCHAR(100) NOT NULL,
    descripcion         VARCHAR(MAX),
    precio_costo        DECIMAL(10,2) NOT NULL,
    precio_venta        DECIMAL(10,2) NOT NULL,
    stock_actual        INT DEFAULT 0,
    stock_minimo        INT NOT NULL DEFAULT 0,
    unidad_medida       VARCHAR(20) DEFAULT 'unidad',
    estado              BIT DEFAULT 1,
    fecha_creacion      DATETIME DEFAULT GETDATE(),
    fecha_actualizacion DATETIME DEFAULT GETDATE(),
    CONSTRAINT chk_precio_venta  CHECK (precio_venta > precio_costo),
    CONSTRAINT chk_stock_minimo  CHECK (stock_minimo >= 0),
    CONSTRAINT chk_codigo_barras CHECK (codigo_barras != ''),
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);
-- PROTECCION PERSONAL
INSERT INTO producto (id_categoria,codigo_barras,nombre,descripcion,precio_costo,precio_venta,stock_actual,stock_minimo) VALUES
(1,'PROT-001','Mascara de Soldadura Visor Fijo',        'Mascara protectora con visor oscuro #10',          45000,  65000,  10, 3),
(1,'PROT-002','Careta de Soldadura Automatica',         'Careta con oscurecimiento automatico solar',       180000, 260000,  5, 2),
(1,'PROT-003','Botas Punta de Acero',                   'Botas de seguridad con punta de acero',            85000,  120000, 15, 5),
(1,'PROT-004','Guantes de Soldador Cuero',              'Guantes largos de cuero para soldadura',           18000,   28000, 30, 8),
(1,'PROT-005','Delantal de Cuero Soldador',             'Delantal largo de cuero para proteccion',          55000,   80000, 10, 3),
(1,'PROT-006','Mangas de Cuero para Soldadura',         'Mangas protectoras de cuero para brazos',          22000,   35000, 20, 5),
(1,'PROT-007','Gorra de Soldador (Capucha)',            'Gorra protectora para cabeza bajo el casco',        8000,   13000, 25, 8),
(1,'PROT-008','Lentes de Seguridad Oxicorte',           'Lentes con filtro para oxicorte',                  12000,   20000, 20, 5),
-- MAQUINAS
(2,'MAQ-001', 'Maquina Soldadura MIG 250A',             'Equipo MIG/MAG 250 amperios monofasico',          950000, 1400000,  3, 1),
(2,'MAQ-002', 'Maquina Soldadura TIG 200A',             'Equipo TIG 200 amperios con pedal',               850000, 1250000,  3, 1),
(2,'MAQ-003', 'Soldador de Electrodo 180A',             'Equipo de electrodo revestido 180A',              380000,  560000,  5, 2),
(2,'MAQ-004', 'Equipo Oxicorte Completo',               'Kit completo oxicorte con cilindros',             650000,  950000,  4, 1),
-- MIG/MAG
(3,'MIG-001', 'Bobina Alambre MIG ER70S-6 15kg',        'Alambre continuo MIG/MAG 0.9mm rollo 15kg',       55000,   78000, 20, 5),
(3,'MIG-002', 'Rodillos Impulsores MIG',                'Rodillos de arrastre para alimentador MIG',        12000,   18000, 30,10),
(3,'MIG-003', 'Liner Tubo Guia MIG 3m',                 'Tubo guia para antorcha MIG/MAG 3 metros',         8000,   13000, 25, 8),
(3,'MIG-004', 'Punta de Contacto Cobre MIG 0.9mm',      'Boquilla de contacto de cobre MIG',                3500,    6000, 50,15),
(3,'MIG-005', 'Tobera Difusora de Gas MIG',             'Tobera difusora para antorcha MIG/MAG',            5000,    8500, 40,12),
-- TIG
(4,'TIG-001', 'Antorcha TIG 150A',                      'Antorcha TIG refrigerada por aire 150A',           95000,  140000,  8, 2),
(4,'TIG-002', 'Electrodo Tungsteno 2.4mm Verde',        'Electrodo tungsteno puro 2.4mm x 175mm',           4500,    7500, 60,20),
(4,'TIG-003', 'Boquilla Ceramica TIG N6',               'Boquilla ceramica numero 6 para TIG',              3000,    5500, 50,15),
(4,'TIG-004', 'Back Cap TIG largo',                     'Tapa trasera larga para antorcha TIG',             6000,   10000, 30,10),
(4,'TIG-005', 'Varilla Aporte TIG ER70S 2.4mm',         'Varilla de relleno TIG 2.4mm por kg',             18000,   27000, 25, 8),
-- ARCO SUMERGIDO
(5,'SAW-001', 'Tolva de Flux SAW',                      'Tolva contenedora de flux arco sumergido',        180000,  260000,  5, 2),
(5,'SAW-002', 'Manguera Succion Flux SAW',              'Sistema mangueras recuperacion de flux',            75000,  110000,  8, 3),
(5,'SAW-003', 'Bobina Alambre Electrodo SAW 25kg',      'Alambre electrodo arco sumergido 25kg',           120000,  175000, 10, 3),
-- OXICORTE
(6,'OXI-001', 'Soplete Oxicorte Mango y Cabezal',       'Soplete completo para oxicorte',                   65000,   95000, 12, 4),
(6,'OXI-002', 'Boquilla de Corte Calibre 1',            'Boquilla corte acero hasta 25mm',                  15000,   24000, 30,10),
(6,'OXI-003', 'Boquilla de Soldadura Calibre 2',        'Boquilla soldadura oxiacetilénica',                14000,   22000, 30,10),
(6,'OXI-004', 'Manguera Acetileno 6mm x 5m',            'Manguera roja acetileno con conexiones',           22000,   35000, 20, 6),
(6,'OXI-005', 'Manguera Oxigeno 6mm x 5m',              'Manguera azul oxigeno con conexiones',             22000,   35000, 20, 6),
(6,'OXI-006', 'Manometro Regulador Acetileno',          'Regulador dos escalas para acetileno',             48000,   72000, 10, 3),
(6,'OXI-007', 'Manometro Regulador Oxigeno',            'Regulador dos escalas para oxigeno',               48000,   72000, 10, 3),
(6,'OXI-008', 'Valvula Antirretorno de Llama',          'Valvula seguridad antirretorno oxicorte',          32000,   50000, 15, 5),
-- CONSUMIBLES
(7,'CON-001', 'Electrodo 6013 1/8 x 5kg',               'Electrodo revestido 6013 caja 5kg',                35000,   52000, 40,10),
(7,'CON-002', 'Electrodo 7018 1/8 x 5kg',               'Electrodo bajo hidrogeno 7018 caja 5kg',           42000,   62000, 40,10),
(7,'CON-003', 'Flux SAW 25kg',                          'Polvo fundente para arco sumergido 25kg',          95000,  140000, 15, 5),
-- HERRAMIENTAS
(8,'HER-001', 'Piqueta para Escoria',                   'Piqueta martillo para remocion de escoria',         8000,   13000, 30,10),
(8,'HER-002', 'Cepillo de Acero Soldador',              'Cepillo de cerdas de acero para limpieza',          6000,   10000, 30,10),
(8,'HER-003', 'Esmeril Angular 4.5 pulgadas',           'Amoladora angular 4.5 pulgadas 850W',             120000,  175000, 10, 3),
(8,'HER-004', 'Disco de Corte 4.5 pulgadas',            'Disco abrasivo de corte para esmeril',              4500,    7500, 60,20),
(8,'HER-005', 'Disco de Desbaste 4.5 pulgadas',         'Disco abrasivo de desbaste para esmeril',           5000,    8000, 60,20);
