#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-accounts.conf
server {
    listen 80;
    server_name accounts.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
