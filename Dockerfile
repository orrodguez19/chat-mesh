FROM python:3.12-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Instalar nats-server (broker que necesita chatmesh)
RUN curl -L https://github.com/nats-io/nats-server/releases/latest/download/nats-server-v2.10.22-linux-amd64.tar.gz \
    | tar -xz -C /tmp \
    && mv /tmp/nats-server-*/nats-server /usr/local/bin/ \
    && chmod +x /usr/local/bin/nats-server

WORKDIR /app

RUN git clone https://github.com/g-postigo/chatmesh.git /app/chatmesh \
    && cd /app/chatmesh \
    && pip install --no-cache-dir -e ".[dev]"

COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

WORKDIR /app/chatmesh
EXPOSE 8765

CMD ["/app/entrypoint.sh"]