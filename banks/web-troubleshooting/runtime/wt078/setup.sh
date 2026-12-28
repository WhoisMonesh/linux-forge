#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fix504-helpdesk.conf
server {
    listen 80;
    server_name helpdesk.internal;
    proxy_connect_timeout 5s;
    proxy_read_timeout 1s;
    proxy_send_timeout 15s;
}
EOF
