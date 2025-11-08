# --- Stage 1: The Build ---
# Use a Node.js image to build your React/Vue/Angular app
FROM node:18-alpine AS build

WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . ./

# This command creates a 'build' folder with your static files
RUN npm run build

# --- Stage 2: The Serve ---
# Use a lightweight NGINX image to serve the static files
FROM nginx:1.25-alpine

# Copy the static files from the 'build' stage
COPY --from=build /app/build /usr/share/nginx/html

# (Optional) If you use client-side routing (React Router),
# you need to tell NGINX to always serve index.html for 404s.
# Copy a custom NGINX config file:
# COPY nginx.conf /etc/nginx/conf.d/default.conf

# NGINX automatically serves on port 80
EXPOSE 80