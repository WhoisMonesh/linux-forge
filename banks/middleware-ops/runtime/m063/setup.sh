#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/keepalive.conf
# Nginx production server block (keepalive.conf | m063)
server {
    listen 80;
    server_name set-nginx-keepalive-timeout.corp.internal;
    access_log /var/log/nginx/m063-access.log;
    error_log  /var/log/nginx/m063-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        keepalive_disabled
    }
}
EOF
