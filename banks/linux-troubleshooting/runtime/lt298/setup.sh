#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-iam
# Scheduled maintenance for iam
INVALID_CRON root /usr/local/bin/iam.sh
EOF
