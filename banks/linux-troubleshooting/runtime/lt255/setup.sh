#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-auth
# Scheduled maintenance for auth
INVALID_CRON root /usr/local/bin/auth.sh
EOF
