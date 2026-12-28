#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-zeta
INVALID_CRON root /usr/local/bin/zeta.sh
EOF
