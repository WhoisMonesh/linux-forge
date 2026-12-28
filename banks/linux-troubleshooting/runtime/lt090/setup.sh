#!/usr/bin/env bash
mkdir -p /opt/fix-perm
cat <<'EOF' > /opt/fix-perm/db.env
# Runtime env for db
APP_ENV=production
SECRET_BAD=1
LOG_LEVEL=info
EOF
