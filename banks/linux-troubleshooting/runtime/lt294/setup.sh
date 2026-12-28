#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-matrix
INVALID_CRON root /usr/local/bin/matrix.sh
EOF
