#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/fixsyn-files.conf
BROKEN_DIRECTIVE foo;
EOF
