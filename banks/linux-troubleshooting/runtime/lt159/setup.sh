#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-fed.conf
# Data mount for fed
UUID=bad-fed /mnt/fed ext4 invalid_opt 0 0
EOF
