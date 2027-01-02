#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/status.conf
# Nginx production server block (status.conf | m075)
server {
    listen 80;
    server_name enable-nginx-stub-status-end.corp.internal;
    access_log /var/log/nginx/m075-access.log;
    error_log  /var/log/nginx/m075-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        keepalive_disabled
    }
}
EOF
