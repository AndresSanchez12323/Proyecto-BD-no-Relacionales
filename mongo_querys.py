from pymongo import MongoClient
from pprint import pprint

# Conexión a MongoDB
client = MongoClient("mongodb://localhost:27017/")
db = client["test"]  # Nombre de la base de datos

correo_cliente = "ana@example.com"
cliente = db.clientes.find_one({"correo": correo_cliente})

if cliente:
    cliente_pedidos = db.pedidos.find({"cliente_id": cliente["_id"]})
    print(f"Pedidos de {correo_cliente}:")
    for pedido in cliente_pedidos:
        pprint(pedido)
else:
    print(f"Cliente con correo {correo_cliente} no encontrado.")

print("\n" + "="*50 + "\n")

productos_bajo_stock = db.productos.find({"stock": {"$lt": 15}})
print("Productos con stock inferior a 15 unidades:")
for producto in productos_bajo_stock:
    pprint(producto)

print("\n" + "="*50 + "\n")

total_pendiente = db.pedidos.aggregate([
    {"$match": {"estado": "Pendiente"}},
    {"$group": {"_id": None, "total": {"$sum": "$total"}}}
])

total = list(total_pendiente)
if total:
    print(f"Valor total de los pedidos pendientes: {total[0]['total']}")
else:
    print("No hay pedidos pendientes.")
