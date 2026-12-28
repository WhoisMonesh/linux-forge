#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-meadow
INVALID_CRON root /usr/local/bin/meadow.sh
EOF
