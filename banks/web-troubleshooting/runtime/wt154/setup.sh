#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-gateway.conf
server {
    listen 80;
    server_name gateway.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
