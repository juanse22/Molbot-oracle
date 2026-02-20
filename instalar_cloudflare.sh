#!/bin/bash
echo "🔥 1. BORRANDO TODO EL SISTEMA VIEJO..."
sudo docker-compose down --remove-orphans > /dev/null 2>&1
sudo docker rm -f $(sudo docker ps -a -q) > /dev/null 2>&1

echo "📝 2. Creando configuración PROFESIONAL (Cloudflare + n8n)..."
cat << 'YAML' > docker-compose.yml
version: '3'
services:
  n8n:
    image: n8nio/n8n:latest
    restart: always
    ports:
      - "5678:5678"
    environment:
      - N8N_HOST=n8n.juanse.tech
      - N8N_PORT=5678
      - N8N_PROTOCOL=https
      - WEBHOOK_URL=https://n8n.juanse.tech
      - NODE_ENV=production
    volumes:
      - n8n_data:/home/node/.n8n

  cloudflared:
    image: cloudflare/cloudflared:latest
    restart: always
    command: tunnel run
    environment:
      - TUNNEL_TOKEN=eyJhIjoiZWY4ZjlmMzhhMmRkN2Y4NGIwNzg5NGM1OWMwOTE3NGEiLCJ0IjoiYTU0MjIzZjgtZDM0MS00NGYwLThmOTYtMDEwMzU2MzhmNmM4IiwicyI6Ill6UTBOREUxT1RjdE9UQTVZUzAwWTJWaExXRmtNRGt0WldFMU5EaGlZbUU1WTJJMCJ9

volumes:
  n8n_data:
YAML

echo "🚀 3. Encendiendo el nuevo sistema..."
sudo docker-compose up -d

echo ""
echo "✅ ¡INSTALACIÓN COMPLETADA!"
echo "📡 Tu servidor está hablando con Cloudflare."
echo "👉 AHORA VE AL PASO 2 para conectar el dominio."
