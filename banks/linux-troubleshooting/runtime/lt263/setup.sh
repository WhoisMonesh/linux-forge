#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-cache
# Scheduled maintenance for cache
INVALID_CRON root /usr/local/bin/cache.sh
EOF
