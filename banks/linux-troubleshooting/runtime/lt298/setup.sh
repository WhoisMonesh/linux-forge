#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-meteor
INVALID_CRON root /usr/local/bin/meteor.sh
EOF
