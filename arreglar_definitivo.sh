#!/bin/bash
echo "🔥 1. Limpieza total..."
sudo docker-compose down --remove-orphans > /dev/null 2>&1
sudo docker rm -f $(sudo docker ps -a -q) > /dev/null 2>&1

echo "📝 2. Creando archivo CORRECTO (con volúmenes)..."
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

# ESTA FUE LA PARTE QUE FALTABA ANTES:
volumes:
  n8n_data:
YAML

echo "🚀 3. Encendiendo Ngrok..."
sudo docker-compose up -d ngrok
echo "⏳ Esperando 8 segundos..."
sleep 8

echo "🔍 4. Buscando tu enlace..."
NUEVA_URL=$(curl -s http://localhost:4040/api/tunnels | grep -o "https://[a-zA-Z0-9-]*\.ngrok-free\.app" | head -n 1)

if [ -z "$NUEVA_URL" ]; then
  echo "❌ Error: Ngrok no generó enlace. Intenta de nuevo."
  exit 1
fi

echo "✅ Enlace encontrado: $NUEVA_URL"

echo "✍️ 5. Configurando n8n..."
sudo sed -i "s|WEBHOOK_URL=.*|WEBHOOK_URL=$NUEVA_URL|" docker-compose.yml

echo "🤖 6. Encendiendo n8n..."
sudo docker-compose up -d n8n

echo ""
echo "🏆 ¡TODO LISTO!"
echo "👉 ENTRA AQUÍ: $NUEVA_URL"
