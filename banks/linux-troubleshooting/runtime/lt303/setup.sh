#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-job
# Scheduled maintenance for job
INVALID_CRON root /usr/local/bin/job.sh
EOF
