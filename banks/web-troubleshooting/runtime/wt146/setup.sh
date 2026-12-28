#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-export.conf
server {
    listen 80;
    server_name export.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
