#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-git
# Scheduled maintenance for git
INVALID_CRON root /usr/local/bin/git.sh
EOF
