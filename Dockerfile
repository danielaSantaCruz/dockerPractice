# # Base Image
# FROM python:3.12-slim
# # Set Workspace
# WORKDIR /app
# # Copy files into /app
# COPY requirements.txt .
# # Run requirements to install
# RUN pip install --no-cache-dir -r requirements.txt
# # Empty copy
# COPY . .
# # Env var definition
# ENV PORT=5000
# # Expose the port 5000
# EXPOSE 5000
# # Startup command
# CMD ["python", "app.py"]

# Imagen base
FROM node:20-slim

# Directorio de trabajo dentro del contenedor
WORKDIR /app

# Copiar primero package.json (y lockfile si existe)
COPY package*.json ./

# Instalar dependencias
RUN npm install --production

# Copiar el resto de los archivos
COPY . .

# Definir variable de entorno
ENV PORT=3000

# Exponer el puerto
EXPOSE 3000

# Comando de inicio
CMD ["npm", "start"]