#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixtls-grpc.conf
server {
    listen 443 ssl;
    server_name grpc.internal;
    ssl_protocols TLSv1 TLSv1.1;
    ssl_ciphers HIGH:!aNULL:!MD5;
}
EOF
