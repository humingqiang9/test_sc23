FROM ubuntu:latest

# Crear un punto de montaje de volumen
VOLUME ["/app/data"]

# Directorio de trabajo
WORKDIR /app

# Comando por defecto
CMD ["bash"]