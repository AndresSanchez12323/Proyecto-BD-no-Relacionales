USE tienda_online;

db.createCollection("clientes");
db.createCollection("productos");
db.createCollection("pedidos");

// Insertar Clientes
const clienteIds = db.clientes.insertMany([
  {
    nombre: "Ana", apellido: "López", correo: "ana@example.com",
    direccion: { calle: "Calle 10", ciudad: "Medellín", pais: "Colombia" },
    creado_en: new Date()
  },
  {
    nombre: "Luis", apellido: "Pérez", correo: "luis@example.com",
    direccion: { calle: "Carrera 20", ciudad: "Bogotá", pais: "Colombia" },
    creado_en: new Date()
  },
  {
    nombre: "Maria", apellido: "Gómez", correo: "maria@example.com",
    direccion: { calle: "Av 30", ciudad: "Cali", pais: "Colombia" },
    creado_en: new Date()
  }
]).insertedIds;

// Insertar Productos
const productoIds = db.productos.insertMany([
  { nombre: "Laptop", descripcion: "Lenovo ThinkPad", precio: 3500.00, stock: 10 },
  { nombre: "Mouse", descripcion: "Logitech inalámbrico", precio: 50.00, stock: 30 },
  { nombre: "Teclado", descripcion: "Redragon mecánico", precio: 120.00, stock: 15 }
]).insertedIds;

// Insertar Pedidos
db.pedidos.insertMany([
  {
    cliente_id: clienteIds['0'], 
    fecha_hora: new Date(),
    estado: "Pendiente",
    total: 3550.00,
    items: [
      { producto_id: productoIds['0'], nombre_producto: "Laptop", cantidad: 1, precio_unitario: 3500.00, subtotal: 3500.00 },
      { producto_id: productoIds['1'], nombre_producto: "Mouse", cantidad: 1, precio_unitario: 50.00, subtotal: 50.00 }
    ]
  }
]);
