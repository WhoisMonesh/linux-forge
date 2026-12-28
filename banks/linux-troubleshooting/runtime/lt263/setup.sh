#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-cipher
INVALID_CRON root /usr/local/bin/cipher.sh
EOF
