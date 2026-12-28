#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-docs
# Scheduled maintenance for docs
INVALID_CRON root /usr/local/bin/docs.sh
EOF
