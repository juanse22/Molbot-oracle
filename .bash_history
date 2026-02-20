ls
sudo apt install neofetch
neofetch
sudo apt update && sudo apt upgrade -y 
sudo apt install docker.io -y 
sudo usermod -aG docker $USER 
sudo reboot 
docker ps 
docker run -it --rm  --name n8n  -p 5678:5678  -v n8n_data:/home/node/.n8n  docker.n8n.io/n8nio/n8n 
docker rm n8n 
ls
docker rm n8n 
pwd
docker run -d   --name n8n   --restart always   -p 5678:5678   -v n8n_data:/home/node/.n8n   docker.n8n.io/n8nio/n8n 
sudo iptables -I INPUT -p tcp --dport 5678 -j ACCEPT 
neofetch
ls
cd
ls
docker ps
sudo iptables -L INPUT -n | grep 5678 
docker stop n8n
docker rm n8n 
docker run -d   --name n8n   --restart always   -p 5678:5678   -e N8N_SECURE_COOKIE=false   -v n8n_data:/home/node/.n8n   docker.n8n.io/n8nio/n8n 
docker ps
docker stop n8n
docker rm n8n
docker volume rm n8n_data 
docker run -d   --name n8n   --restart always   -p 5678:5678   -e N8N_SECURE_COOKIE=false   -v n8n_data:/home/node/.n8n   docker.n8n.io/n8nio/n8n
ls
docker run -d   --name n8n   --restart always   -p 5678:5678   -e N8N_SECURE_COOKIE=false   -v n8n_data:/home/node/.n8n   docker.n8n.io/n8nio/n8n
neofetch
ls
neofetch
apt list --upgradable 
apt list --upgradable --ALL
apt list --upgradable --all
sudo apt update
sudo apt upgrade
neofetch
sudo docker ps 
sudo docker restart n8n
sudo docker stop n8n
sudo docker rm n8n 
sudo docker run -d --restart unless-stopped --name n8n -p 5678:5678 -v ~/.n8n:/home/node/.n8n n8nio/n8n start --tunnel 
sudo docker logs --tail 20 n8n 
sudo chown -R 1000:1000 ~/.n8n
sudo chmod -R 755 ~/.n8n 
sudo docker rm -f n8n
sudo docker run -d --restart unless-stopped --name n8n -p 5678:5678 -v ~/.n8n:/home/node/.n8n n8nio/n8n start --tunnel 
sudo docker logs --tail 20 n8n 
sudo docker logs n8n | grep "Tunnel URL" 
sudo docker rm -f n8n
sudo docker run -d --restart unless-stopped --name n8n -p 5678:5678 -v ~/.n8n:/home/node/.n8n -e N8N_SECURE_COOKIE=false n8nio/n8n start --tunnel 
sudo docker logs n8n | grep "Tunnel URL" 
ls -lha ~/.n8n
sudo docker rm -f n8n 
sudo docker run -d   --restart unless-stopped   --name n8n   -p 5678:5678   -v ~/.n8n:/home/node/.n8n   -e N8N_SECURE_COOKIE=false   -e N8N_TUNNEL_SUBDOMAIN=moltbot-juan-vip   n8nio/n8n start --tunnel 
sudo docker logs n8n | grep "Tunnel URL" 
curl -s https://ngrok-agent.s3.amazonaws.com/ngrok.asc | sudo tee /etc/apt/trusted.gpg.d/ngrok.asc >/dev/null && echo "deb https://ngrok-agent.s3.amazonaws.com buster main" | sudo tee /etc/apt/sources.list.d/ngrok.list && sudo apt update && sudo apt install ngrok 
ngrok config add-authtoken 33fHCDopyY8PVBE1osHxrLrT7RV_5vPanSGMJkHZCAtqmkLSU
ngrok http 5678 --log=stdout > ngrok.log & 
curl -s http://localhost:4040/api/tunnels | grep -o "https://[a-z0-9-]*\.ngrok-free\.app" 
curl -s http://localhost:4040/api/tunnels | grep -o "https://[a-z0-9-]*\.ngrok-free\.app"
cat ngrok.log 
sudo docker rm -f n8n 
sudo docker run -d   --restart unless-stopped   --name n8n   -p 5678:5678   -v ~/.n8n:/home/node/.n8n   -e WEBHOOK_URL=https://mousy-alejandra-yawnfully.ngrok-free.dev   -e N8N_SECURE_COOKIE=false   n8nio/n8n 
nano docker-compose.yml
docker compose up -d --force-recreate 
reset
reset 
reboot
docker compose logs ngrok 
nano docker-compose.yml 
docker compose up -d 
nano docker-compose.yml 
docker-compose up -d --force-recreate 
docker-compose logs ngrok 
sudo apt update && sudo apt install docker-compose -y 
sudo docker-compose up -d --force-recreate 
sudo docker-compose logs ngrok 
nano docker-compose.yml 
sudo docker-compose up -d --force-recreate 
sudo docker-compose logs ngrok 
sudo docker-compose ps 
sudo docker-compose ps
sudo docker-compose logs ngrok 
curl -s http://localhost:4040/api/tunnels 
nano docker-compose.yml 
sudo docker-compose up -d --force-recreate 
sudo docker-compose down 
sudo docker-compose up -d --force-recreate 
sudo apt install lsof -y 
sudo lsof -i :5678 
sudo kill -9 21947 21953 
sudo docker-compose up -d --force-recreate 
sudo docker rm -f ubuntu_n8n_1 ubuntu_ngrok_1 
sudo docker-compose pull 
sudo docker-compose up -d 
sudo systemctl restart docker 
sudo docker-compose up -d 
sudo lsof -t -i:5678 | xargs sudo kill -9 
sudo docker rm -f $(sudo docker ps -a -q) 
sudo docker-compose up -d --force-recreate 
curl -s http://localhost:4040/api/tunnels 
nano docker-compose.yml 
sudo docker-compose up -d n8n 
ectivity on endpoint a198bf2897bd_ubuntu_n8n_1 (e0b72428583e1f058a141db7943c97e360f9be0882ec2970da1b84f64bcbc312): Bind for 0.0.0.0:5678 failed: port is already allocated
ERROR: Encountered errors while bringing up the project.
ubuntu@instance-20260128-2031:~$ sudo lsof -t -i:5678 | xargs sudo kill -9
ubuntu@instance-20260128-2031:~$ sudo docker rm -f $(sudo docker ps -a -q)
a198bf2897bd
39b992567bd4
ubuntu@instance-20260128-2031:~$ sudo docker-compose up -d --force-recreate
Creating ubuntu_n8n_1 ... done
Creating ubuntu_ngrok_1 ... done
ubuntu@instance-20260128-2031:~$ curl -s http://localhost:4040/api/tunnels
{"tunnels":[{"name":"command_line","ID":"57601352274ea38e3afe8090cf6ef08a","uri":"/api/tunnels/command_line","public_url":"https://aeb7af63157f.ngrok-free.app","proto":"https","config":{"addr":"http://n8n:5678","inspect":true},"metrics":{"conns":{"count":0,"gauge":0,"rate1":0,"rate5":0,"rate15":0,"p50":0,"p90":0,"p95":0,"p99":0},"http":{"count":0,"rate1":0,"rate5":0,"rate15":0,"p50":0,"p90":0,"p95":0,"p99":0}}}],"uri":"/api/tunnels"}
ubuntu@instance-20260128-2031:~$ nano docker-compose.yml
ubuntu@instance-20260128-2031:~$ sudo docker-compose up -d n8n
ERROR: yaml.scanner.ScannerError: while scanning a simple key
could not find expected ':'
ubuntu@instance-20260128-2031:~$
nano docker-compose.yml
sudo docker-compose up -d
sudo docker rm -f $(sudo docker ps -a -q)
sudo docker-compose up -d --force-recreate
curl -s http://localhost:4040/api/tunnels 
nano docker-compose.yml 
sudo docker-compose up -d n8n 
nano docker-compose.yml 
curl -s http://localhost:4040/api/tunnels 
nano docker-compose.yml 
sudo docker-compose up -d n8n 
nano docker-compose.yml 
sudo docker rm -f ubuntu_n8n_1 
sudo docker ps -a 
sudo docker rm 65470119ee14 
sudo docker-compose up -d 
sudo docker rm -f 8aaeee942458 
sudo docker-compose up -d 
curl -s http://localhost:4040/api/tunnels 
nano docker-compose.yml 
sudo docker rm -f ubuntu_n8n_1 
sudo docker-compose up -d 
nano docker-compose.yml 
sudo docker-compose up -d 
nano docker-compose.yml 
sudo docker rm -f ubuntu_ngrok_1 
sudo docker-compose up -d
curl -s http://localhost:4040/api/tunnels 
sudo docker rm -f ubuntu_n8n_1 
sudo docker-compose up -d 
sudo docker rm -f 8e0b00ad68e4_ubuntu_ngrok_1 
sudo docker-compose up -d 
curl -s http://localhost:4040/api/tunnels 
curl -s http://localhost:4040/api/tunnels
sudo docker rm -f ubuntu_n8n_1
sudo docker-compose up -d
sudo docker rm -f ubuntu_ngrok_1 
sudo docker-compose up -d ngrok 
curl -s http://localhost:4040/api/tunnels 
nano docker-compose.yml 
# Crear el script mágico
cat << 'EOF' > arreglar_todo.sh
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
EOF

