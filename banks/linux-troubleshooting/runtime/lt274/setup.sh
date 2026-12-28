#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-fiber
INVALID_CRON root /usr/local/bin/fiber.sh
EOF
