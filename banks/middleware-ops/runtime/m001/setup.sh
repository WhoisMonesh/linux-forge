#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/payments-api.conf
# Nginx production configuration (payments-api.conf | m001)
server {
    listen 80;
    server_name payments-api.internal;
    location / { proxy_pass http://STALE_ADDR_M001; }
}
# Baseline headers enforced by reverse-proxy include
EOF
