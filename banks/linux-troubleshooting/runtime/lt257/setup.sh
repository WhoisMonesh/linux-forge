#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-apex
INVALID_CRON root /usr/local/bin/apex.sh
EOF
