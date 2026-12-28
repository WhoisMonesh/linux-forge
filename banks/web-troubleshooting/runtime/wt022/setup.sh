#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-enabled/fix502-downloads.conf
proxy_pass http://127.0.0.1:19999;
EOF
