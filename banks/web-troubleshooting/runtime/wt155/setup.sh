#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-geo.conf
server {
    listen 80;
    server_name geo.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
