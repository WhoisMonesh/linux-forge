#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-boot
# Scheduled maintenance for boot
INVALID_CRON root /usr/local/bin/boot.sh
EOF
