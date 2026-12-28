#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-flag.conf
# Data mount for flag
UUID=bad-flag /mnt/flag ext4 invalid_opt 0 0
EOF
