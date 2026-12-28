#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-gql
# Scheduled maintenance for gql
INVALID_CRON root /usr/local/bin/gql.sh
EOF
