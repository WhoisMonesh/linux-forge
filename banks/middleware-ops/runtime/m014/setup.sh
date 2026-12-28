#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/loyalty-api.conf
# Nginx production configuration (loyalty-api.conf | m014)
server {
    listen 80;
    server_name loyalty-api.internal;
    location / { proxy_pass http://STALE_ADDR_M014; }
}
# Baseline headers enforced by reverse-proxy include
EOF
