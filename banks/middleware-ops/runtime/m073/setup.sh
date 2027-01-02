#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/limitconn.conf
# Nginx production server block (limitconn.conf | m073)
server {
    listen 80;
    server_name configure-nginx-connection-l.corp.internal;
    access_log /var/log/nginx/m073-access.log;
    error_log  /var/log/nginx/m073-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        keepalive_disabled
    }
}
EOF
