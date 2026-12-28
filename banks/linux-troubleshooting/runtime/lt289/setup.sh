#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-lantern
INVALID_CRON root /usr/local/bin/lantern.sh
EOF
