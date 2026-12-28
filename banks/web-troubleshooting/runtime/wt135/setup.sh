#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-checkout.conf
server {
    listen 80;
    server_name checkout.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
