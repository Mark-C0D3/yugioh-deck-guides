# Yu-Gi-Oh! Deck-Guides – statische Seite mit nginx ausliefern
FROM nginx:1.27-alpine

# Nur die Dateien der Seite ins Image kopieren
COPY index.html data.js /usr/share/nginx/html/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s CMD wget -qO- http://127.0.0.1/ >/dev/null || exit 1
