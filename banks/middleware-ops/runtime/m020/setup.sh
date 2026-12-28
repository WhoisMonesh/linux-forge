#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/ingestion-api.conf
# Nginx production configuration (ingestion-api.conf | m020)
server {
    listen 80;
    server_name ingestion-api.internal;
    location / { proxy_pass http://STALE_ADDR_M020; }
}
# Baseline headers enforced by reverse-proxy include
EOF
