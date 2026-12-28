#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/media-api.conf
# Nginx production configuration (media-api.conf | m016)
server {
    listen 80;
    server_name media-api.internal;
    location / { proxy_pass http://STALE_ADDR_M016; }
}
# Baseline headers enforced by reverse-proxy include
EOF
