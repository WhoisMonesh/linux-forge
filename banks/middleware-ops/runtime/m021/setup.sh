#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/metrics-api.conf
# Nginx production configuration (metrics-api.conf | m021)
server {
    listen 80;
    server_name metrics-api.internal;
    location / { proxy_pass http://STALE_ADDR_M021; }
}
# Baseline headers enforced by reverse-proxy include
EOF
