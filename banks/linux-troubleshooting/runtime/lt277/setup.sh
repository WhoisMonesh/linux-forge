#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-dns
# Scheduled maintenance for dns
INVALID_CRON root /usr/local/bin/dns.sh
EOF
