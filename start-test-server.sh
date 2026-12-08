#!/usr/bin/env bash
set -euo pipefail

ROOT="$HOME/minecraft-test"
mkdir -p "$ROOT"
cd "$ROOT"

echo "== Nebula simple Paper + Playit test =="
echo "This is a temporary test server in your Codespace, not 24/7 hosting."

if ! command -v java >/dev/null 2>&1; then
  echo "Installing Java 21..."
  sudo apt-get update
  sudo apt-get install -y openjdk-21-jre-headless
fi
if ! command -v curl >/dev/null 2>&1; then
  echo "curl is required."
  exit 1
fi

if [ ! -f paper.jar ]; then
  echo "Finding latest Paper build for Minecraft 1.21.11..."
  META="$(curl -fsSL https://api.papermc.io/v2/projects/paper/versions/1.21.11)"
  BUILD="$(python3 -c 'import json,sys; d=json.load(sys.stdin); print(d["builds"][-1])' <<< "$META")"
  curl -fL "https://api.papermc.io/v2/projects/paper/versions/1.21.11/builds/$BUILD/downloads/paper-1.21.11-$BUILD.jar" -o paper.jar
fi

cat > eula.txt <<'EOF'
eula=true
EOF

if [ ! -f server.properties ]; then
  cat > server.properties <<'EOF'
server-port=25565
server-ip=
online-mode=true
motd=Simple Paper Test Server
max-players=8
view-distance=6
simulation-distance=4
enable-status=true
EOF
fi

if [ ! -f server.pid ] || ! kill -0 "$(cat server.pid)" 2>/dev/null; then
  echo "Starting Paper..."
  nohup java -Xms1G -Xmx2G -jar paper.jar --nogui > server.log 2>&1 &
  echo $! > server.pid
  echo "Paper started. Logs: $ROOT/server.log"
else
  echo "Paper is already running (PID $(cat server.pid))."
fi

if ! command -v playit >/dev/null 2>&1; then
  echo
  echo "Installing the official Playit Linux agent..."
  curl -fsSL https://packages.playit.gg/install.sh | bash -s -- -y
fi

echo
echo "Starting Playit. If prompted, open its claim link and add this agent to your Playit account."
echo "Create a Minecraft Java TCP tunnel to local port 25565."
echo "For Simple Voice Chat later, also create a UDP tunnel to local port 24454."
echo "Do not paste agent secrets into GitHub or this repository."
playit
