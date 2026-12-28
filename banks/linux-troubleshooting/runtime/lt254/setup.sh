#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-arch
# Scheduled maintenance for arch
INVALID_CRON root /usr/local/bin/arch.sh
EOF
