#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-assets.conf
BROKEN_DIRECTIVE foo;
EOF
