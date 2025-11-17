# Step 1: Build stage - Clone repo & build
FROM node:18 AS build-stage
WORKDIR /app

RUN apt-get update && apt-get install -y git

# Clone your frontend repo
RUN git clone https://github.com/suneethabulla/hospital-frontend.git .

# Install and build
RUN npm install
RUN npm run build

# Step 2: Serve using Nginx
FROM nginx:alpine

# Clean default nginx directory
RUN rm -rf /usr/share/nginx/html/*

# Copy frontend build files
COPY --from=build-stage /app/dist /usr/share/nginx/html/

# Optional custom nginx config
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
