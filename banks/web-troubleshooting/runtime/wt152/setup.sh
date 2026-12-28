#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-forum.conf
server {
    listen 80;
    server_name forum.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
