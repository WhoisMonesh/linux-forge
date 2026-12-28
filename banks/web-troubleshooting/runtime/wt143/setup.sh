#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-email.conf
server {
    listen 80;
    server_name email.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
