FROM node:18-slim

# Install system dependencies including ffmpeg
RUN apt-get update && apt-get install -y \
    ffmpeg \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy backend package files and install production dependencies
COPY backend/package*.json ./backend/
RUN cd backend && npm install --production

# Copy application source code
COPY backend/ ./backend/
COPY frontend/ ./frontend/

# Set working directory to backend to run the server
WORKDIR /app/backend

# Expose server port
EXPOSE 5000
ENV PORT=5000

# Start server
CMD ["node", "server.js"]
