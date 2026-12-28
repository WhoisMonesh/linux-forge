#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-assets.conf
server {
    listen 80;
    server_name assets.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
