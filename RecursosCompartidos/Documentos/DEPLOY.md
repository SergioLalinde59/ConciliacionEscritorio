# Guía de Despliegue (Deployment)

Para actualizar el servidor con los últimos cambios de GitHub, sigue estos pasos:

1. **Conectarse al servidor** (vía SSH).
2. **Navegar a la carpeta del proyecto**:
   ```bash
   cd /ruta/a/tu/proyecto
   ```
3. **Descargar los cambios**:
   ```bash
   git pull
   ```
4. **Reconstruir los contenedores** (para aplicar cambios):
   ```bash
   docker-compose up --build -d
   ```
