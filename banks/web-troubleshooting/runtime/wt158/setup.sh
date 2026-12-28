#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-helpdesk.conf
server {
    listen 80;
    server_name helpdesk.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
