#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/orders-api.conf
# Nginx production configuration (orders-api.conf | m002)
server {
    listen 80;
    server_name orders-api.internal;
    location / { proxy_pass http://STALE_ADDR_M002; }
}
# Baseline headers enforced by reverse-proxy include
EOF
