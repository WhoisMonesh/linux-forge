#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/cdn-origin.conf
# Nginx production configuration (cdn-origin.conf | m028)
server {
    listen 80;
    server_name cdn-origin.internal;
    location / { proxy_pass http://STALE_ADDR_M028; }
}
# Baseline headers enforced by reverse-proxy include
EOF
