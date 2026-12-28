#!/usr/bin/env bash
mkdir -p /opt/fix-perm
cat <<'EOF' > /opt/fix-perm/auto.env
# Runtime env for auto
APP_ENV=production
SECRET_BAD=1
LOG_LEVEL=info
EOF
