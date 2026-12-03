# 1. Imagen base: Node.js 22 (LTS) sobre Alpine Linux, ligera
FROM node:22-alpine

# 2. Carpeta de trabajo dentro del contenedor
WORKDIR /app

# 3. Copiar primero los archivos de dependencias (aprovecha la caché de Docker)
COPY package*.json ./

# 4. Instalar solo las dependencias de producción, respetando package-lock.json
RUN npm ci --omit=dev

# 5. Copiar el resto del código de la API
COPY . .

# 6. Variables de entorno y puerto que expone la API
ENV NODE_ENV=production
ENV PORT=3000
EXPOSE 3000

# 7. Ejecutar como usuario sin privilegios (buena práctica de seguridad)
USER node

# 8. Comando de arranque
CMD ["node", "index.js"]