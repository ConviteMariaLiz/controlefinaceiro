FROM node:22-alpine AS base
WORKDIR /app

COPY package.json package-lock.json* ./
RUN npm install

COPY . .
RUN npm run build

EXPOSE 3000
ENV NODE_ENV=production
# Dentro do container escuta em todas as interfaces; o docker-compose publica so em 127.0.0.1.
CMD ["npx", "next", "start", "-H", "0.0.0.0"]
