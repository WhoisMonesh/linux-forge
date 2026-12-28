#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-forms.conf
server {
    listen 80;
    server_name forms.internal;
    BROKEN_DIRECTIVE foo;
}
EOF
