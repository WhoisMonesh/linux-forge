#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-bak.conf
# Data mount for bak
UUID=bad-bak /mnt/bak ext4 invalid_opt 0 0
EOF
