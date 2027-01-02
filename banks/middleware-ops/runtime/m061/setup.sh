#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/workers.conf
# Nginx production server block (workers.conf | m061)
server {
    listen 80;
    server_name tune-nginx-worker-auto-scali.corp.internal;
    access_log /var/log/nginx/m061-access.log;
    error_log  /var/log/nginx/m061-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        keepalive_disabled
    }
}
EOF
