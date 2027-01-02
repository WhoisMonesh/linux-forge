#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/nginx-rotate
# Nginx production server block (nginx-rotate | m083)
server {
    listen 80;
    server_name nightly-nginx-log-rotation-c.corp.internal;
    access_log /var/log/nginx/m083-access.log;
    error_log  /var/log/nginx/m083-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        keepalive_disabled
    }
}
EOF
