#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/catalog-api.conf
# Nginx production configuration (catalog-api.conf | m007)
server {
    listen 80;
    server_name catalog-api.internal;
    location / { proxy_pass http://STALE_ADDR_M007; }
}
# Baseline headers enforced by reverse-proxy include
EOF
