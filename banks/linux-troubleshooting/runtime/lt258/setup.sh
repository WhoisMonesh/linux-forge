#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-batch
# Scheduled maintenance for batch
INVALID_CRON root /usr/local/bin/batch.sh
EOF
