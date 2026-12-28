#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fix504-graphql.conf
server {
    listen 80;
    server_name graphql.internal;
    proxy_connect_timeout 5s;
    proxy_read_timeout 1s;
    proxy_send_timeout 15s;
}
EOF
