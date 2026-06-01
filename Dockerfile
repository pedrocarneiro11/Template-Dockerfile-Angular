# Stage 1: Build do Angular
FROM node:22-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
# O build sem SSR coloca os arquivos em 'dist/nome-do-projeto/browser'
RUN npm run build --prod

# Stage 2: Servir com Nginx
FROM nginx:alpine
# Lembre-se de ajustar 'frontend-app' para o nome definido no seu angular.json
COPY --from=build /app/dist/frontend/browser /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]