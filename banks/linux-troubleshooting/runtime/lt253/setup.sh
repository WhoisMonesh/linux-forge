#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-epsilon
INVALID_CRON root /usr/local/bin/epsilon.sh
EOF
