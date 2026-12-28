#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-catalog.conf
server {
    listen 80;
    server_name catalog.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
