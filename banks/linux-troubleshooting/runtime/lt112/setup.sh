#!/usr/bin/env bash
mkdir -p /opt/fix-perm
cat <<'EOF' > /opt/fix-perm/iam.env
# Runtime env for iam
APP_ENV=production
SECRET_BAD=1
LOG_LEVEL=info
EOF
