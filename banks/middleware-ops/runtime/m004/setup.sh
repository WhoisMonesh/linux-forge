#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/auth-api.conf
# Nginx production configuration (auth-api.conf | m004)
server {
    listen 80;
    server_name auth-api.internal;
    location / { proxy_pass http://STALE_ADDR_M004; }
}
# Baseline headers enforced by reverse-proxy include
EOF
