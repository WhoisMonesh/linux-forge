#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/upload.conf
# Nginx production server block (upload.conf | m064)
server {
    listen 80;
    server_name raise-nginx-max-upload-size.corp.internal;
    access_log /var/log/nginx/m064-access.log;
    error_log  /var/log/nginx/m064-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        keepalive_disabled
    }
}
EOF
