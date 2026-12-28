#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-hook
# Scheduled maintenance for hook
INVALID_CRON root /usr/local/bin/hook.sh
EOF
