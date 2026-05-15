CREATE DATABASE tienda_online;

USE tienda_online;

CREATE TABLE Clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    correo VARCHAR(100) UNIQUE,
    calle VARCHAR(100),
    ciudad VARCHAR(50),
    pais VARCHAR(50)
);

CREATE TABLE Productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    descripcion TEXT,
    precio DECIMAL(10,2),
    stock INT
);

CREATE TABLE Pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    fecha_hora DATETIME,
    estado VARCHAR(20),
    total DECIMAL(10,2),
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
);

CREATE TABLE Detalle_Pedido (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_producto INT,
    cantidad INT,
    precio_unitario DECIMAL(10,2),
    FOREIGN KEY (id_pedido) REFERENCES Pedidos(id_pedido),
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
);

INSERT INTO Clientes (nombre, apellido, correo, calle, ciudad, pais)
VALUES ('Ana', 'López', 'ana@example.com', 'Calle 10', 'Medellín', 'Colombia'),
       ('Luis', 'Pérez', 'luis@example.com', 'Carrera 20', 'Bogotá', 'Colombia'),
       ('Maria', 'Gómez', 'maria@example.com', 'Av 30', 'Cali', 'Colombia');

INSERT INTO Productos (nombre, descripcion, precio, stock)
VALUES ('Laptop', 'Laptop Lenovo ThinkPad', 3500.00, 10),
       ('Mouse', 'Mouse inalámbrico Logitech', 50.00, 30),
       ('Teclado', 'Teclado mecánico Redragon', 120.00, 15);

INSERT INTO Pedidos (id_cliente, fecha_hora, estado, total)
VALUES (1, NOW(), 'Pendiente', 3550.00),
       (2, NOW(), 'Procesado', 120.00),
       (3, NOW(), 'Enviado', 50.00);

INSERT INTO Detalle_Pedido (id_pedido, id_producto, cantidad, precio_unitario)
VALUES (1, 1, 1, 3500.00),
       (1, 2, 1, 50.00),
       (2, 3, 1, 120.00),
       (3, 2, 1, 50.00);
