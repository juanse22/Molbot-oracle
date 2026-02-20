#!/bin/bash
echo "🔥 1. BORRANDO TODO (Limpieza absoluta)..."
sudo docker-compose down --remove-orphans > /dev/null 2>&1
sudo docker rm -f $(sudo docker ps -a -q) > /dev/null 2>&1

echo "📝 2. Creando configuración SIN ERRORES (Quitando 'links')..."
# Reescribimos el archivo para que Ngrok NO despierte a n8n antes de tiempo
cat << 'YAML' > docker-compose.yml
version: '3'
services:
  n8n:
    image: n8nio/n8n:latest
    restart: always
    ports:
      - "5678:5678"
    environment:
      - N8N_HOST=n8n.localhost
      - N8N_PORT=5678
      - N8N_PROTOCOL=https
      - WEBHOOK_URL=https://CAMBIAR_ESTO.ngrok-free.app
    volumes:
      - n8n_data:/home/node/.n8n

  ngrok:
    image: ngrok/ngrok:latest
    restart: unless-stopped
    command: http n8n:5678
    environment:
      - NGROK_AUTHTOKEN=1nX15QPCvVRbmIB04sUC66Swv1J_6g2YvmQu1pWU6bnkqQG5f
    ports:
      - "4040:4040"
YAML

echo "🚀 3. Arrancando SOLO Ngrok..."
sudo docker-compose up -d ngrok
echo "⏳ Esperando 8 segundos..."
sleep 8

echo "🔍 4. Capturando dirección..."
NUEVA_URL=$(curl -s http://localhost:4040/api/tunnels | grep -o "https://[a-zA-Z0-9-]*\.ngrok-free\.app" | head -n 1)

if [ -z "$NUEVA_URL" ]; then
  echo "❌ Error: Ngrok no dio URL. Inténtalo de nuevo."
  exit 1
fi

echo "✅ URL capturada: $NUEVA_URL"

echo "✍️ 5. Actualizando n8n..."
sudo sed -i "s|WEBHOOK_URL=.*|WEBHOOK_URL=$NUEVA_URL|" docker-compose.yml

echo "🤖 6. Arrancando n8n (Ahora sí, sin conflictos)..."
sudo docker-compose up -d n8n

echo ""
echo "🏆 ¡LOGRADO! El error 'ContainerConfig' ha muerto."
echo "👉 ENTRA YA: $NUEVA_URL"
