#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/analytics-api.conf
# Nginx production configuration (analytics-api.conf | m010)
server {
    listen 80;
    server_name analytics-api.internal;
    location / { proxy_pass http://STALE_ADDR_M010; }
}
# Baseline headers enforced by reverse-proxy include
EOF
