#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/cache.conf
# Nginx production server block (cache.conf | m074)
server {
    listen 80;
    server_name configure-nginx-proxy-cache-.corp.internal;
    access_log /var/log/nginx/m074-access.log;
    error_log  /var/log/nginx/m074-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        keepalive_disabled
    }
}
EOF
