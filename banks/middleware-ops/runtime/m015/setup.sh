#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/reports-api.conf
# Nginx production configuration (reports-api.conf | m015)
server {
    listen 80;
    server_name reports-api.internal;
    location / { proxy_pass http://STALE_ADDR_M015; }
}
# Baseline headers enforced by reverse-proxy include
EOF
