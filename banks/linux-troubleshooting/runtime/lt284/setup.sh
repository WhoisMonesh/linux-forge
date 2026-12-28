#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-file
# Scheduled maintenance for file
INVALID_CRON root /usr/local/bin/file.sh
EOF
