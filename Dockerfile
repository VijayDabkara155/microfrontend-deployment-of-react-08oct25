# ==============================
# Shared Dockerfile for all apps
# ==============================
FROM node:18-alpine

# Accept app path as build argument
ARG APP_PATH
ENV APP_PATH=${APP_PATH}

WORKDIR /app

# Copy only package files first (for caching)
COPY ${APP_PATH}/package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the app
COPY ${APP_PATH} ./

# Build the app (Next.js)
RUN npm run build

# Expose default port
EXPOSE 3000

# Start the app
CMD ["npm", "start"]

