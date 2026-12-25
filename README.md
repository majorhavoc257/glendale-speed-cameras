# LA County speed cameras

A phone web app that maps the speed safety cameras in Los Angeles, Long Beach, Glendale and Malibu (PCH), plus Flock license plate cameras across LA County, and warns you as you approach (at distances you choose), using your phone's GPS.

Open the GitHub Pages link on your phone, tap **Start alerts**, and allow location access. On iPhone, use Share > Add to Home Screen to get notifications.

Speed camera data lives in `cameras.js`; Flock camera locations (from DeFlock / OpenStreetMap) live in `flock.js`. Sources: LADOT Camera System map layer, City of Long Beach device map, City of Glendale segment map, and Malibu's published PCH cross streets (approximate). Each camera is marked as issuing tickets, warnings only, or not active yet, as last published by the city. Always follow posted signs.

## Run with Docker

Prebuilt image (built by GitHub Actions on every push): `ghcr.io/majorhavoc257/glendale-speed-cameras:latest`

```sh
docker compose up -d          # pulls the prebuilt image
docker compose up -d --build  # or build locally
```

The app is then served on port 8088. Phones only share GPS with **https** sites, so put it behind an https reverse proxy (for example Nginx Proxy Manager, Caddy, Traefik, or a Cloudflare Tunnel) before opening it on your phone. Plain `http://<server-ip>:8088` will show the map but can't track your location.
