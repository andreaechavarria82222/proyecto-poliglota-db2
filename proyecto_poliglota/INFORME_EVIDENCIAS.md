# Informe Técnico de Evidencias — Proyecto Final de Persistencia Políglota

- **Asignatura:** Bases de Datos II
- **Docente:** Manolo Pájaro Borrás
- **Estudiante(s):** *(Escribe aquí tu nombre completo)*
- **Fecha:** *(Escribe aquí la fecha)*

---

## 1. Arquitectura y Contenedores Docker
Captura de pantalla ejecutando `docker ps` mostrando los 5 contenedores activos (`pg_validador`, `mysql_validador`, `mongo_destino`, `cassandra_destino` y `neo4j_destino`):

> *(Insertar captura de `docker ps` aquí)*

---

## 2. Ejecución en la Interfaz Gráfica (Tkinter)

### 2.1 Carga de script con errores intencionales y Auditoría (Pestaña 1)
Captura de la ventana cargando `ejemplos_sql/ejemplo_postgres_con_errores.sql` (o `ejemplo_mysql_con_errores.sql`) mostrando:
- Detección automática del dialecto y puntaje obtenido.
- Detección del error y autocorrección por el agente Gemini.
- Resumen de tablas, llaves primarias (PK), llaves foráneas (FK) y procedimientos.

> *(Insertar captura de la Pestaña 1 aquí)*

### 2.2 SQL Corregido y Resultados en Motor Relacional (Pestaña 2)
Captura de la Pestaña 2 con el script corregido y los resultados de las consultas/procedimientos ejecutados.

> *(Insertar captura de la Pestaña 2 aquí)*

---

## 3. Verificación en los Motores de Destino

### 3.1 Motor Relacional (PostgreSQL / MySQL — DBeaver o consola)
Comando de verificación rápida:
```powershell
# PostgreSQL
docker exec -it pg_validador psql -U admin -d sandbox -c "\dt" -c "SELECT * FROM clientes LIMIT 5;"

# MySQL
docker exec -it mysql_validador mysql -uroot -psecret sandbox -e "SHOW TABLES; SELECT * FROM autores LIMIT 5;"
```

> *(Insertar captura de DBeaver o terminal SQL aquí)*

### 3.2 MongoDB (Pestaña 3 + MongoDB Compass / `mongosh`)
Comando de verificación rápida:
```powershell
docker exec -it mongo_destino mongosh migracion_poliglota --eval "db.getCollectionNames().forEach(c => { print('--- ' + c + ' ---'); printjson(db[c].find().limit(2).toArray()); })"
```

> *(Insertar captura de Pestaña 3 y `mongosh` / MongoDB Compass aquí)*

### 3.3 Apache Cassandra (Pestaña 4 + `cqlsh`)
Comando de verificación rápida:
```powershell
docker exec -it cassandra_destino cqlsh -e "USE migracion_poliglota; DESCRIBE TABLES;"
```

> *(Insertar captura de Pestaña 4 y `cqlsh` aquí)*

### 3.4 Neo4j (Pestaña 5 + Grafo visual en Neo4j Browser)
Abrir `http://localhost:7474` (usuario `neo4j`, contraseña `secret123`) y ejecutar:
```cypher
MATCH (n)-[r]->(m) RETURN n, r, m
```

> *(Insertar captura de Pestaña 5 y grafo visual de Neo4j Browser aquí)*

---

## 4. Conclusiones
- **PostgreSQL / MySQL** garantizan integridad referencial estricta (PK/FK) y ejecución transaccional de procedimientos almacenados.
- **MongoDB** simplifica las lecturas jerárquicas embebiendo relaciones 1:N en un solo documento JSON.
- **Apache Cassandra** elimina los `JOIN` mediante tablas desnormalizadas orientadas a consultas.
- **Neo4j** permite explorar visualmente las relaciones entre entidades mediante nodos y aristas con Cypher.
