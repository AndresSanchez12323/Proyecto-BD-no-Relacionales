# Bases de Datos No Relacionales

Proyecto academico del Parcial 1 para una tienda online, con diseno relacional (SQL), conversion a MongoDB y Cassandra, y consultas desde Python.

## Objetivo del problema
Modelar clientes, productos, pedidos y detalle de pedidos; poblar datos de ejemplo; y ejecutar consultas clave en MongoDB y Cassandra.

## Requisitos
- MySQL o MariaDB para el script relacional.
- MongoDB (mongosh) para el script de documentos.
- Apache Cassandra (cqlsh) para el script CQL.
- Python 3.10+ con paquetes:
	- `pymongo`
	- `cassandra-driver`

## Estructura del repositorio
- `tienda_online.sql`: modelo relacional y datos de ejemplo.
- `tienda_online.js`: colecciones e inserciones en MongoDB.
- `tienda_online.cql`: keyspace, tablas e inserciones en Cassandra.
- `mongo_querys.py`: consultas en MongoDB con `pymongo`.
- `cassandra_querys.py`: consultas en Cassandra con `cassandra-driver`.

## Uso rapido

### 1) SQL (MySQL/MariaDB)
```bash
mysql -u root -p < tienda_online.sql
```

### 2) MongoDB
```bash
mongosh < tienda_online.js
```
Nota: `mongo_querys.py` usa la base `test`. Si quieres consultar los datos insertados por `tienda_online.js`, cambia `db = client["test"]` por `db = client["tienda_online"]`.

### 3) Cassandra
```bash
cqlsh -f tienda_online.cql
```
Nota: el script de Python usa el keyspace `tienda_online` y el puerto 9043 (configuracion tipica en Docker). Ajusta el puerto si tu instancia usa el 9042.

### 4) Consultas con Python
Instala dependencias:
```bash
pip install pymongo cassandra-driver
```

MongoDB:
```bash
python mongo_querys.py
```

Cassandra:
```bash
python cassandra_querys.py
```
Nota: `cassandra_querys.py` inserta datos con `uuid()` y luego consulta con UUIDs fijos de ejemplo. Reemplaza esos UUIDs por valores reales de tu tabla para ver resultados.

## Consultas solicitadas (resumen)
- MongoDB: pedidos de un cliente por correo, productos con stock bajo, total de pedidos en estado "Pendiente".
- Cassandra: pedidos por cliente (UUID), producto por UUID, clientes por ciudad.

## Entregables cubiertos por este repo
- Documento de diseno (ver README y scripts).
- Script SQL: `tienda_online.sql`.
- Script MongoDB: `tienda_online.js`.
- Script Cassandra: `tienda_online.cql`.
- Scripts Python: `mongo_querys.py` y `cassandra_querys.py`.

## Hecho por Edwin Andrés Sánchez Orozco - 2025