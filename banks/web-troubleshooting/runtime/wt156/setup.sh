#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-graphql.conf
server {
    listen 80;
    server_name graphql.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
