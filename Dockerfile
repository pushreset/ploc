FROM nginx:alpine
# Files carry no version in their name: the browser must ask again after each deploy.
RUN printf 'add_header Cache-Control no-cache;\ngzip on;\ngzip_types text/css application/javascript application/json;\n' > /etc/nginx/conf.d/game.conf
COPY index.html preview.html manifest.json icon.svg icon-512.png *.js /usr/share/nginx/html/
COPY assets /usr/share/nginx/html/assets
COPY concert /usr/share/nginx/html/concert
