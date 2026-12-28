#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-idx.conf
# Data mount for idx
UUID=bad-idx /mnt/idx ext4 invalid_opt 0 0
EOF
