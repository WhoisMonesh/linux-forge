#!/usr/bin/env bash
mkdir -p /opt/fix-perm
cat <<'EOF' > /opt/fix-perm/ci.env
# Runtime env for ci
APP_ENV=production
SECRET_BAD=1
LOG_LEVEL=info
EOF
