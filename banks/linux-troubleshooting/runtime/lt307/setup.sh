#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-mail
# Scheduled maintenance for mail
INVALID_CRON root /usr/local/bin/mail.sh
EOF
