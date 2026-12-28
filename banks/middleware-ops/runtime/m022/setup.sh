#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/flags-api.conf
# Nginx production configuration (flags-api.conf | m022)
server {
    listen 80;
    server_name flags-api.internal;
    location / { proxy_pass http://STALE_ADDR_M022; }
}
# Baseline headers enforced by reverse-proxy include
EOF
