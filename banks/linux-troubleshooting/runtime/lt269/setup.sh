#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-drift
INVALID_CRON root /usr/local/bin/drift.sh
EOF
