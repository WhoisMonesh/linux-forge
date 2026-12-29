#!/usr/bin/env bash
mkdir -p /etc/postgresql/16/main/conf.d
cat <<'EOF' > /etc/postgresql/16/main/conf.d/prod.conf
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
max_connections = 10
shared_buffers = 128MB
work_mem = 16MB
log_connections = on
EOF
sysctl -w net.core.somaxconn=128 >/dev/null 2>&1 || true
systemctl stop postgresql >/dev/null 2>&1 || true
