#!/usr/bin/env bash
mkdir -p /opt/fix-perm
cat <<'EOF' > /opt/fix-perm/bus.env
# Runtime env for bus
APP_ENV=production
SECRET_BAD=1
LOG_LEVEL=info
EOF
