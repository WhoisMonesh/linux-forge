#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-data.conf
server {
    listen 80;
    server_name data.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
