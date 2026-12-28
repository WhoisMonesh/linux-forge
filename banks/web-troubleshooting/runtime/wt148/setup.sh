#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-files.conf
server {
    listen 80;
    server_name files.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
