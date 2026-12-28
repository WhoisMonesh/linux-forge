#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/search-api.conf
# Nginx production configuration (search-api.conf | m005)
server {
    listen 80;
    server_name search-api.internal;
    location / { proxy_pass http://STALE_ADDR_M005; }
}
# Baseline headers enforced by reverse-proxy include
EOF
