#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixtls-downloads.conf
server {
    listen 443 ssl;
    server_name downloads.internal;
    ssl_protocols TLSv1 TLSv1.1;
    ssl_ciphers HIGH:!aNULL:!MD5;
}
EOF
