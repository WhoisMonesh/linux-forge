#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-feed.conf
server {
    listen 80;
    server_name feed.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
