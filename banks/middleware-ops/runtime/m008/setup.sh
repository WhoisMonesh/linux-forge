#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/notifications-api.conf
# Nginx production configuration (notifications-api.conf | m008)
server {
    listen 80;
    server_name notifications-api.internal;
    location / { proxy_pass http://STALE_ADDR_M008; }
}
# Baseline headers enforced by reverse-proxy include
EOF
