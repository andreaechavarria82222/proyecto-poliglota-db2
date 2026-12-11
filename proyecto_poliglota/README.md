# Proyecto Final: Orquestador Políglota con Agentes de IA

Aplicación de escritorio en **Python + Tkinter** que orquesta un flujo multi-agente (Google Gemini) sobre contenedores **Docker** para detectar, validar, autocorregir, poblar y migrar scripts SQL (**PostgreSQL** o **MySQL**) hacia tres motores NoSQL: **MongoDB**, **Apache Cassandra** y **Neo4j**, ejecutando además las consultas equivalentes en cada motor.

---

## Estructura del Proyecto

```text
proyecto_poliglota/
├── docker-compose.yml               # 5 contenedores: Postgres, MySQL, MongoDB, Cassandra y Neo4j
├── requirements.txt                 # Dependencias de Python
├── .env.example                     # Plantilla de variables de entorno (sin claves reales)
├── .gitignore                       # Exclusión de .env, venv y cachés
├── config.py                        # Capa de configuración y patrones ponderados de dialecto
├── motor_agentes.py                 # Lógica multi-agente (Fases 1 a 6)
├── app_gui.py                       # Interfaz gráfica en Tkinter con hilos en segundo plano
├── ejemplos_sql/                    # Batería de scripts de prueba (3+ tablas con errores intencionales)
│   ├── ejemplo_postgres_con_errores.sql
│   └── ejemplo_mysql_con_errores.sql
├── INFORME_EVIDENCIAS.md            # Plantilla del informe técnico de evidencias
├── 1_iniciar_servidores.bat         # Acceso directo para levantar Docker (Windows)
└── 2_abrir_interfaz.bat             # Acceso directo para abrir la GUI (Windows)
```

---

## Requisitos Previos

- **Python 3.10+** (con `tkinter`, incluido por defecto en Windows).
- **Docker Desktop** instalado y en ejecución.
- Una clave de API de **Google Gemini** (`GEMINI_API_KEY`).

---

## Instalación y Puesta en Marcha

### 1. Configurar variables de entorno
Copia la plantilla `.env.example` como `.env` y coloca tu clave real de Gemini:

```powershell
Copy-Item .env.example .env
```

Edita `.env`:
```env
GEMINI_API_KEY=TU_API_KEY_REAL_AQUI
```

### 2. Instalar dependencias de Python
```powershell
python -m pip install -r requirements.txt
```

### 3. Levantar los 5 contenedores en Docker
```powershell
docker compose up -d
```
*(También puedes hacer doble clic en `1_iniciar_servidores.bat`).*

> **Nota:** Espera aproximadamente **45 a 60 segundos** para que **Apache Cassandra** y **Neo4j** terminen de inicializarse por completo.

### 4. Ejecutar la interfaz gráfica
```powershell
python app_gui.py
```
*(También puedes hacer doble clic en `2_abrir_interfaz.bat`).*

---

## Uso de la Aplicación

1. Haz clic en **"Cargar archivo .sql"** y selecciona cualquiera de los scripts de `ejemplos_sql/` (o usa **"Cargar Demo (con Procedimiento)"**).
2. Selecciona la cantidad de **Registros por tabla** (entre 1 y 50; se recomienda 3 o 5 para pruebas rápidas).
3. Pulsa **"Ejecutar Pipeline Políglota"**.
4. Revisa las 5 pestañas de resultados:
   - **1. Consola y Auditoría:** dialecto detectado, puntajes, patrones encontrados, tablas, PKs, FKs y procedimientos.
   - **2. SQL Corregido y Resultados:** script corregido por el agente y salida de consultas/procedimientos en SQL.
   - **3. MongoDB:** justificación del modelado documental, colecciones creadas y resultados de pipelines `aggregate()`.
   - **4. Apache Cassandra:** justificación de desnormalización/partition keys, tablas CQL y resultados en `cqlsh`.
   - **5. Neo4j:** justificación del grafo, nodos/relaciones creados y consultas Cypher.

---

## Verificación de Datos en los Motores

- **PostgreSQL:** `docker exec -it pg_validador psql -U admin -d sandbox -c "\dt"`
- **MySQL:** `docker exec -it mysql_validador mysql -uroot -psecret sandbox -e "SHOW TABLES;"`
- **MongoDB:** `docker exec -it mongo_destino mongosh migracion_poliglota --eval "show collections"`
- **Apache Cassandra:** `docker exec -it cassandra_destino cqlsh -e "USE migracion_poliglota; DESCRIBE TABLES;"`
- **Neo4j Browser:** abrir [http://localhost:7474](http://localhost:7474) (usuario `neo4j`, contraseña `secret123`) y ejecutar:
  ```cypher
  MATCH (n)-[r]->(m) RETURN n, r, m
  ```
