#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-orbit
INVALID_CRON root /usr/local/bin/orbit.sh
EOF
