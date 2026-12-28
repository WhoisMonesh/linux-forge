#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-adm
# Scheduled maintenance for adm
INVALID_CRON root /usr/local/bin/adm.sh
EOF
