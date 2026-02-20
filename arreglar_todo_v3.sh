#!/bin/bash
echo "☢️ 1. MODO NUCLEAR: Borrando todo para empezar de cero..."
sudo docker rm -f $(sudo docker ps -a -q) > /dev/null 2>&1

echo "🚀 2. Encendiendo Ngrok (y n8n temporalmente)..."
sudo docker-compose up -d ngrok
echo "⏳ Esperando 10 segundos a que Ngrok genere el enlace..."
sleep 10

echo "🔍 3. Capturando tu nueva dirección..."
NUEVA_URL=$(curl -s http://localhost:4040/api/tunnels | grep -o "https://[a-zA-Z0-9-]*\.ngrok-free\.app" | head -n 1)

if [ -z "$NUEVA_URL" ]; then
  echo "❌ Error: Ngrok no arrancó. Ejecuta esto de nuevo."
  exit 1
fi

echo "✅ Dirección capturada: $NUEVA_URL"

echo "📝 4. Actualizando archivo..."
sudo sed -i "s|WEBHOOK_URL=.*|WEBHOOK_URL=$NUEVA_URL|" docker-compose.yml

echo "💉 5. CIRUGÍA: Reiniciando SOLO n8n (Sin tocar Ngrok)..."
# EL TRUCO ESTÁ AQUÍ: --no-deps evita que Docker toque Ngrok y cause el error
sudo docker-compose up -d --no-deps --force-recreate n8n

echo ""
echo "🏆 ¡OPERACIÓN EXITOSA!"
echo "👉 ENTRA AQUÍ: $NUEVA_URL"
