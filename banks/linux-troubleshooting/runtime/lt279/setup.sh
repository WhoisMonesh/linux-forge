#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-glide
INVALID_CRON root /usr/local/bin/glide.sh
EOF
