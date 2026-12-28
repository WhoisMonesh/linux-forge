#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/audit-api.conf
# Nginx production configuration (audit-api.conf | m018)
server {
    listen 80;
    server_name audit-api.internal;
    location / { proxy_pass http://STALE_ADDR_M018; }
}
# Baseline headers enforced by reverse-proxy include
EOF
