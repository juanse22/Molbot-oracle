#!/bin/bash
echo "🧹 1. Limpiando contenedores viejos..."
sudo docker rm -f ubuntu_n8n_1 ubuntu_ngrok_1 > /dev/null 2>&1

echo "🚀 2. Encendiendo Ngrok..."
sudo docker-compose up -d ngrok
echo "⏳ Esperando 5 segundos a que genere el enlace..."
sleep 5

echo "🔍 3. Buscando tu nueva dirección..."
NUEVA_URL=$(curl -s http://localhost:4040/api/tunnels | grep -o "https://[a-zA-Z0-9-]*\.ngrok-free\.app" | head -n 1)

if [ -z "$NUEVA_URL" ]; then
  echo "❌ Error: No se encontró la URL. Por favor, ejecuta este código una vez más."
  exit 1
fi

echo "✅ Dirección encontrada: $NUEVA_URL"

echo "📝 4. Actualizando la configuración..."
sudo sed -i "s|WEBHOOK_URL=.*|WEBHOOK_URL=$NUEVA_URL|" docker-compose.yml

echo "🤖 5. Arrancando n8n limpio..."
sudo docker-compose up -d n8n

echo ""
echo "🎉 ¡LISTO! Todo está verde."
echo "👉 ENTRA AQUÍ AHORA MISMO: $NUEVA_URL"
