#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/gzip.conf
# Nginx production server block (gzip.conf | m062)
server {
    listen 80;
    server_name enable-nginx-gzip-compressio.corp.internal;
    access_log /var/log/nginx/m062-access.log;
    error_log  /var/log/nginx/m062-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        keepalive_disabled
    }
}
EOF
