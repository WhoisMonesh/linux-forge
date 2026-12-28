#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/pricing-api.conf
# Nginx production configuration (pricing-api.conf | m013)
server {
    listen 80;
    server_name pricing-api.internal;
    location / { proxy_pass http://STALE_ADDR_M013; }
}
# Baseline headers enforced by reverse-proxy include
EOF
