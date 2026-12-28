#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/billing-api.conf
# Nginx production configuration (billing-api.conf | m009)
server {
    listen 80;
    server_name billing-api.internal;
    location / { proxy_pass http://STALE_ADDR_M009; }
}
# Baseline headers enforced by reverse-proxy include
EOF
