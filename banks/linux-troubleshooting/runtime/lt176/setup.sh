#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-img.conf
# Data mount for img
UUID=bad-img /mnt/img ext4 invalid_opt 0 0
EOF
