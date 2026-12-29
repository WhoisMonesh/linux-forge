#!/usr/bin/env bash
mkdir -p /etc/redis
cat <<'EOF' > /etc/redis/redis.conf
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
bind 0.0.0.0
port 6379
maxmemory 2gb
maxmemory-policy noeviction
appendonly yes
EOF
sysctl -w vm.overcommit_memory=0 >/dev/null 2>&1 || true
