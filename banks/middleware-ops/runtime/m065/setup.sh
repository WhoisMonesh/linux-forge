#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/tokens.conf
# Nginx production server block (tokens.conf | m065)
server {
    listen 80;
    server_name hide-nginx-server-version-to.corp.internal;
    access_log /var/log/nginx/m065-access.log;
    error_log  /var/log/nginx/m065-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        keepalive_disabled
    }
}
EOF
