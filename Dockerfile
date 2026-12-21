# Static multi-page site — nginx serves the whole tree directly.
# Build:  docker build -t incorp-static .
# Run:    docker run -p 8080:80 incorp-static
FROM nginx:alpine
COPY . /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
