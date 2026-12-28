#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/profile-api.conf
# Nginx production configuration (profile-api.conf | m012)
server {
    listen 80;
    server_name profile-api.internal;
    location / { proxy_pass http://STALE_ADDR_M012; }
}
# Baseline headers enforced by reverse-proxy include
EOF
