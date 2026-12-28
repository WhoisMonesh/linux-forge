#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-audit.conf
server {
    listen 80;
    server_name audit.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
