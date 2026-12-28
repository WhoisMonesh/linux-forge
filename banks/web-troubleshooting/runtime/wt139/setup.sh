#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-dashboard.conf
server {
    listen 80;
    server_name dashboard.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
