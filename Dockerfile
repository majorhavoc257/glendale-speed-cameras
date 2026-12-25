FROM nginx:1.27-alpine
LABEL org.opencontainers.image.source="https://github.com/majorhavoc257/glendale-speed-cameras"
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html cameras.js flock.js sw.js manifest.webmanifest icon-180.png icon-192.png icon-512.png /usr/share/nginx/html/
EXPOSE 80
HEALTHCHECK CMD wget -qO- http://127.0.0.1/ >/dev/null || exit 1
