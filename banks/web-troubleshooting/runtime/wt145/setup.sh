#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-events.conf
server {
    listen 80;
    server_name events.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
