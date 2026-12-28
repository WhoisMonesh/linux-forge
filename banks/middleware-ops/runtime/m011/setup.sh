#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/webhook-api.conf
# Nginx production configuration (webhook-api.conf | m011)
server {
    listen 80;
    server_name webhook-api.internal;
    location / { proxy_pass http://STALE_ADDR_M011; }
}
# Baseline headers enforced by reverse-proxy include
EOF
