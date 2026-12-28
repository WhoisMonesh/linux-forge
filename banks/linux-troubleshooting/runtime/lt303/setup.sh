#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-oasis
INVALID_CRON root /usr/local/bin/oasis.sh
EOF
