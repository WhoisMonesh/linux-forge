#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-log.conf
# Data mount for log
UUID=bad-log /mnt/log ext4 invalid_opt 0 0
EOF
