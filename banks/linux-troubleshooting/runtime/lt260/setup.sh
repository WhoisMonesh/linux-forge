#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-blob
# Scheduled maintenance for blob
INVALID_CRON root /usr/local/bin/blob.sh
EOF
