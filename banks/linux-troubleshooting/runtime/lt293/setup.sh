#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-grpc
# Scheduled maintenance for grpc
INVALID_CRON root /usr/local/bin/grpc.sh
EOF
