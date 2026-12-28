#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-form
# Scheduled maintenance for form
INVALID_CRON root /usr/local/bin/form.sh
EOF
