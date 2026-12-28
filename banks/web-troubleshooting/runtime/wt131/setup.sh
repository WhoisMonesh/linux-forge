#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-cart.conf
server {
    listen 80;
    server_name cart.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
