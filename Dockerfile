# Dockerfile (dev) - Vite
FROM node:20-alpine
WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .

# Default port (can be overridden)
ENV PORT=3000

EXPOSE $PORT

# Run Vite dev server
CMD ["npm", "start"]
