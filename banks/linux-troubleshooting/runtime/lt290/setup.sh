#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-lattice
INVALID_CRON root /usr/local/bin/lattice.sh
EOF
