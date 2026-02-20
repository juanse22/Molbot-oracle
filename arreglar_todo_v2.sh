#!/bin/bash
echo "☢️ 1. MODO NUCLEAR: Borrando TODOS los contenedores existentes..."
# Este comando busca todos los IDs y los fuerza a borrarse. Adios error KeyError.
sudo docker rm -f $(sudo docker ps -a -q) > /dev/null 2>&1

echo "🚀 2. Arrancando sistema limpio..."
# Levantamos todo de cero. No dará error porque no hay nada viejo.
sudo docker-compose up -d

echo "⏳ 3. Esperando 10 segundos a que Ngrok genere el enlace..."
sleep 10

echo "🔍 4. Capturando tu nueva dirección..."
NUEVA_URL=$(curl -s http://localhost:4040/api/tunnels | grep -o "https://[a-zA-Z0-9-]*\.ngrok-free\.app" | head -n 1)

if [ -z "$NUEVA_URL" ]; then
  echo "❌ Error: Ngrok no arrancó a tiempo. Por favor, ejecuta este código UNA VEZ MÁS."
  exit 1
fi

echo "✅ Dirección capturada: $NUEVA_URL"

echo "📝 5. Escribiendo la dirección en el archivo..."
sudo sed -i "s|WEBHOOK_URL=.*|WEBHOOK_URL=$NUEVA_URL|" docker-compose.yml

echo "🔄 6. Aplicando cambios a n8n..."
# Borramos especificamente los contenedores de n8n para obligar a que lean el cambio
sudo docker rm -f $(sudo docker ps -a -q --filter ancestor=n8nio/n8n:latest) > /dev/null 2>&1
sudo docker-compose up -d

echo ""
echo "🏆 ¡VICTORIA! El sistema se ha reparado automáticamente."
echo "👉 ENTRA AQUÍ AHORA MISMO: $NUEVA_URL"
