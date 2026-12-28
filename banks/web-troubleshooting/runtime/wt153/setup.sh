#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-fraud.conf
server {
    listen 80;
    server_name fraud.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
