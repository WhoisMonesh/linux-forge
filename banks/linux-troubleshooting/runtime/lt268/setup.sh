#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-chat
# Scheduled maintenance for chat
INVALID_CRON root /usr/local/bin/chat.sh
EOF
