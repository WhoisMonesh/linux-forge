#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/realip.conf
# Nginx production server block (realip.conf | m070)
server {
    listen 80;
    server_name configure-nginx-real-ip-head.corp.internal;
    access_log /var/log/nginx/m070-access.log;
    error_log  /var/log/nginx/m070-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        keepalive_disabled
    }
}
EOF
