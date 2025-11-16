FROM node:18-alpine

WORKDIR /app

# Install dependencies
COPY backend/package*.json ./
RUN npm install

# Copy backend code
COPY backend/ .

# Expose port
EXPOSE 5000

# Start server
CMD ["node", "server.js"]

