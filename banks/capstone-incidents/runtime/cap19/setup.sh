#!/usr/bin/env bash
mkdir -p /etc/systemd/system /etc/nginx/conf.d
cat <<'EOF' > /etc/systemd/system/edge-api.service
[Unit]
Description=Edge API Gateway

[Service]
ExecStart=/usr/local/bin/edge-api
LimitNOFILE=1024
Restart=always
EOF
cat <<'EOF' > /etc/nginx/conf.d/limits.conf
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
worker_connections 128;
EOF
sysctl -w fs.file-max=65535 >/dev/null 2>&1 || true
