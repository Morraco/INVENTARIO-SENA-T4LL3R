-- TABLA: movimiento_inventario
CREATE TABLE movimiento_inventario (
    id_movimiento    INT IDENTITY(1,1) PRIMARY KEY,
    id_producto      INT,
    tipo_movimiento  VARCHAR(20) NOT NULL CHECK (tipo_movimiento IN ('ENTRADA','SALIDA','AJUSTE','DEVOLUCION')),
    cantidad         INT NOT NULL,
    motivo           VARCHAR(200),
    fecha_movimiento DATETIME DEFAULT GETDATE(),
    id_usuario       INT,
    CONSTRAINT chk_cantidad CHECK (cantidad > 0),
    FOREIGN KEY (id_producto) REFERENCES producto(id_producto),
    FOREIGN KEY (id_usuario)  REFERENCES usuario(id_usuario)
);
