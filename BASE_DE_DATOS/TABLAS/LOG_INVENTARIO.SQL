-- TABLA: log_inventario
CREATE TABLE log_inventario (
    id_log         INT IDENTITY(1,1) PRIMARY KEY,
    id_producto    INT,
    id_usuario     INT,
    accion         VARCHAR(50),
    tabla_afectada VARCHAR(50),
    descripcion    VARCHAR(MAX),
    direccion_ip   VARCHAR(45),
    fecha_hora     DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (id_producto) REFERENCES producto(id_producto),
    FOREIGN KEY (id_usuario)  REFERENCES usuario(id_usuario)
);
