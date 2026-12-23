#!/usr/bin/env bash
set -euo pipefail

cd /app/chatmesh

PORT="${PORT:-8765}"

# 1. Arrancar NATS en segundo plano
nats-server -p 4222 > /tmp/nats.log 2>&1 &
sleep 2

# 2. Generar los configs sin arrancar docker (si bootstrap falla por docker,
#    ya habrá dejado escritos mesh/*.toml, que es lo único que necesitamos)
chatmesh bootstrap || true

# 3. Arrancar la GUI escuchando en todas las interfaces y en el puerto de Render
chatmesh gui --config mesh/alice.toml --host 0.0.0.0 --port "$PORT" &

# 4. Mantener el contenedor vivo
wait