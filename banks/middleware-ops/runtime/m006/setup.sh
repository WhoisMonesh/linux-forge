#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/shipping-api.conf
# Nginx production configuration (shipping-api.conf | m006)
server {
    listen 80;
    server_name shipping-api.internal;
    location / { proxy_pass http://STALE_ADDR_M006; }
}
# Baseline headers enforced by reverse-proxy include
EOF
