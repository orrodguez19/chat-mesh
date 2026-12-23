FROM python:3.12-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Instalar nats-server con el script oficial (evita el error de tar.gz)
RUN curl -sf https://binaries.nats.dev/nats-io/nats-server/v2@latest | PREFIX=/usr/local/bin sh

WORKDIR /app

RUN git clone https://github.com/g-postigo/chatmesh.git /app/chatmesh \
    && cd /app/chatmesh \
    && pip install --no-cache-dir -e ".[dev]"

COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

WORKDIR /app/chatmesh
EXPOSE 8765

CMD ["/app/entrypoint.sh"]