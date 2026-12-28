#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-downloads.conf
server {
    listen 80;
    server_name downloads.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
