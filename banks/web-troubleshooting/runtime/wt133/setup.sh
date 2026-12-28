#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-cdn.conf
server {
    listen 80;
    server_name cdn.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
