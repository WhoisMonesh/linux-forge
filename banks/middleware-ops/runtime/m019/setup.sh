#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/scheduler-api.conf
# Nginx production configuration (scheduler-api.conf | m019)
server {
    listen 80;
    server_name scheduler-api.internal;
    location / { proxy_pass http://STALE_ADDR_M019; }
}
# Baseline headers enforced by reverse-proxy include
EOF
