#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-iron.conf
UUID=bad-iron /mnt/iron ext4 invalid_opt 0 0
EOF
