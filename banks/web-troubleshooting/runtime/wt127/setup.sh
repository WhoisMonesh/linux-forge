#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-auth.conf
server {
    listen 80;
    server_name auth.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
