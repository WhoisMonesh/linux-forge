#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/hsts.conf
# Nginx production server block (hsts.conf | m066)
server {
    listen 80;
    server_name add-hsts-security-header-in-.corp.internal;
    access_log /var/log/nginx/m066-access.log;
    error_log  /var/log/nginx/m066-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        keepalive_disabled
    }
}
EOF
