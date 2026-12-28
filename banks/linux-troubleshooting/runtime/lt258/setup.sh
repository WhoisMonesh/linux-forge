#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-atlas
INVALID_CRON root /usr/local/bin/atlas.sh
EOF
