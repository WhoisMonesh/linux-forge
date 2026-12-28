#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-alert.conf
# Data mount for alert
UUID=bad-alert /mnt/alert ext4 invalid_opt 0 0
EOF
