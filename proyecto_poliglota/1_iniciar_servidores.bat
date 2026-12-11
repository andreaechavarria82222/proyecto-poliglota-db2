@echo off
cd /d "%~dp0"
set PATH=%PATH%;C:\Users\andres\AppData\Local\Programs\DockerDesktop\resources\bin

title Iniciar Servidores Docker (Parte III)
echo ==================================================================
echo  INICIANDO CONTENEDORES (PostgreSQL, MySQL, Mongo, Cassandra, Neo4j)
echo ==================================================================
echo.

docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo Docker Desktop no estaba abierto. Abriendo Docker Desktop...
    start "" "C:\Users\andres\AppData\Local\Programs\DockerDesktop\Docker Desktop.exe"
    echo Esperando a que Docker Desktop inicie el motor...
    :esperar_docker
    timeout /t 5 /nobreak >nul
    docker info >nul 2>&1
    if %errorlevel% neq 0 (
        echo Todavia iniciando Docker... espera unos segundos...
        goto esperar_docker
    )
    echo Docker Desktop ya esta listo.
)

docker compose up -d

echo.
echo ==================================================================
echo  ESTADO DE LOS CONTENEDORES:
echo ==================================================================
docker ps
echo.
echo NOTA: Cassandra tarda entre 45 y 60 segundos en terminar su
echo arranque. Espera ~1 minuto antes de ejecutar el pipeline.
echo Neo4j Browser queda disponible en: http://localhost:7474
echo ==================================================================
pause
