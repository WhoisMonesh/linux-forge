#!/usr/bin/env bash
mkdir -p /opt/fix-perm
cat <<'EOF' > /opt/fix-perm/data.env
# Runtime env for data
APP_ENV=production
SECRET_BAD=1
LOG_LEVEL=info
EOF