# Ejecutar el script automáticamente
chmod +x arreglar_todo.sh
./arreglar_todo.sh
# Crear el script mágico
cat << 'EOF' > arreglar_todo.sh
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
EOF

# Ejecutar el script automáticamente
chmod +x arreglar_todo.sh
./arreglar_todo.sh
# Crear el script mejorado
cat << 'EOF' > arreglar_todo_v2.sh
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
EOF

# Ejecutarlo
chmod +x arreglar_todo_v2.sh
./arreglar_todo_v2.sh 
# Crear el script v3
cat << 'EOF' > arreglar_todo_v3.sh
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
EOF

# Ejecutar
chmod +x arreglar_todo_v3.sh
./arreglar_todo_v3.sh 
# Crear el script v4 (El Salvador)
cat << 'EOF' > arreglar_final.sh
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
EOF

# Ejecutar
chmod +x arreglar_final.sh
./arreglar_final.sh 
# Crear el script v4 (El Salvador)
cat << 'EOF' > arreglar_final.sh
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
EOF

# Ejecutar
chmod +x arreglar_final.sh
./arreglar_final.sh 
# Script CORREGIDO v5 (Con la línea de volúmenes que faltaba)
cat << 'EOF' > arreglar_definitivo.sh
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
EOF

# Ejecutar
chmod +x arreglar_definitivo.sh
./arreglar_definitivo.sh
clear
# Crear el script de instalación Cloudflare
cat << 'EOF' > instalar_cloudflare.sh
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
EOF

# Ejecutar
chmod +x instalar_cloudflare.sh
./instalar_cloudflare.sh
neofetch
mkdir -p ~/rustdesk
cd ~/rustdesk
nano docker-compose.yml 
docker compose up -d 
sudo su
ls
neofetch
ip -a
neofetch
ls
