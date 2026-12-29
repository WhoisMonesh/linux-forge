#!/usr/bin/env bash
mkdir -p /opt/kafka/config
cat <<'EOF' > /opt/kafka/config/server.properties
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
broker.id=1
advertised.listeners=PLAINTEXT://localhost:9092
log.retention.hours=1
num.partitions=6
EOF
