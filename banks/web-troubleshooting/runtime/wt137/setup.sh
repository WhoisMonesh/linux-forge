#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-config.conf
server {
    listen 80;
    server_name config.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
