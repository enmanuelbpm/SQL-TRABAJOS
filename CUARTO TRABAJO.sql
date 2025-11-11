CREATE TABLE Clientes (
  id_cliente INT PRIMARY KEY,
  nombre VARCHAR(100),
  correo VARCHAR(100)
);

CREATE TABLE Productos (
  cod_producto INT PRIMARY KEY,
  nombre VARCHAR(100),
  descripcion VARCHAR(150),
  precio DECIMAL(10,2)
);

CREATE TABLE Pedidos (
  id_pedido INT PRIMARY KEY,
  id_cliente INT,
  fecha_pedido DATE,
  FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
);

CREATE TABLE Detalle_Pedido (
  id_detalle INT PRIMARY KEY,
  id_pedido INT,
  cod_producto INT,
  cantidad INT,
  FOREIGN KEY (id_pedido) REFERENCES Pedidos(id_pedido),
  FOREIGN KEY (cod_producto) REFERENCES Productos(cod_producto)
);
