from cassandra.cluster import Cluster
from cassandra.query import SimpleStatement
import uuid  # Necesario para manejar UUIDs

# Conexión a Cassandra
cluster = Cluster(['127.0.0.1'], port=9043)  # Conexión al puerto 9043 de Cassandra en Docker
session = cluster.connect('tienda_online')  # Conectar a la keyspace 'tienda_online'


# Función para insertar datos en clientes
def insertar_clientes():
    # Insertar clientes con UUID generados dinámicamente
    query = SimpleStatement("""
        INSERT INTO clientes (id_cliente, nombre, apellido, correo, ciudad, pais)
        VALUES (uuid(), 'Ana', 'López', 'ana@example.com', 'Medellín', 'Colombia')
    """)
    session.execute(query)

    query = SimpleStatement("""
        INSERT INTO clientes (id_cliente, nombre, apellido, correo, ciudad, pais)
        VALUES (uuid(), 'Luis', 'Pérez', 'luis@example.com', 'Bogotá', 'Colombia')
    """)
    session.execute(query)

    query = SimpleStatement("""
        INSERT INTO clientes (id_cliente, nombre, apellido, correo, ciudad, pais)
        VALUES (uuid(), 'Maria', 'Gómez', 'maria@example.com', 'Cali', 'Colombia')
    """)
    session.execute(query)


# Función para insertar productos
def insertar_productos():
    # Insertar productos con UUID generados dinámicamente
    query = SimpleStatement("""
        INSERT INTO productos (id_producto, nombre, descripcion, precio, stock)
        VALUES (uuid(), 'Laptop', 'Lenovo ThinkPad', 3500.00, 10)
    """)
    session.execute(query)

    query = SimpleStatement("""
        INSERT INTO productos (id_producto, nombre, descripcion, precio, stock)
        VALUES (uuid(), 'Mouse', 'Logitech inalámbrico', 50.00, 30)
    """)
    session.execute(query)

    query = SimpleStatement("""
        INSERT INTO productos (id_producto, nombre, descripcion, precio, stock)
        VALUES (uuid(), 'Teclado', 'Redragon mecánico', 120.00, 15)
    """)
    session.execute(query)


# Función para insertar pedidos
def insertar_pedidos():
    # Insertar pedidos con UUID generados dinámicamente
    query = SimpleStatement("""
        INSERT INTO pedidos (id_cliente, id_pedido, fecha_hora, estado, total)
        VALUES (uuid(), uuid(), toTimestamp(now()), 'Pendiente', 3550.00)
    """)
    session.execute(query)

    query = SimpleStatement("""
        INSERT INTO pedidos (id_cliente, id_pedido, fecha_hora, estado, total)
        VALUES (uuid(), uuid(), toTimestamp(now()), 'Procesado', 120.00)
    """)
    session.execute(query)

    query = SimpleStatement("""
        INSERT INTO pedidos (id_cliente, id_pedido, fecha_hora, estado, total)
        VALUES (uuid(), uuid(), toTimestamp(now()), 'Enviado', 50.00)
    """)
    session.execute(query)


# Función para insertar detalles de pedido
def insertar_detalles_pedido():
    # Insertar detalles de los pedidos
    query = SimpleStatement("""
        INSERT INTO detalles_pedido (id_pedido, id_producto, cantidad, precio_unitario)
        VALUES (uuid(), uuid(), 1, 3500.00)
    """)
    session.execute(query)

    query = SimpleStatement("""
        INSERT INTO detalles_pedido (id_pedido, id_producto, cantidad, precio_unitario)
        VALUES (uuid(), uuid(), 1, 50.00)
    """)
    session.execute(query)

    query = SimpleStatement("""
        INSERT INTO detalles_pedido (id_pedido, id_producto, cantidad, precio_unitario)
        VALUES (uuid(), uuid(), 1, 120.00)
    """)
    session.execute(query)


# Función para consultar los pedidos de un cliente específico
def consultar_pedidos(cliente_id):
    query = SimpleStatement("""
        SELECT * FROM pedidos WHERE id_cliente = %s
    """)
    pedidos = session.execute(query, [cliente_id])

    print(f"Pedidos del cliente con UUID {cliente_id}:")
    for pedido in pedidos:
        print(pedido)


# Función para consultar un producto dado su UUID
def consultar_producto(producto_id):
    query = SimpleStatement("""
        SELECT * FROM productos WHERE id_producto = %s
    """)
    producto = session.execute(query, [producto_id])

    print(f"Información del producto con UUID {producto_id}:")
    for p in producto:
        print(p)


# Función para listar clientes en una ciudad específica
def listar_clientes_por_ciudad(ciudad):
    query = SimpleStatement("""
        SELECT * FROM clientes WHERE ciudad = %s ALLOW FILTERING
    """)
    clientes_ciudad = session.execute(query, [ciudad])

    print(f"Clientes registrados en {ciudad}:")
    for cliente in clientes_ciudad:
        print(cliente)


# Insertar datos de ejemplo
insertar_clientes()
insertar_productos()
insertar_pedidos()
insertar_detalles_pedido()

# Realizar consultas
cliente_id = uuid.UUID('00000000-0000-0000-0000-000000000001')  # Reemplaza con un UUID de cliente real
producto_id = uuid.UUID('00000000-0000-0000-0000-000000000001')  # Reemplaza con un UUID de producto real

# Consultas de ejemplo
consultar_pedidos(cliente_id)
consultar_producto(producto_id)
listar_clientes_por_ciudad('Medellín')

# Cerrar la conexión
cluster.shutdown()
