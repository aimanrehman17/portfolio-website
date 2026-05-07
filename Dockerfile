# Use lightweight nginx base image
FROM nginx:alpine

# Set working directory
WORKDIR /usr/share/nginx/html

# Copy portfolio files
COPY index.html .

# Expose port 8081
EXPOSE 8081

# Modify nginx config to listen on port 8081
RUN sed -i 's/listen       80;/listen       8081;/g' /etc/nginx/conf.d/default.conf

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
