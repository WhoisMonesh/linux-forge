#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/limitreq.conf
# Nginx production server block (limitreq.conf | m072)
server {
    listen 80;
    server_name configure-nginx-rate-limit-z.corp.internal;
    access_log /var/log/nginx/m072-access.log;
    error_log  /var/log/nginx/m072-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        keepalive_disabled
    }
}
EOF
