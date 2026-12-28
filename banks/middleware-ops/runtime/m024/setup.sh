#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/sessions-api.conf
# Nginx production configuration (sessions-api.conf | m024)
server {
    listen 80;
    server_name sessions-api.internal;
    location / { proxy_pass http://STALE_ADDR_M024; }
}
# Baseline headers enforced by reverse-proxy include
EOF
