#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-crm.conf
server {
    listen 80;
    server_name crm.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
