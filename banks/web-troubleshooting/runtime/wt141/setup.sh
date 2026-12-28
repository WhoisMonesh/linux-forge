#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-docs.conf
server {
    listen 80;
    server_name docs.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
