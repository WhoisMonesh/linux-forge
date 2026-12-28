#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-erp.conf
server {
    listen 80;
    server_name erp.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
