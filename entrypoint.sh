#!/usr/bin/env bash
set -euo pipefail

cd /app/chatmesh

PORT="${PORT:-8765}"

# 1. Arrancar NATS en segundo plano (sin Docker, binario directo)
nats-server -p 4222 > /tmp/nats.log 2>&1 &
sleep 2

# 2. Generar configuración de chatmesh (sin depender de Docker)
#    bootstrap crea los ficheros en mesh/ y usa el NATS local
chatmesh bootstrap --nats-url nats://127.0.0.1:4222 || chatmesh bootstrap

# 3. Arrancar la GUI escuchando en todas las interfaces
chatmesh gui --config mesh/alice.toml --host 0.0.0.0 --port "$PORT" &

# 4. Mantener el contenedor vivo
wait