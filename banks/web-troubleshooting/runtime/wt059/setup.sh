#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fix504-dashboard.conf
proxy_read_timeout 1s;
EOF
