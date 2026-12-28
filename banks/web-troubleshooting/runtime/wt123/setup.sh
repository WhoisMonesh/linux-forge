#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-analytics.conf
server {
    listen 80;
    server_name analytics.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
