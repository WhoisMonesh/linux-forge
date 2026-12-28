#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-booking.conf
server {
    listen 80;
    server_name booking.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
