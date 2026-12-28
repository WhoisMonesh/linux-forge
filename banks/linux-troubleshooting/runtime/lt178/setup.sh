#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-inv.conf
# Data mount for inv
UUID=bad-inv /mnt/inv ext4 invalid_opt 0 0
EOF
