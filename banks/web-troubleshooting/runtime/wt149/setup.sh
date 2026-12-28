#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-finance.conf
server {
    listen 80;
    server_name finance.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
