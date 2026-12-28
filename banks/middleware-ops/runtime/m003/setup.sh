#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/inventory-api.conf
# Nginx production configuration (inventory-api.conf | m003)
server {
    listen 80;
    server_name inventory-api.internal;
    location / { proxy_pass http://STALE_ADDR_M003; }
}
# Baseline headers enforced by reverse-proxy include
EOF
