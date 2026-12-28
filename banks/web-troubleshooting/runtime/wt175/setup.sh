#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixtls-checkout.conf
ssl_protocols TLSv1 TLSv1.1;
EOF
