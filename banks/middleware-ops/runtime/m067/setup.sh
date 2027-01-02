#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/xframe.conf
# Nginx production server block (xframe.conf | m067)
server {
    listen 80;
    server_name add-x-frame-options-header-i.corp.internal;
    access_log /var/log/nginx/m067-access.log;
    error_log  /var/log/nginx/m067-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        keepalive_disabled
    }
}
EOF
