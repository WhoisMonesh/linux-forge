#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-helix
INVALID_CRON root /usr/local/bin/helix.sh
EOF
