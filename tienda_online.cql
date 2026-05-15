-- Crear Keyspace y usarlo
CREATE KEYSPACE IF NOT EXISTS tienda_online WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};

USE tienda_online;

-- Crear tabla clientes
CREATE TABLE IF NOT EXISTS clientes (
    id_cliente UUID PRIMARY KEY,
    nombre text,
    apellido text,
    correo text,
    ciudad text,
    pais text
);

-- Crear tabla productos
CREATE TABLE IF NOT EXISTS productos (
    id_producto UUID PRIMARY KEY,
    nombre text,
    descripcion text,
    precio decimal,
    stock int
);

-- Crear tabla pedidos
CREATE TABLE IF NOT EXISTS pedidos (
    id_cliente UUID,
    id_pedido UUID,
    fecha_hora timestamp,
    estado text,
    total decimal,
    PRIMARY KEY (id_cliente, id_pedido)
);

-- Crear tabla detalles_pedido
CREATE TABLE IF NOT EXISTS detalles_pedido (
    id_pedido UUID,
    id_producto UUID,
    cantidad int,
    precio_unitario decimal,
    PRIMARY KEY (id_pedido, id_producto)
);

-- Insertar clientes
-- El UUID se genera dinámicamente con uuid()
INSERT INTO clientes (id_cliente, nombre, apellido, correo, ciudad, pais)
VALUES (uuid(), 'Ana', 'López', 'ana@example.com', 'Medellín', 'Colombia');

INSERT INTO clientes (id_cliente, nombre, apellido, correo, ciudad, pais)
VALUES (uuid(), 'Luis', 'Pérez', 'luis@example.com', 'Bogotá', 'Colombia');

INSERT INTO clientes (id_cliente, nombre, apellido, correo, ciudad, pais)
VALUES (uuid(), 'Maria', 'Gómez', 'maria@example.com', 'Cali', 'Colombia');

-- Insertar productos
-- El UUID se genera dinámicamente con uuid()
INSERT INTO productos (id_producto, nombre, descripcion, precio, stock)
VALUES (uuid(), 'Laptop', 'Lenovo ThinkPad', 3500.00, 10);

INSERT INTO productos (id_producto, nombre, descripcion, precio, stock)
VALUES (uuid(), 'Mouse', 'Logitech inalámbrico', 50.00, 30);

INSERT INTO productos (id_producto, nombre, descripcion, precio, stock)
VALUES (uuid(), 'Teclado', 'Redragon mecánico', 120.00, 15);

-- Insertar pedidos (reemplazar UUID de cliente generado)
-- Ejemplo de pedidos con UUID generados dinámicamente
-- Debes obtener estos UUID después de insertar los clientes

INSERT INTO pedidos (id_cliente, id_pedido, fecha_hora, estado, total)
VALUES (/* id_cliente generado para 'Ana López' */, uuid(), toTimestamp(now()), 'Pendiente', 3550.00);

INSERT INTO pedidos (id_cliente, id_pedido, fecha_hora, estado, total)
VALUES (/* id_cliente generado para 'Luis Pérez' */, uuid(), toTimestamp(now()), 'Procesado', 120.00);

INSERT INTO pedidos (id_cliente, id_pedido, fecha_hora, estado, total)
VALUES (/* id_cliente generado para 'Maria Gómez' */, uuid(), toTimestamp(now()), 'Enviado', 50.00);

-- Insertar detalles de pedido (reemplazar UUID generados dinámicamente)
-- Usar los UUID generados de los productos y pedidos

INSERT INTO detalles_pedido (id_pedido, id_producto, cantidad, precio_unitario)
VALUES (/* id_pedido generado para el primer pedido */, /* id_producto de 'Laptop' */, 1, 3500.00);

INSERT INTO detalles_pedido (id_pedido, id_producto, cantidad, precio_unitario)
VALUES (/* id_pedido generado para el primer pedido */, /* id_producto de 'Mouse' */, 1, 50.00);

INSERT INTO detalles_pedido (id_pedido, id_producto, cantidad, precio_unitario)
VALUES (/* id_pedido generado para el segundo pedido */, /* id_producto de 'Teclado' */, 1, 120.00);
