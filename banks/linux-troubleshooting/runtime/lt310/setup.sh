#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-meta
# Scheduled maintenance for meta
INVALID_CRON root /usr/local/bin/meta.sh
EOF
