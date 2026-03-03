# Use a lightweight Node.js image
FROM node:18-slim

# Set the working directory
WORKDIR /app

# Install y-websocket globally so the binary is available
RUN npm install -g y-websocket

# Render provides a $PORT environment variable automatically
# We tell the server to listen on that port
ENV PORT=10000
EXPOSE 10000

# Start the server
# HOST=0.0.0.0 is required for the service to be reachable externally
CMD ["npx", "y-websocket"]
