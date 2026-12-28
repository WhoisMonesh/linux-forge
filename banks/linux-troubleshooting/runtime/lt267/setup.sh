#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-cert
# Scheduled maintenance for cert
INVALID_CRON root /usr/local/bin/cert.sh
EOF
