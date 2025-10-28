FROM mongo:latest

# Copiamos scripts de inicialización (se ejecutan una vez cuando la BD se inicializa)
COPY init/ /docker-entrypoint-initdb.d/

# La imagen oficial ya define ENTRYPOINT/CMD