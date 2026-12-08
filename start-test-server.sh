#!/usr/bin/env bash
set -euo pipefail

ROOT="$HOME/minecraft-test"
mkdir -p "$ROOT"
cd "$ROOT"

echo "== Nebula Paper + Playit test =="
echo "Temporary Codespace server; it is not 24/7 hosting."

if ! command -v java >/dev/null 2>&1; then
  echo "Installing Java 21..."
  sudo apt-get update
  sudo apt-get install -y openjdk-21-jre-headless
fi
command -v curl >/dev/null 2>&1 || { echo "curl is required."; exit 1; }
command -v python3 >/dev/null 2>&1 || { echo "python3 is required."; exit 1; }

if [ ! -f paper.jar ]; then
  echo "Downloading Paper for Minecraft 1.21.11..."
  META="$(curl -fsSL https://api.papermc.io/v2/projects/paper/versions/1.21.11)"
  BUILD="$(python3 -c 'import json,sys; d=json.load(sys.stdin); print(d["builds"][-1])' <<< "$META")"
  curl -fL "https://api.papermc.io/v2/projects/paper/versions/1.21.11/builds/$BUILD/downloads/paper-1.21.11-$BUILD.jar" -o paper.jar
fi

if [ ! -f server.properties ]; then
  cat > server.properties <<'EOF'
server-port=25565
server-ip=
online-mode=true
motd=Nebula Test Server
max-players=8
view-distance=6
simulation-distance=4
enable-status=true
EOF
fi

if [ ! -f eula.txt ]; then
  echo "Minecraft EULA must be accepted to run the server."
  read -r -p "Type YES if you agree to the Minecraft EULA: " EULA_REPLY
  [ "$EULA_REPLY" = "YES" ] || { echo "EULA not accepted; stopping."; exit 1; }
  echo "eula=true" > eula.txt
fi

if ! command -v playit >/dev/null 2>&1; then
  echo "Installing the official Playit Linux agent..."
  curl -fsSL https://packages.playit.gg/install.sh | bash -s -- -y
fi

echo
echo "== STEP 1: Claim your Playit agent =="
echo "A Playit setup link should appear below. Open it and approve this agent."
playit setup

echo
echo "== STEP 2: Create your Minecraft tunnel =="
echo "In your Playit dashboard, create a Minecraft Java tunnel:"
echo "  Local address: 127.0.0.1"
echo "  Local port:    25565"
echo "Then return here. The tunnel's public address is shown in your Playit dashboard."
read -r -p "Paste the public address (hostname:port) from Playit, then press Enter: " JOIN_ADDRESS
if [ -n "$JOIN_ADDRESS" ]; then
  echo
  echo "=============================================="
  echo "Minecraft server address: $JOIN_ADDRESS"
  echo "=============================================="
fi

echo
echo "== STEP 3: Start Paper =="
if [ ! -f server.pid ] || ! kill -0 "$(cat server.pid)" 2>/dev/null; then
  nohup java -Xms1G -Xmx2G -jar paper.jar --nogui > server.log 2>&1 &
  echo $! > server.pid
  echo "Paper is starting. Log: $ROOT/server.log"
else
  echo "Paper is already running (PID $(cat server.pid))."
fi

echo
echo "== STEP 4: Keep Playit connected =="
echo "Leave this terminal running. Stop with Ctrl+C (then stop Paper separately if needed)."
echo "For Simple Voice Chat later, configure a separate UDP tunnel to the voice-chat port."
playit
