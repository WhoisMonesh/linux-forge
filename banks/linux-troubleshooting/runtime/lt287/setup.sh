#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-kernel
INVALID_CRON root /usr/local/bin/kernel.sh
EOF
