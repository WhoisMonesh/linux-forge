#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-ember
INVALID_CRON root /usr/local/bin/ember.sh
EOF
