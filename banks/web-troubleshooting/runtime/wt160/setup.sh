#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-identity.conf
server {
    listen 80;
    server_name identity.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
