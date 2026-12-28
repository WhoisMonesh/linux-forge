#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-grpc.conf
server {
    listen 80;
    server_name grpc.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
