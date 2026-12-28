#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-blog.conf
server {
    listen 80;
    server_name blog.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
