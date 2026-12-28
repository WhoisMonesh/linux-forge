#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-chat.conf
server {
    listen 80;
    server_name chat.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
