#!/usr/bin/env bash
mkdir -p /opt/fix-perm
cat <<'EOF' > /opt/fix-perm/bak.env
# Runtime env for bak
APP_ENV=production
SECRET_BAD=1
LOG_LEVEL=info
EOF
