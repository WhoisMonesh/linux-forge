#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/proxybuf.conf
# Nginx production server block (proxybuf.conf | m069)
server {
    listen 80;
    server_name increase-nginx-proxy-buffers.corp.internal;
    access_log /var/log/nginx/m069-access.log;
    error_log  /var/log/nginx/m069-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        keepalive_disabled
    }
}
EOF
