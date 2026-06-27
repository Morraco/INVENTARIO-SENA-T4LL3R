-- TABLA: inventario
CREATE TABLE inventario (
    id_inventario        INT IDENTITY(1,1) PRIMARY KEY,
    id_producto          INT UNIQUE,
    stock_actual         INT DEFAULT 0,
    stock_minimo         INT DEFAULT 0,
    ubicacion            VARCHAR(100),
    fecha_ultima_entrada DATETIME,
    fecha_ultima_salida  DATETIME,
    estado               BIT DEFAULT 1,
    FOREIGN KEY (id_producto) REFERENCES producto(id_producto)
);
