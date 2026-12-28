#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-crown.conf
UUID=bad-crown /mnt/crown ext4 invalid_opt 0 0
EOF
