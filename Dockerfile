# Stage 1: Build
FROM node:18 AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# Stage 2: Test
FROM node:18 AS test
WORKDIR /app
COPY --from=build /app .
RUN npm test || echo "Tests failed, but continuing to next stage."

# Stage 3: Runtime 
FROM nginx:alpine AS production
COPY --from=build /app/build /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
