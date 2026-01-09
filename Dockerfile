FROM nginx:alpine

# Copy all static files to the nginx html directory
COPY . /usr/share/nginx/html

# Expose port 80
EXPOSE 80

# The default nginx command will start the server
