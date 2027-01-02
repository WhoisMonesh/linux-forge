#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/tls.conf
# Nginx production server block (tls.conf | m071)
server {
    listen 80;
    server_name restrict-nginx-to-tls-1-2-1-.corp.internal;
    access_log /var/log/nginx/m071-access.log;
    error_log  /var/log/nginx/m071-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        keepalive_disabled
    }
}
EOF
