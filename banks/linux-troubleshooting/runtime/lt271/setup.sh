#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-cms
# Scheduled maintenance for cms
INVALID_CRON root /usr/local/bin/cms.sh
EOF
