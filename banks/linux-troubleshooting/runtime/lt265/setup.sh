#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-cobalt
INVALID_CRON root /usr/local/bin/cobalt.sh
EOF
