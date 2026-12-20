# Glendale speed cameras

A phone web app that maps the City of Glendale, CA speed safety camera zones (AB 645 pilot) and warns you when you get close, using your phone's GPS.

Open the GitHub Pages link on your phone, tap **Start alerts**, and allow location access. On iPhone, use Share > Add to Home Screen to get notifications.

Zone geometry comes from the City's program map (Segment_Limits layer). Always follow posted signs.

## Run with Docker

```sh
docker compose up -d --build
```

The app is then served on port 8088. Phones only share GPS with **https** sites, so put it behind an https reverse proxy (for example Nginx Proxy Manager, Caddy, Traefik, or a Cloudflare Tunnel) before opening it on your phone. Plain `http://<server-ip>:8088` will show the map but can't track your location.
