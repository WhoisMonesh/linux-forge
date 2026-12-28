#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/config-api.conf
# Nginx production configuration (config-api.conf | m023)
server {
    listen 80;
    server_name config-api.internal;
    location / { proxy_pass http://STALE_ADDR_M023; }
}
# Baseline headers enforced by reverse-proxy include
EOF
