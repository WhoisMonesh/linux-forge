#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-fw.conf
# Data mount for fw
UUID=bad-fw /mnt/fw ext4 invalid_opt 0 0
EOF
