#!/usr/bin/env bash
mkdir -p /opt/fix-perm
cat <<'EOF' > /opt/fix-perm/crm.env
# Runtime env for crm
APP_ENV=production
SECRET_BAD=1
LOG_LEVEL=info
EOF
