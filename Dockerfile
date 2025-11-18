# Etapa base
FROM node:20-alpine AS base

WORKDIR /app

# Instalar pnpm
RUN npm install -g pnpm

# Copiar archivos de proyecto
COPY package.json pnpm-lock.yaml* ./

# Instalar dependencias
RUN pnpm install 

# Copiar código fuente
COPY . .

# Generar cliente de Prisma
RUN pnpm prisma generate

# Exponer el puerto del backend
EXPOSE 4000

# Comando de inicio (puede ser start o dev)
CMD ["pnpm", "start"]
