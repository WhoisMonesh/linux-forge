#!/usr/bin/env bash
mkdir -p /opt/fix-perm
cat <<'EOF' > /opt/fix-perm/bill.env
# Runtime env for bill
APP_ENV=production
SECRET_BAD=1
LOG_LEVEL=info
EOF
