# Stage 1: Build
FROM node:18-slim AS builder

WORKDIR /app

COPY package*.json ./
RUN npm install --production

COPY . .

# Stage 2: Final lightweight image
FROM node:18-slim 
WORKDIR /app
COPY --from=builder /app .
EXPOSE 3000
CMD ["node","server.js"]
