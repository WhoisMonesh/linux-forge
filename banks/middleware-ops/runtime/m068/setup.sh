#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/nosniff.conf
# Nginx production server block (nosniff.conf | m068)
server {
    listen 80;
    server_name add-nosniff-header-in-nginx.corp.internal;
    access_log /var/log/nginx/m068-access.log;
    error_log  /var/log/nginx/m068-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        keepalive_disabled
    }
}
EOF
