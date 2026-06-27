-- TABLA: producto_proveedor
CREATE TABLE producto_proveedor (
    id_producto          INT,
    id_proveedor         INT,
    precio_compra_actual DECIMAL(10,2),
    ultima_actualizacion DATETIME DEFAULT GETDATE(),
    PRIMARY KEY (id_producto, id_proveedor),
    FOREIGN KEY (id_producto)  REFERENCES producto(id_producto),
    FOREIGN KEY (id_proveedor) REFERENCES proveedor(id_proveedor)
);
