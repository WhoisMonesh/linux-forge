#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-cron.conf
# Data mount for cron
UUID=bad-cron /mnt/cron ext4 invalid_opt 0 0
EOF
