#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-jet
INVALID_CRON root /usr/local/bin/jet.sh
EOF
