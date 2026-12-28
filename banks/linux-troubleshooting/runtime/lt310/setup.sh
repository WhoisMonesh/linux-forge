#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-pilot
INVALID_CRON root /usr/local/bin/pilot.sh
EOF
