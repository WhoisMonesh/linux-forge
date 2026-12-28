#!/usr/bin/env bash
mkdir -p /opt/fix-perm
cat <<'EOF' > /opt/fix-perm/meta.env
# Runtime env for meta
APP_ENV=production
SECRET_BAD=1
LOG_LEVEL=info
EOF
