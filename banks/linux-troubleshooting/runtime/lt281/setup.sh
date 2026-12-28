#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-harbor
INVALID_CRON root /usr/local/bin/harbor.sh
EOF
